FROM python:3.10-slim

WORKDIR /code

COPY app/my_project/auth/requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

ENV PYTHONPATH=/code

EXPOSE 5000

CMD ["python", "app/my_project/auth/app.py"]