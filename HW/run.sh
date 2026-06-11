
cd "$(dirname "$0")"

case "$1" in
    build_generator)
        echo "Собираем образ генератора..."
        docker build -t my-generator -f Dockerfile.generator .
        ;;
        
    run_generator)
        echo "Запускаем контейнер генератора..."
        docker run --rm -v "$(pwd)/data:/data" my-generator
        ;;
    structure)
        echo "Структура проекта:"
        ls -laR
        ;;
      report_server)
        echo "Запускаем веб-сервер на порту 8080..."
        docker run --rm -p 8080:80 -v "$(pwd)/data:/usr/share/nginx/html:ro" nginx:alpine
        ;;
    clear_data)
        echo "Очищаем папку data..."
        rm -f data/*.csv data/*.html
        ;;
        
    inside_generator)
        echo "Смотрим папку /data изнутри контейнера генератора:"
        docker run --rm -v "$(pwd)/data:/data" --entrypoint sh my-generator -c "ls -la /data"
        ;;
        
    inside_reporter)
        echo "Смотрим папку /data изнутри контейнера аналитика:"
        docker run --rm -v "$(pwd)/data:/data" --entrypoint sh my-reporter -c "ls -la /data"
        ;;
    build_reporter)
        echo "Собираем образ аналитика..."
        docker build -t my-reporter -f Dockerfile.reporter .
        ;;
        
    run_reporter)
        echo "Запускаем контейнер аналитика..."
        docker run --rm -v "$(pwd)/data:/data" my-reporter
        ;;
        
    create_local_data)
        echo "Создаем данные локально для отладки..."
        python3 generate.py local_data
        ;;
        
    *)
        echo "Команда не распознана. Используйте: build_generator | run_generator | build_reporter | run_reporter | create_local_data"
        exit 1
        ;;
esac
