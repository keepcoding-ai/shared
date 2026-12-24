# tether - instalador para Windows
#
# Uso (cole no PowerShell):
#   irm https://raw.githubusercontent.com/keepcoding-ai/shared/main/tether/install.ps1 | iex
#
# Nao precisa de administrador: instala na pasta do usuario. Rodar de novo
# atualiza a versao instalada. Os dados do tether (%LOCALAPPDATA%\tether) nao
# sao tocados.
#
# Com Node 24+ (TETHER_NODE ou PATH) baixa tether-<v>-win-x64.exe; sem ele,
# tether-<v>-win-x64-node.exe, que traz o Node. $env:TETHER_WITH_NODE = '1'
# forca a segunda.
#
# Qual versao: a MAIOR tether-v* publicada (pre-lancamento vale) que tenha o
# instalador a baixar e o SHA256SUMS. Para uma versao exata: $env:TETHER_VERSION = '0.1.2'
# antes de rodar.
#
# O arquivo baixado so e' executado se a soma SHA-256 bater com a do SHA256SUMS
# da release.
#
# ATENCAO ao editar: este arquivo e' ASCII puro e SEM BOM, de proposito (o BOM
# quebra o `irm | iex`). E nada de `exit`: com `irm | iex` ele fecharia a janela
# da pessoa antes de ela ler a mensagem.

& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference    = 'SilentlyContinue'

    $ApiUrl      = 'https://api.github.com/repos/keepcoding-ai/shared/releases?per_page=100'
    $DownloadUrl = 'https://github.com/keepcoding-ai/shared/releases/download'
    $Pasta       = $null

    function Fail($mensagem) { throw "TETHER: $mensagem" }

    # A pasta padrao e, para quem escolheu outra numa versao antiga (a atualizacao a mantem), a do registro.
    function PastasDoTether {
        Join-Path $env:LOCALAPPDATA 'Programs\tether'
        foreach ($chave in @(Get-ItemProperty -Path 'HKCU:\Software\*' -ErrorAction SilentlyContinue)) {
            if ($chave.InstallLocation -and (Test-Path -LiteralPath (Join-Path $chave.InstallLocation 'tether.exe'))) {
                $chave.InstallLocation.TrimEnd('\')
            }
        }
    }

    function ProgramaInstalado {
        foreach ($pasta in @(PastasDoTether)) {
            $candidato = Join-Path $pasta 'tether.exe'
            if (Test-Path -LiteralPath $candidato -PathType Leaf) { return $candidato }
        }
        return $null
    }

    function TetherAberto {
        if (TetherDoFonte) {
            Fail "esta maquina ja tem um tether rodando a partir do codigo-fonte, com os mesmos dados. O instalado tomaria o lugar dele e mexeria nos agentes que estao abertos. Para instalar assim mesmo, encerre aquele tether pelo menu Arquivo -> Sair e encerrar tudo (Ctrl+Shift+Q) e rode esta linha de novo. Nada foi alterado."
        }
        if (Get-Process -Name 'tether' -ErrorAction SilentlyContinue) {
            Fail "o tether esta aberto. Encerre-o pelo menu Arquivo -> Sair e encerrar tudo (Ctrl+Shift+Q) e rode esta linha de novo. Nada foi alterado."
        }
        # Depois de sair, o tether-ptyd ainda roda da pasta instalada por ate 5 minutos.
        $pastas = @(PastasDoTether)
        foreach ($p in @(Get-CimInstance -ClassName Win32_Process -ErrorAction SilentlyContinue)) {
            if ($p.ProcessId -eq $PID) { continue }
            foreach ($pasta in $pastas) {
                if ("$($p.ExecutablePath) $($p.CommandLine)".IndexOf("$pasta\", [StringComparison]::OrdinalIgnoreCase) -ge 0) {
                    Fail "o tether ainda tem um processo terminando ($($p.Name)). Espere 5 minutos (ou reinicie o computador) e rode esta linha de novo. Nada foi alterado."
                }
            }
        }
    }

    # Um tether que roda do codigo-fonte usa a mesma pasta de dados, e o instalado tomaria o lugar do servico dele.
    # O tetherd.pid diz qual processo e'; a linha de comando, se ele e' de um pacote. O instalador faz a mesma pergunta.
    function TetherDoFonte {
        try {
            $dados = "$env:TETHER_HOME".Trim()
            if (-not $dados) { $dados = Join-Path $env:LOCALAPPDATA 'tether' }
            $id = [int](Get-Content -LiteralPath (Join-Path $dados 'tetherd.pid') -TotalCount 1 -ErrorAction Stop)
            $comando = [string](Get-CimInstance -ClassName Win32_Process -Filter "ProcessId=$id" -ErrorAction Stop).CommandLine
        } catch { return $false }
        return ($comando -match '[\\/]src[\\/]daemon[\\/]main\.ts') -and ($comando -notmatch '[\\/]app\.asar\.unpacked[\\/]')
    }

    try {
        try {
            [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        } catch {
            # PowerShell moderno ja usa TLS 1.2; se falhar aqui, segue em frente.
        }

        # --- O que precisa estar pronto antes de baixar ----------------------

        $arquitetura = $env:PROCESSOR_ARCHITECTURE
        if ($arquitetura -eq 'x86' -and $env:PROCESSOR_ARCHITEW6432) { $arquitetura = $env:PROCESSOR_ARCHITEW6432 }
        if ($arquitetura -eq 'x86') { Fail "este computador e' de 32 bits, e o tether precisa de um Windows de 64 bits." }

        # Com Node 24+ na maquina baixa a versao enxuta; sem ele, a que ja traz o Node (-node).
        $node = $null
        if ($env:TETHER_NODE -and (Test-Path -LiteralPath $env:TETHER_NODE -PathType Leaf)) {
            $node = $env:TETHER_NODE
        } else {
            $achado = Get-Command node -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($achado) { $node = $achado.Source }
        }
        $versaoNode = $null
        if ($node) { try { $versaoNode = "$(& $node --version)".Trim() } catch { } }
        $temNode = ($versaoNode -match '^v(\d+)\.') -and ([int]$Matches[1] -ge 24)

        $Sufixo = ''
        if ($env:TETHER_WITH_NODE -eq '1' -or -not $temNode) {
            $Sufixo = '-node'
            $motivo = if ($env:TETHER_WITH_NODE -eq '1') { 'pedido por TETHER_WITH_NODE' }
                      elseif ($versaoNode) { "o Node desta maquina e' o $versaoNode, e o tether precisa do 24" }
                      else { 'nao encontrei o Node 24 nesta maquina' }
            Write-Host ""
            Write-Host "  Vou baixar a versao com o Node embutido ($motivo)."
            if ($env:TETHER_NODE -and -not $temNode) {
                Write-Host "  Atencao: apague a variavel TETHER_NODE, que aponta para um Node que nao serve." -ForegroundColor Yellow
            }
        }

        TetherAberto

        # --- Qual versao -----------------------------------------------------

        if ($env:TETHER_VERSION) {
            if ($env:TETHER_VERSION -notmatch '^\d+\.\d+\.\d+$') { Fail "a versao pedida ($($env:TETHER_VERSION)) nao tem o formato 0.1.2." }
            $Version = $env:TETHER_VERSION
        } else {
            try {
                $releases = Invoke-RestMethod -Uri $ApiUrl -Headers @{ 'User-Agent' = 'tether-install'; 'Accept' = 'application/vnd.github+json' } -UseBasicParsing
            } catch {
                Fail "nao consegui perguntar ao GitHub qual e' a versao mais nova. Verifique sua conexao com a internet e tente de novo."
            }
            $melhor = $null
            # O Windows PowerShell 5.1 entrega a lista como um objeto so'; o ForEach-Object a desfaz.
            foreach ($r in @($releases | ForEach-Object { $_ })) {
                if ($r.draft) { continue }
                if ($r.tag_name -notmatch '^tether-v(\d+\.\d+\.\d+)$') { continue }
                $texto = $Matches[1]
                $nomes = @($r.assets | ForEach-Object { $_.name })
                if (($nomes -notcontains "tether-$texto-win-x64$Sufixo.exe") -or ($nomes -notcontains 'SHA256SUMS')) { continue }
                $v = [version]$texto
                if ((-not $melhor) -or ($v -gt $melhor)) { $melhor = $v }
            }
            if (-not $melhor) { Fail "ainda nao ha nenhuma versao do tether que este instalador possa conferir. Nada foi instalado." }
            $Version = $melhor.ToString()
        }

        $Asset   = "tether-$Version-win-x64$Sufixo.exe"
        $BaseUrl = "$DownloadUrl/tether-v$Version"

        Write-Host ""
        Write-Host "  Instalando o tether $Version" -ForegroundColor Cyan
        Write-Host ""

        # --- Baixar e conferir -----------------------------------------------

        try {
            $somas = (Invoke-WebRequest -Uri "$BaseUrl/SHA256SUMS" -UseBasicParsing).Content
            if ($somas -is [byte[]]) { $somas = [Text.Encoding]::ASCII.GetString($somas) }
        } catch {
            Fail "nao consegui baixar a lista de conferencia (SHA256SUMS) da versao $Version."
        }

        $esperada = $null
        foreach ($linha in ($somas -split "`n")) {
            if ($linha.Trim() -match '^([0-9a-fA-F]{64})\s+\*?(.+?)\s*$' -and $Matches[2] -eq $Asset) { $esperada = $Matches[1].ToLower() }
        }
        if (-not $esperada) { Fail "o SHA256SUMS da versao $Version nao lista o $Asset." }

        $Pasta = Join-Path ([IO.Path]::GetTempPath()) ('tether-install-' + [Guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $Pasta -Force | Out-Null
        $Instalador = Join-Path $Pasta $Asset

        Write-Host "  Baixando... (passa de 100 MB, pode levar alguns minutos)"
        try {
            Invoke-WebRequest -Uri "$BaseUrl/$Asset" -OutFile $Instalador -UseBasicParsing
        } catch {
            Fail "nao consegui baixar o instalador. Verifique sua conexao com a internet e tente de novo."
        }

        # O UNICO PORTAO: bytes que nao batem com a soma publicada nao sao executados.
        $obtida = (Get-FileHash -LiteralPath $Instalador -Algorithm SHA256).Hash.ToLower()
        if ($obtida -ne $esperada) {
            Fail "o arquivo baixado nao confere com a soma de verificacao publicada. Nada foi instalado. Tente de novo daqui a pouco."
        }

        # --- Instalar --------------------------------------------------------

        # A pessoa pode ter aberto o tether durante o download.
        TetherAberto

        Write-Host "  Instalando..."
        try {
            $processo = Start-Process -FilePath $Instalador -ArgumentList '/S' -Wait -PassThru
        } catch {
            Fail "o Windows nao deixou o instalador rodar. Fale com o suporte."
        }
        if ($processo.ExitCode -ne 0) { Fail "o instalador terminou com erro (codigo $($processo.ExitCode)). Fale com o suporte." }

        if (-not (ProgramaInstalado)) { Fail "o instalador terminou, mas nao encontrei o tether.exe instalado. Fale com o suporte." }

        Write-Host ""
        Write-Host "  Pronto. tether $Version instalado." -ForegroundColor Green
        Write-Host ""
        Write-Host "  Para abrir: Menu Iniciar -> tether"
        Write-Host ""
        $global:LASTEXITCODE = 0
    } catch {
        $mensagem = $_.Exception.Message -replace '^TETHER: ', ''
        Write-Host ""
        Write-Host "  Nao deu certo: $mensagem" -ForegroundColor Red
        Write-Host ""
        $global:LASTEXITCODE = 1
    } finally {
        if ($Pasta -and (Test-Path -LiteralPath $Pasta)) {
            Remove-Item -LiteralPath $Pasta -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}
