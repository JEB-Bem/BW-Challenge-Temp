sed -i -E "s/\{\{FFFlaggg\}\}/$GZCTF_FLAG/g" /usr/share/nginx/html/index.html
cat /usr/share/nginx/html/index.html
export GZCTF_FLAG=""
exec nginx -g 'daemon off;'
