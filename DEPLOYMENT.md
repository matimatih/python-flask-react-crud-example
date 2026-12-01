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

Para habilitar autenticación Okta, agrega en **Settings → Secrets and variables → Actions** el secreto `OKTA_CLIENT_SECRETS_JSON` con el JSON de la app Web y las variables `REACT_APP_OKTA_ISSUER`, `REACT_APP_OKTA_CLIENT_ID` y `REACT_APP_API_URL`. Sin esas credenciales, el workflow aún despliega los servicios con la configuración de ejemplo, pero el inicio de sesión no funcionará. Cuando el secreto existe, el workflow crea `client_secrets.json` desde él en cada ejecución y lo monta solo en el backend; el archivo se excluye del contexto de construcción Docker.

El host del runner es también el servidor donde se levanta el Compose. Los pushes a otras ramas no despliegan.
