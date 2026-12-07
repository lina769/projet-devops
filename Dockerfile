
ARG RUNTIME=3.11

FROM python:${RUNTIME}-slim AS builder

WORKDIR /build

COPY app/requirements.txt .

RUN pip install --no-cache-dir --target=/install -r requirements.txt

FROM python:${RUNTIME}-slim

ARG RUNTIME

LABEL runtime="${RUNTIME}"

WORKDIR /app

COPY --from=builder /install /usr/local/lib/python${RUNTIME}/site-packages

COPY app/ .

EXPOSE 5000

CMD ["python", "app.py"]
