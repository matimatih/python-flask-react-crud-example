# Docker y despliegue local

## Configuración

1. Crea las aplicaciones Web y SPA en Okta y configura sus valores en `client_secrets.json` y en las variables de compilación del frontend.
2. Para iniciar localmente, copia `client_secrets.example.json` a `client_secrets.json` y completa los valores de Okta. Después ejecuta:

   ```sh
   docker compose up -d --build
   ```

Frontend: http://localhost:3000 · API: http://localhost:4433. MongoDB guarda sus datos en un volumen persistente. Define `REACT_APP_OKTA_ISSUER`, `REACT_APP_OKTA_CLIENT_ID` y `REACT_APP_API_URL` en `.env` antes de construir para ajustar las URLs. React requiere registrar el redirect URI correspondiente al host donde se sirve el frontend.

## Despliegue automático con runner local

En GitHub, abre **Settings → Actions → Runners → New self-hosted runner**, registra el runner en el host de despliegue y agrega la etiqueta `local-deploy` además de `self-hosted`. El host necesita Docker Engine, Compose v2 y conectividad con GitHub; deja activo el servicio del runner.

En **Settings → Secrets and variables → Actions**, agrega el secreto `OKTA_CLIENT_SECRETS_JSON` con el contenido JSON completo para la app Web de Okta y las variables `REACT_APP_OKTA_ISSUER`, `REACT_APP_OKTA_CLIENT_ID` y `REACT_APP_API_URL` para el frontend. El workflow crea `client_secrets.json` desde el secreto en cada ejecución, pasa las variables como argumentos de compilación, compila las imágenes y aplica `docker compose up -d` en cada push a `main` o `master`. El archivo de credenciales se excluye del contexto de construcción Docker y se monta solo en el backend.

El host del runner es también el servidor donde se levanta el Compose. Los pushes a otras ramas no despliegan.
