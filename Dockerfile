FROM python:3.13-slim

WORKDIR /app
COPY pyproject.toml README.md LICENSE ./
COPY ymd/ ./ymd/
RUN python -m pip install --no-cache-dir . \
    && mkdir /music && chown 1000:1000 /music

WORKDIR /music
USER 1000:1000
ENTRYPOINT ["yandex-music-downloader"]
CMD ["--help"]
