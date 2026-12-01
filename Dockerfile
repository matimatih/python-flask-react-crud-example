FROM python:3.8-slim
WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
RUN pip install --no-cache-dir pipenv==2022.12.19
COPY Pipfile Pipfile.lock ./
RUN pipenv install --system --deploy
COPY . .
EXPOSE 4433
CMD ["python", "-c", "from app.http.api.endpoints import app; app.run(host='0.0.0.0', port=4433)"]
