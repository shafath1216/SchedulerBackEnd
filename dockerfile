# Use a lightweight official Python image
FROM python:3.12-slim

# Prevent Python from writing pyc files and enable unbuffered output
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Set the working directory
WORKDIR /app

# Create the directory for the persistent database volume
RUN mkdir -p /app/db_data

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code
COPY . .

# Expose the Gunicorn port
EXPOSE 18000

# Use a shell command to run migrations AND start Gunicorn
# The '&&' ensures Gunicorn only starts if the migration succeeds
CMD python manage.py migrate && gunicorn --bind 0.0.0.0:18000 todoapi.wsgi:application
