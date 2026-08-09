# 使用官方的 Nginx 镜像
FROM nginx:alpine

# 将自定义的 HTML 页面复制到容器中的 Nginx 默认网页目录
COPY index.html /usr/share/nginx/html/index.html
COPY setup.sh /bin/setup.sh

CMD /bin/setup.sh
