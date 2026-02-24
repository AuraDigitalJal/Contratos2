#!/bin/bash
# Visual Arts - Iniciar plataforma en tu navegador (Mac)
# 1) Da clic derecho > Abrir (la primera vez)
# 2) Mantén esta ventana abierta mientras uses la plataforma

cd "$(dirname "$0")"

# Inicia servidor local
python3 -m http.server 8000 &
SERVER_PID=$!

# Espera un momento y abre el navegador
sleep 1
open "http://localhost:8000/index.html"

echo "\nPlataforma abierta en: http://localhost:8000/index.html"
echo "Para cerrar: regresa a esta ventana y presiona Ctrl + C"

# Mantener en primer plano
wait $SERVER_PID
