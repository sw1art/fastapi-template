# FastAPI Production Template

🚀 Production-ready FastAPI template, layered architecture, and complete development ecosystem.

## Features

- ✅ **Layered Architecture** (Clean/Hexagonal)
- ✅ **Authentication & Authorization** (JWT + OAuth2)
- ✅ **Database** (PostgreSQL + SQLAlchemy 2.0 + Alembic)
- ✅ **Caching** (Redis)
- ✅ **Message Queue** (RabbitMQ + aio-pika)
- ✅ **Admin Panel** (SQLAdmin)
- ✅ **Monitoring** (Sentry + Prometheus)
- ✅ **Testing** (Pytest + Factory Boy)
- ✅ **CI/CD** (GitHub Actions)
- ✅ **Docker** (Multi-stage builds)
- ✅ **Security** (Rate limiting, CORS, Helmet headers)
- ✅ **Pre-commit hooks** (Black, MyPy, Ruff, etc.)

## Quick Start

```bash
# Clone repository
git clone https://github.com/sw1art/fastapi-template.git
cd fastapi-template

# Copy environment variables
cp .env.example .env.development

# Start with Docker Compose
docker-compose up -d

# Or for development
make dev