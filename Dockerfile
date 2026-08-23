# Используем легковесный образ Eclipse Temurin с Java 17
FROM eclipse-temurin:21-jre-alpine

# Указываем рабочую директорию внутри контейнера
WORKDIR /app

# Копируем скомпилированный jar-файл из папки target внутрь контейнера
COPY target/*.jar app.jar

# Команда для запуска приложения с оптимизацией работы в контейнере
ENTRYPOINT ["java", "-jar", "app.jar"]