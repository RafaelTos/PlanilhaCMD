@echo off
setlocal enabledelayedexpansion

set "ARQUIVO=manutencao.csv"

:: Verifica se o arquivo existe. Se não, cria com cabeçalho
if not exist "%ARQUIVO%" (
    echo Equipamento,Status,Data,Foi para manutencao,Usuario manutencao>>"%ARQUIVO%"
)

:: Coleta os dados
set /p EQUIPAMENTO=Digite o nome do equipamento: 
set /p STATUS=Digite o status (Ativo, Em Manutencao, Descartado): 
set /p DATA=Digite a data (dd/mm/yyyy): 
set /p MANUT=Foi para manutencao? (Sim/Não): 
set /p USUARIO=Usuario responsavel pela manutencao: 

:: Adiciona na planilha
echo %EQUIPAMENTO%,%STATUS%,%DATA%,%MANUT%,%USUARIO%>>"%ARQUIVO%"

echo Dados inseridos com sucesso!
pause
