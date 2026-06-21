# Docker Setup - Academy Hackathon

Este proyecto unificado incluye el **backend API** (Node.js) y el **agent** (Python) junto con PostgreSQL y Redis.

## Estructura del Proyecto

```
Academy/
├── backend/          # API Express + Prisma
├── agent/            # Intelligence Agent (FastAPI + MCP)
├── frontend/         # React (desarrollo local)
├── docker-compose.yml
└── .env
```

## Configuración Rápida

### 1. Crear archivo de variables de entorno

```bash
# En la raíz del proyecto
copy .env.example .env
```

Edita `.env` y configura:
- `JWT_ACCESS_SECRET` y `JWT_REFRESH_SECRET` (strings aleatorios largos)
- `OPENROUTER_API_KEY` (si vas a usar el agent con OpenRouter)

### 2. Levantar todos los servicios

```bash
docker compose up -d
```

Esto levanta:
- **PostgreSQL** en puerto `5435`
- **Redis** en puerto `6379`
- **Backend API** en puerto `3000`
- **Agent** en puerto `8000`

### 3. Ver logs

```bash
# Todos los servicios
docker compose logs -f

# Solo un servicio
docker compose logs -f api
docker compose logs -f agent
```

### 4. Verificar que todo funciona

```bash
# Health check del backend
curl http://localhost:3000/health

# Health check del agent
curl http://localhost:8000/health
```

## Desarrollo Local (sin Docker)

Si prefieres desarrollar localmente:

### Backend

```bash
cd backend

# Crear .env local
copy .env.example .env

# Levantar solo PostgreSQL y Redis con Docker
docker compose up postgres redis -d

# Instalar dependencias
pnpm install

# Generar Prisma Client
pnpm prisma:generate

# Ejecutar migraciones
pnpm db:push

# Iniciar en modo desarrollo
pnpm dev
```

### Agent

```bash
cd agent

# Crear .env local
# (copia las variables necesarias del .env.example de la raíz)

# Instalar dependencias
pip install -e .

# Iniciar agent
python -m uvicorn api.main:app --host 0.0.0.0 --port 8000 --reload
```

## Comandos Útiles

```bash
# Detener todos los servicios
docker compose down

# Detener y eliminar volúmenes (⚠️ borra la base de datos)
docker compose down -v

# Reconstruir imágenes
docker compose build

# Reconstruir y levantar
docker compose up --build -d

# Ver estado de servicios
docker compose ps

# Ejecutar comandos dentro de un contenedor
docker compose exec api sh
docker compose exec agent bash
```

## Puertos

| Servicio   | Puerto Host | Puerto Contenedor |
|------------|-------------|-------------------|
| PostgreSQL | 5435        | 5432              |
| Redis      | 6379        | 6379              |
| Backend API| 3000        | 3000              |
| Agent      | 8000        | 8000              |

## Variables de Entorno

### Backend API (container)
- `PORT=3000`
- `NODE_ENV=production`
- `DATABASE_URL` (conecta a postgres:5432 dentro de Docker)
- `REDIS_URL` (conecta a redis:6379 dentro de Docker)
- `INTELLIGENCE_AGENT_URL=http://intelligence-agent:8000`
- `JWT_ACCESS_SECRET`
- `JWT_REFRESH_SECRET`

### Agent (container)
- `OPENROUTER_API_KEY`
- `OPENROUTER_BASE_URL=https://openrouter.ai/api/v1`
- `OPENROUTER_MODEL`
- `DATABASE_URL` (conecta a postgres:5432 dentro de Docker)
- `BACKEND_URL=http://hacklaton-api:3000`
- `AGENT_PORT=8000`
- `LOG_LEVEL=INFO`

## Troubleshooting

### Error: "Cannot connect to Redis"
```bash
# Verificar que Redis está corriendo
docker compose ps redis

# Ver logs de Redis
docker compose logs redis
```

### Error: "Prisma Client not generated"
```bash
# Entrar al contenedor del backend
docker compose exec api sh

# Generar Prisma Client
pnpm prisma:generate
```

### Reiniciar base de datos desde cero
```bash
docker compose down -v
docker compose up -d
```
