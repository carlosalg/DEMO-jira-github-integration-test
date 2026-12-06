
from fastapi import FastAPI

app = FastAPI(title="CI Pipeline Learning Lab")


@app.get("/")
def root():
    return {"message": "CI Pipeline Learning Lab"}


@app.get("/health")
def health_check():
    return {
        "status": "healthy",
        "service": "ci-pipeline"
    }
