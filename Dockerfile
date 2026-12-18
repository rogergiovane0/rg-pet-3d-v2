FROM python:3.12-slim
WORKDIR /app
COPY server.py ./
COPY index.html ./
COPY ["cat(3).glb", "cat.glb"]
RUN mkdir -p public && cp index.html cat.glb public/
ENV PYTHONUNBUFFERED=1
ENV PORT=8080
EXPOSE 8080
CMD ["python", "server.py"]
