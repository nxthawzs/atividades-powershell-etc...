$opcao = 0

while ($opcao -ne 11) {

    Clear-Host
    Write-Host "MENU GERAL"
    Write-Host "1 - Antecessor e Sucessor"
    Write-Host "2 - Rendimento do Aluno"
    Write-Host "3 - Abrir Programas"
    Write-Host "4 - Listar Processos"
    Write-Host "5 - Abrir Edge"
    Write-Host "6 - Finalizar por ID"
    Write-Host "7 - Finalizar por Nome"
    Write-Host "8 - Verificar Processo"
    Write-Host "9 - Serviços Parados"
    Write-Host "10 - Top 20 RAM"
    Write-Host "11 - Sair"
    Write-Host ""

    $opcao = Read-Host "Escolha"


    if ($opcao -eq 1) {
        $n = [int](Read-Host "Digite um número")

        Write-Host "Antecessor: $($n - 1)"
        Write-Host "Número: $n"
        Write-Host "Sucessor: $($n + 1)"

        Pause
    }
    elseif ($opcao -eq 2) {
        $nome = Read-Host "Nome"
        $n1 = [double](Read-Host "Nota 1")
        $n2 = [double](Read-Host "Nota 2")

        $media = ($n1 + $n2) / 2

        Write-Host "Média: $media"

        if ($media -ge 6) {
            Write-Host "Aprovado"
        } else {
            Write-Host "Reprovado"
        }

        Pause
    }
    elseif ($opcao -eq 3) {
        Write-Host "1 - Notepad"
        Write-Host "2 - Calculadora"
        Write-Host "3 - Paint"

        $sub = Read-Host "Escolha"

        if ($sub -eq 1) {
            Start-Process notepad
        }
        elseif ($sub -eq 2) {
            Start-Process calc
        }
        elseif ($sub -eq 3) {
            Start-Process mspaint
        }

        Pause
    }
    elseif ($opcao -eq 4) {
        Get-Process
        Pause
    }
    elseif ($opcao -eq 5) {
        Start-Process msedge
        Pause
    }
    elseif ($opcao -eq 6) {
        $id = Read-Host "Digite o ID"
        Stop-Process -Id $id -Force
        Pause
    }
    elseif ($opcao -eq 7) {
        $nome = Read-Host "Nome do processo"
        Stop-Process -Name $nome -Force
        Pause
    }
    elseif ($opcao -eq 8) {
        $nome = Read-Host "Nome do processo"

        $p = Get-Process -Name $nome -ErrorAction SilentlyContinue

        if ($p) {
            Write-Host "Está rodando"
        } else {
            Write-Host "Não está rodando"
        }

        Pause
    }
    elseif ($opcao -eq 9) {
        Get-Service | Where-Object { $_.Status -eq "Stopped" }
        Pause
    }
    elseif ($opcao -eq 10) {
        Get-Process |
        Sort-Object WorkingSet -Descending |
        Select-Object -First 20 Name, Id

        Pause
    }
    else {
        Write-Host "Opção inválida"
        Pause
    }
}