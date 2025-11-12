FROM python:3.7 AS builder

WORKDIR /app

COPY requirements.txt .

RUN pip install -r requirements.txt

FROM python:3.7-slim

WORKDIR /app

COPY --from=builder /user/local/lib/python3.7/site-packages/ /user/local/lib/python3.7/site-packages/
COPY . . 
ENTRYPOINT ["python","run.py"]
