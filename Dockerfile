FROM python:3.11-slim
RUN useradd -m -u 1000 user
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY --chown=user . .
USER user
ENV HF_HOME=/tmp/hf \
    DEEPSHIELD_DB=/tmp/deepshield.db \
    DEEPSHIELD_HOSTS="*"
# Add DEEPSHIELD_ORIGINS (your Vercel URL) as a Space variable.
EXPOSE 7860
CMD ["uvicorn", "backend.main:app", "--host", "0.0.0.0", "--port", "7860"]
