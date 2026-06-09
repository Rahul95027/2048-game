FROM ubuntu:22.04

RUN apt-get update && apt-get install -y nginx zip wget

RUN echo "daemon off;" >> /etc/nginx/nginx.conf

RUN wget --no-check-certificate -O /var/www/html/master.zip https://github.com/gabrielecirulli/2048/archive/refs/heads/master.zip

RUN cd /var/www/html/ && unzip master.zip && mv 2048-master/* . && rm -rf 2048-master master.zip

EXPOSE 80

CMD ["/usr/sbin/nginx", "-c", "/etc/nginx/nginx.conf"]
