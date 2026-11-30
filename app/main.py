from fastapi import FastAPI, HTTPException

app = FastAPI()

@app.get("/sum")
def sum_endpoint(a: float, b: float):
    """Return the sum of a and b."""
    try:
        return {"result": a + b}
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))
