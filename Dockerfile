# faulty on purpose: an old base image, and it runs as root
FROM python:3.8
COPY . /srv
RUN pip install -r /srv/requirements.txt
EXPOSE 22 8000
CMD ["python", "/srv/app/report.py", "/srv"]
