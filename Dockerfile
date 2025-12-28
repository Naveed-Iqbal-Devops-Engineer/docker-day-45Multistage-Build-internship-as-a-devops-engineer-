FROM python:3.8 AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --prefix=/install -r requirements.txt

FROM python:3.8-slim AS final
WORKDIR /app
ENV PYTHONUNBUFFERED=1
COPY --from=builder /install /usr/local
COPY . .

RUN python manage.py migrate

EXPOSE 12000
CMD ["python","manage.py","runserver","0.0.0.0:12000"]
