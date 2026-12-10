#!/bin/sh
# Gradle wrapper — versão simplificada para o beta.
# O workflow do GitHub Actions instala o Gradle 8.5 antes de
# chamar este script, então ele só repassa o comando.
# Uso local (com Gradle instalado): ./gradlew assembleDebug
exec gradle "$@"
