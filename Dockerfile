FROM python:3.15-slim
WORKDIR /app
# pinned to match the host .venv: data/ holds pandas pickles shared with it
RUN pip install --no-cache-dir numpy==2.5.5 pandas==3.1.2 tzdata
COPY . .
ENV HOST=0.0.0.0
EXPOSE 8810
CMD ["python", "-u", "app.py"]
