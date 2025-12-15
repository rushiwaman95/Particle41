# SimpleTimeService (Python) 🐍

A highly minimalist and secure microservice built using only the Python Standard Library.  
It returns the **current timestamp** and the **client’s IP address**, making it ideal for demos, health checks, or lightweight utility services.

---

## Quick Start

Follow these steps to build and run the container locally.

### **Prerequisites**
- **Docker** installed and running.

---

##  1. Build the Docker Image

Run the following command from the project root (where `Dockerfile` and `main.py` exist):

```bash
docker build -t simple-time-service-py:latest .

```

## 2. Run the Container
Execute the container, mapping port 8080 on your host machine to port 8080 inside the container.

```bash
docker run -d -p 8080:8080 --name time-service simple-time-service-py:latest

```
## 3. Test the Endpoint
Access the service via curl or your web browser:

```bash
curl http://localhost:8080/
```
Expected Output
The response will be a JSON object similar to this:

```JSON
{
  "timestamp": "2025-04-09T15:55:00Z",
  "ip": "172.17.0.1"
}