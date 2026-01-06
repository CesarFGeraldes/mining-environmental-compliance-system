from fastapi import FastAPI

app = FastAPI(title="Mining Environmental Compliance System")

@app.get("/health")
def health():
    return {"status": "ok"}