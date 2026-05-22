FROM nginx:alpine

# Az alkalmazás fájlok másolása
COPY index.html /usr/share/nginx/html/index.html

# Egyéni Nginx konfig a Railway PORT env változó támogatásához
COPY nginx.conf.template /etc/nginx/templates/default.conf.template

# Railway dinamikus portot ad — az nginx:alpine alap image
# a /etc/nginx/templates mappából template-eket renderel envsubst-tal
EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
