# App do Motorista — Primeiro Beta APK

Primeira versão instalável do App do Motorista, para o Juninho Play, motorista em Porto Velho.

O que tem nesta beta:

- Abre o App do Motorista (web app) dentro do aplicativo, com splash neon.
- Botão voltar volta dentro do aplicativo antes de fechar.
- Geolocalização ligada para o mapa de buracos e alagamentos.
- Leitura de tela (beta) que tenta capturar o valor final quando a corrida termina na Uber, 99, inDrive ou Urbano Norte, e avisa "Corrida capturada: R$ X".
- Tema neon, ganho em verde, gasto em vermelho, logo neon.

> **Aviso importante:** a leitura de tela é beta. Ela pode falhar se a Uber, a 99, o inDrive ou o Urbano Norte mudarem a tela. Os dados capturados ficam só no seu celular, num arquivo local. Nesta beta o valor capturado **ainda não entra sozinho** no ganho do dia — confira o aviso e lance no aplicativo, ou use o botão rápido por plataforma. A integração direta é o próximo passo.

---

## 1. Antes de subir: configurar a URL do aplicativo

O projeto compila mesmo sem a URL, mas aí ele abre só a tela de modo offline.

1. Abra o arquivo `app/src/main/java/br/com/appdomotorista/MainActivity.kt`.
2. Procure a linha:
   ```kotlin
   const val WEB_APP_URL: String = ""
   ```
3. Coloque entre as aspas a URL do App do Motorista (web app).
4. Salve o arquivo.

Sem a URL certa, o aplicativo abre e mostra "Beta — modo offline".

## 2. Subir os arquivos no GitHub — só com o celular

Não precisa de computador. Você só precisa de uma conta no GitHub (grátis).

1. No celular, abra o navegador e entre em **github.com**.
2. Toque em **+** (ou "New") e crie um repositório novo, por exemplo `app-do-motorista-beta`. Deixe como **público** e marque "Add a README file" se pedir.
3. Dentro do repositório, toque em **Add file > Upload files**.
4. Selecione **todos** os arquivos e pastas desta pasta `apk-beta` (inclusive a pasta `.github` — se o navegador não mostrar pastas ocultas, suba primeiro o resto e depois crie a pasta `.github/workflows` pelo botão "Add file > Create new file" e cole o conteúdo de `build-apk.yml`).
5. Toque em **Commit changes** (ou "Confirmar").

Pronto, o GitHub já vai começar a compilar sozinho.

## 3. Baixar o APK gerado

1. No repositório, toque na aba **Actions** (Ações).
2. Toque no trabalho **"Build APK (beta)"** que acabou de rodar.
3. Espere ele ficar com o sinal verde (leva uns 3 a 5 minutos).
4. Role até o final da página, em **Artifacts**, e toque em **app-do-motorista-beta** para baixar.
5. O arquivo baixado é um `.zip`. Abra ele no celular e extraia o arquivo `app-debug.apk` que está dentro.

Se der erro no Actions, toque no trabalho com sinal vermelho e veja a última mensagem de erro — quase sempre é arquivo faltando no upload.

## 4. Instalar o APK no celular

1. Toque no arquivo `app-debug.apk`.
2. O Android vai pedir para permitir instalar de fontes desconhecidas. Toque em **Permitir** / **Instalar mesmo assim**.
3. Toque em **Instalar** e depois em **Abrir**.
4. Na primeira abertura, permita a localização quando pedir — é ela que faz o mapa funcionar.

> O APK é debug (de teste), não está na Play Store. Ele instala por fora, direto do arquivo. Só instale o APK que você mesmo gerou no seu GitHub.

## 5. Ligar a leitura de tela (Acessibilidade)

Sem isso, a captura de corrida não funciona. O aplicativo normal continua funcionando.

1. Abra **Configurações** do celular.
2. Toque em **Acessibilidade**.
3. Toque em **Apps instalados** (ou "Serviços instalados").
4. Toque em **App do Motorista**.
5. Ligue a chave e confirme o aviso do Android.

O Android mostra um aviso forte porque essa permissão deixa o aplicativo ler o que aparece na tela. É assim que ele consegue ler o valor final da corrida. Só ligue no aplicativo que você confia, e você pode desligar quando quiser no mesmo lugar.

Depois de ligar:

1. Faça uma corrida normal na Uber, 99, inDrive ou Urbano Norte.
2. Quando terminar e aparecer o valor final na tela, o aplicativo tenta ler o valor.
3. Se conseguir, aparece um aviso: **"Corrida capturada: R$ X"** e o valor fica guardado no celular.
4. Confira o valor e lance no App do Motorista (o ganho do dia ainda não soma sozinho nesta beta).

Se não aparecer o aviso, a tela daquele aplicativo mudou ou o valor não estava visível — aí lance manualmente pelo botão rápido, que continua funcionando.

## 6. Deixar sem restrição de bateria

O Android pode desligar o aplicativo em segundo plano e a captura parar de funcionar.

1. Abra **Configurações > Apps > App do Motorista**.
2. Toque em **Bateria**.
3. Escolha **Sem restrições** (ou "Não otimizar").

## 7. O que testar nesta beta

- [ ] O aplicativo abre e mostra o App do Motorista (ou a tela de modo offline, se a URL não foi configurada).
- [ ] O botão voltar volta dentro do aplicativo antes de fechar.
- [ ] O mapa pede e usa a localização.
- [ ] Ganho soma e gasto subtrai no resumo do dia.
- [ ] Ao terminar uma corrida, aparece "Corrida capturada: R$ X" (quando a leitura funcionar).
- [ ] O aplicativo continua funcionando com a acessibilidade desligada (só sem a captura).

## Arquivos do projeto

```
apk-beta/
├── README.md
├── settings.gradle
├── build.gradle
├── gradle.properties
├── gradlew
├── gradle/wrapper/gradle-wrapper.properties
├── .github/workflows/build-apk.yml
└── app/
    ├── build.gradle
    ├── proguard-rules.pro
    └── src/main/
        ├── AndroidManifest.xml
        ├── assets/index.html
        ├── java/br/com/appdomotorista/
        │   ├── MainActivity.kt
        │   ├── RideCaptureService.kt
        │   └── CaptureStore.kt
        └── res/
            ├── layout/activity_main.xml
            ├── values/strings.xml
            ├── values/colors.xml
            ├── values/themes.xml
            ├── xml/accessibility_service_config.xml
            ├── drawable/ic_launcher_foreground.xml
            └── mipmap-anydpi-v26/ic_launcher.xml
```

## Próximo passo (depois da beta)

Integrar o valor capturado direto no ganho do dia, por plataforma (Uber / 99 / inDrive / Urbano Norte). O ponto está marcado com `TODO` em `RideCaptureService.kt`, no método `onRideFinished`. Até lá, a captura só grava localmente e avisa.
