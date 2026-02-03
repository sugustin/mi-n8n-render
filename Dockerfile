FROM n8nio/n8n:latest

EXPOSE 5678
```

**Archivo: `.dockerignore`** (opcional pero recomendado)
```
node_modules
npm-debug.log
.git
.gitignore
```

Eso es todo. Solo necesitas esos archivos.

### 3. Configura en Render:

1. **Elimina el servicio actual** (o créalo de nuevo)
2. **New → Web Service**
3. **Conecta tu nuevo repositorio** (`mi-n8n-render`)
4. **Configuración:**
   - **Name**: n8n (o el nombre que prefieras)
   - **Environment**: **Docker**
   - **Region**: Oregon (u otra región)
   - **Branch**: main
   - **Root Directory**: dejar vacío
   - **Docker Command**: dejar vacío
   - **Plan**: Free (o el que prefieras)

5. **Environment Variables** (agregar estas):
```
   N8N_BASIC_AUTH_ACTIVE=true
   N8N_BASIC_AUTH_USER=admin
   N8N_BASIC_AUTH_PASSWORD=TuPasswordSegura123!
   WEBHOOK_URL=https://tu-app-name.onrender.com/
   N8N_HOST=tu-app-name.onrender.com
   N8N_PROTOCOL=https
   NODE_ENV=production
