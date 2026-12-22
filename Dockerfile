FROM python:3.12-slim

WORKDIR /app
COPY pyproject.toml LICENSE README.md ./
COPY pocketnode ./pocketnode

RUN pip install --no-cache-dir .

EXPOSE 8765
VOLUME ["/data"]

ENV POCKETNODE_DATA_DIR=/data
ENV POCKETNODE_HOST=0.0.0.0
ENV POCKETNODE_PORT=8765

CMD ["pocketnode", "serve"]
