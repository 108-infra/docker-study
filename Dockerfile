FROM nginx:latest

# カスタムHTMLを配置
COPY index.html /usr/share/nginx/html/index.html
