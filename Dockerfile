#Вместо скачанного ROS, возьмём проще образ с bash и curl
FROM alpine:latest

#Устанавливаем curl функцию
RUN apk add --no-cache curl bash

#Создаём директорию
WORKDIR /app

#Копируем наш скрипт
COPY inphomania.sh .

#Даём скрипту доступ
RUN chmod +x inphomania.sh

#Делаем запуск скрипта автоматическим
CMD ["./inphomania.sh"]
