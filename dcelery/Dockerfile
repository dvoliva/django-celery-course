FROM python:3.11.4-alpine

WORKDIR /usr/src/app

#evita que se creen archivos .pyc
ENV PYTHONDONTWRITEBYTECODE 1
#evita que se guarde el buffer de salida, para que se muestre en tiempo real
ENV PYTHONUNBUFFERED 1

RUN pip install --upgrade pip
COPY ./requirements.txt /usr/src/app/requirements.txt
RUN pip install -r requirements.txt

COPY ./entrypoint.sh /usr/src/app/entrypoint.sh

COPY . /usr/src/app/

ENTRYPOINT ["/usr/src/app/entrypoint.sh"]
