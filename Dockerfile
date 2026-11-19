FROM nginx:alpine

# Config de nginx para servir el sitio estático
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Portfolio (sitio principal)
COPY index.html /usr/share/nginx/html/index.html
COPY main/ /usr/share/nginx/html/main/
COPY assets/ /usr/share/nginx/html/assets/

# Política de privacidad (se mantiene online para Google OAuth de las automatizaciones n8n)
COPY privacy/ /usr/share/nginx/html/privacy/

# Verificación de propiedad de Google
COPY googleb26fdca8fa470ca0.html /usr/share/nginx/html/googleb26fdca8fa470ca0.html

EXPOSE 80
