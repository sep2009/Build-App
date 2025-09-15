FROM python:3.13-slim-bookworm

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /App

COPY requirements.txt /App/

RUN pip3 install --upgrade pip

RUN pip3 install -r requirements.txt

COPY ./core /App/

CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]