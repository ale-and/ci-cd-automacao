# CI/CD Automação — API com Entrega Contínua

Projeto da disciplina de **Engenharia de Software** que demonstra um pipeline de CI/CD completo usando GitHub Actions, Docker e GHCR.

## Estrutura do Projeto

```
ci-cd-automacao/
├── app/
│   ├── __init__.py
│   └── main.py          # API FastAPI com endpoint GET /sum
├── test/
│   ├── __init__.py
│   └── test_main.py     # Teste unitário do endpoint /sum
├── .github/
│   └── workflows/
│       └── ci-cd.yml    # Pipeline CI/CD (testes → build → smoke test → push)
├── Dockerfile           # Imagem Docker da API (python:3.12-slim + uvicorn)
├── requirements.txt     # Dependências Python
└── README.md
```

## Endpoint

| Método | Rota | Parâmetros | Resposta |
|--------|------|------------|----------|
| GET | `/sum` | `a` (float), `b` (float) | `{"result": a + b}` |

**Exemplo:**
```
GET /sum?a=3&b=4  →  {"result": 7.0}
```

## Executar localmente

```bash
# Instalar dependências
pip install -r requirements.txt

# Rodar a API
uvicorn app.main:app --host 0.0.0.0 --port 8000

# Rodar testes
pytest -v
```

## Docker

```bash
# Build da imagem
docker build -t ci-cd-automacao .

# Rodar o container
docker run -d -p 8000:8000 ci-cd-automacao

# Smoke test
curl http://localhost:8000/sum?a=2&b=3
```

## Pipeline CI/CD

O workflow (`.github/workflows/ci-cd.yml`) é disparado automaticamente em todo `push` na branch `main` e executa:

1. **Testes** — `pytest` valida o endpoint `/sum`
2. **Build** — constrói a imagem Docker
3. **Smoke test** — sobe o container e verifica se `/sum` responde corretamente
4. **Push** — publica a imagem no GHCR com as tags `latest` e `<sha>`
