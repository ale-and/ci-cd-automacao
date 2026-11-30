from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)

def test_sum_success():
    response = client.get("/sum", params={"a": 3, "b": 4})
    assert response.status_code == 200
    assert response.json() == {"result": 7}
