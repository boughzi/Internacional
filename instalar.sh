#!/data/data/com.termux/files/usr/bin/bash
# Instala (la primera vez) y arranca el servidor de prueba en Termux.
set -e
cd ~
if ! python -c "import fastapi, uvicorn, cryptography, pydantic" 2>/dev/null; then
  pkg update -y
  pkg install -y python python-cryptography python-pydantic unzip curl
  pip install fastapi uvicorn
fi
if [ ! -d ~/stream/server ]; then
  curl -L https://github.com/boughzi/Internacional/raw/main/streaming-privado.zip -o s.zip
  unzip -o s.zip -d stream
fi
cd ~/stream/server
echo "Panel: http://127.0.0.1:8000/admin   Clave: prueba12345"
ADMIN_KEY="prueba12345" exec uvicorn main:app --host 127.0.0.1 --port 8000
