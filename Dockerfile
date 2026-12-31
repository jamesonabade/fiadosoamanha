FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html robots.txt sitemap.xml /usr/share/nginx/html/
COPY preco-justo /usr/share/nginx/html/preco-justo/
COPY fiado-sob-controle /usr/share/nginx/html/fiado-sob-controle/
COPY ajuda /usr/share/nginx/html/ajuda/
COPY sobre /usr/share/nginx/html/sobre/
COPY privacidade /usr/share/nginx/html/privacidade/
COPY termos /usr/share/nginx/html/termos/
COPY fale-conosco /usr/share/nginx/html/fale-conosco/
COPY margem /usr/share/nginx/html/margem/
# Imagens viajam como texto (.jpg.b64) no snapshot e sao decodificadas no build
COPY carrossel /tmp/carrossel/
RUN mkdir -p /usr/share/nginx/html/carrossel \
    && for f in /tmp/carrossel/*.jpg.b64; do \
         base64 -d "$f" > "/usr/share/nginx/html/carrossel/$(basename "$f" .b64)"; \
       done \
    && rm -rf /tmp/carrossel
