# CI/CD Automação — API com Entrega Contínua

Projeto da disciplina de **Engenharia de Software** (Entrega Contínua e Automação) utilizando **FastAPI**, **pytest**, **Docker**, **GitHub Actions** e **GHCR**.

## Estrutura do Projeto

```
ci-cd-automacao/
├── app/
│   ├── __init__.py
│   └── main.py              # API FastAPI (/health, /hello, /echo, /sum)
├── test/
│   ├── __init__.py
│   └── test_main.py         # Testes automatizados com pytest
├── .github/
│   └── workflows/
│       └── ci-cd.yml        # Pipeline CI/CD (testes → build → smoke test → push GHCR)
├── Dockerfile               # Imagem Docker (python:3.12-slim + uvicorn)
├── pytest.ini               # Configuração do pytest
├── requirements.txt         # Dependências Python
└── README.md
```

## Endpoints

| Método | Rota | Exemplo | Resposta |
|--------|------|---------|----------|
| `GET` | `/health` | `/health` | `{"status": "ok"}` |
| `GET` | `/hello` | `/hello?name=junior` | `{"message": "hello, junior"}` |
| `POST` | `/echo` | `{"text": "abc"}` | `{"text": "abc", "length": 3}` |
| `GET` | `/sum` | `/sum?a=3&b=4` | `{"result": 7.0}` |

## Executar localmente

```bash
pip install -r requirements.txt
pytest -v
uvicorn app.main:app --reload --port 8000
```

## Docker

```bash
docker build -t minha-api:local .
docker run --rm -p 8000:8000 minha-api:local
curl -f http://localhost:8000/health
curl -f "http://localhost:8000/sum?a=2&b=3"
```

## Pipeline CI/CD

Em todo `push` na branch `main`, o GitHub Actions executa 4 etapas em sequência:

1. **Run Tests (CI)** — executa a suíte de testes com `pytest`
2. **Build Docker Image** — gera a imagem com as tags `latest` e `<sha>`
3. **Smoke Test** — sobe o container e valida `/health` e `/sum`
4. **Publish to GHCR (CD)** — publica a imagem no GitHub Container Registry (`latest` + `<sha>`)
