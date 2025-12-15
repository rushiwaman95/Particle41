FROM python:3.11-alpine

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Create a non-root user and group
RUN adduser -D -u 10001 appuser

# Set working directory
WORKDIR /app

# Copy application code
COPY main.py .

# Change ownership of the application files to the non-root user
RUN chown appuser:appuser /app/main.py

# Switch to non-root user
USER appuser

# Expose the port
EXPOSE 8080

# Run the application
CMD ["python", "main.py"]