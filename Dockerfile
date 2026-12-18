FROM python:3.12-slim
WORKDIR /app
COPY server.py ./
COPY index.html ./
RUN mkdir -p /app/public && cp index.html /app/public/index.html
ENV PYTHONUNBUFFERED=1
ENV PORT=8080
EXPOSE 8080
CMD ["python", "server.py"]

