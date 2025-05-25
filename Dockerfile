FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy project files
COPY . .

# Install dependencies
RUN pip install --no-cache-dir requests mcp[cli] fastmcp

# Set environment variables
ENV PYTHONUNBUFFERED=1

# Expose port 9000
EXPOSE 9000


# Run the application
CMD ["python", "kanka_mcp.py"]
