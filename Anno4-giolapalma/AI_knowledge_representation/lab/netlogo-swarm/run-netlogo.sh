#!/bin/sh
# Avvia NetLogo 5.0.2 (del prof) con Java moderno.
# Uso: ./run-netlogo.sh [file.nlogo]
cd "$(dirname "$0")/netlogo-5.0.2" || exit 1
exec java --add-opens java.base/java.lang=ALL-UNNAMED --add-opens java.base/java.util=ALL-UNNAMED \
  -Djava.library.path=./lib -Xmx2048m -Dfile.encoding=UTF-8 -jar NetLogo.jar "$@"
