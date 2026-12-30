@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo =====================================
echo          JARVIS - INSTALADOR
echo =====================================
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js nao foi encontrado. Instale Node.js 20 ou superior com ajuda de um responsavel e abra este arquivo novamente.
  pause
  exit /b 1
)
if not exist .env copy .env.example .env >nul
if not exist node_modules (
  echo Instalando dependencias do JARVIS...
  call npm install
  if errorlevel 1 (echo Falha ao instalar dependencias.& pause & exit /b 1)
)
echo.
echo Se ainda nao configurou o arquivo .env, ele sera aberto agora.
echo Nao compartilhe sua chave de API com ninguem.
notepad .env
echo.
echo Iniciando JARVIS. Para parar, pressione Ctrl+C.
call npm start
pause
