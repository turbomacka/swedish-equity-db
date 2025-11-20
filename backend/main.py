from fastapi import FastAPI

app = FastAPI(title="Swedish Equity DB Backend")


@app.get("/health")
def health():
    return {"status": "ok"}

