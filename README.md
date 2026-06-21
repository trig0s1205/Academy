# Academy - Plataforma de Gestión Educativa

Proyecto unificado del Hackathon que incluye:
- **Backend API** (Express + Prisma + TypeScript)
- **Intelligence Agent** (FastAPI + MCP + Python)
- **Frontend** (React + TypeScript + Vite)
- **PostgreSQL** + **Redis**

## 🚀 Inicio Rápido

### Opción 1: Docker (Recomendado)

```bash
# 1. Clonar el repositorio
git clone <tu-repo-url>
cd Academy

# 2. Configurar variables de entorno
copy .env.example .env
# Edita .env y configura tus secrets (JWT, OPENROUTER_API_KEY, etc.)

# 3. Levantar todos los servicios
docker compose up -d

# 4. Ver logs
docker compose logs -f
```

**Servicios disponibles:**
- Backend API: http://localhost:3000
- Agent: http://localhost:8000
- PostgreSQL: localhost:5435
- Redis: localhost:6379

### Opción 2: Desarrollo Local

#### 1. Levantar PostgreSQL y Redis

```bash
docker compose up postgres redis -d
```

#### 2. Backend

```bash
cd backend

# Crear .env
copy .env.example .env

# Instalar dependencias
pnpm install

# Generar Prisma Client
pnpm prisma:generate

# Aplicar schema a la base de datos
pnpm db:push

# Iniciar en modo desarrollo
pnpm dev
```

Backend disponible en: http://localhost:3000

#### 3. Agent

```bash
cd agent

# Instalar dependencias
pip install -e .

# Crear .env (copiar variables del .env de la raíz)
# Configura: OPENROUTER_API_KEY, DATABASE_URL, etc.

# Iniciar agent
python -m uvicorn api.main:app --host 0.0.0.0 --port 8000 --reload
```

Agent disponible en: http://localhost:8000

#### 4. Frontend

```bash
cd frontend

# Instalar dependencias
pnpm install

# Iniciar en modo desarrollo
pnpm dev
```

Frontend disponible en: http://localhost:5173

## 📁 Estructura del Proyecto

```
Academy/
├── backend/              # API REST (Node.js + Express + Prisma)
│   ├── controllers/      # Controladores de rutas
│   ├── services/         # Lógica de negocio
│   ├── middlewares/      # Middlewares (auth, errors, etc.)
│   ├── routes/           # Definición de rutas
│   ├── libs/             # Utilidades (prisma, redis, jwt)
│   ├── prisma/           # Schema y migraciones de Prisma
│   └── tests/            # Tests unitarios
│
├── agent/                # Intelligence Agent (Python + FastAPI)
│   ├── mcp_server/       # Servidor MCP
│   ├── agent/            # Lógica del agente
│   ├── api/              # API HTTP (FastAPI)
│   ├── broker/           # Message broker (Redis Pub/Sub)
│   └── config/           # Configuración
│
├── frontend/             # Interfaz web (React + TypeScript + Vite)
│   ├── src/
│   │   ├── components/   # Componentes reutilizables
│   │   ├── pages/        # Páginas/vistas
│   │   ├── hooks/        # Custom hooks
│   │   └── lib/          # Utilidades
│   └── public/           # Assets estáticos
│
├── docker-compose.yml    # Orquestación de servicios
├── .env                  # Variables de entorno (no subir a git)
├── .env.example          # Ejemplo de variables de entorno
└── README.md             # Este archivo
```

## 🔧 Comandos Útiles

### Docker

```bash
# Detener servicios
docker compose down

# Reconstruir imágenes
docker compose build

# Ver estado
docker compose ps

# Ver logs de un servicio específico
docker compose logs -f api
docker compose logs -f agent

# Ejecutar comando en un contenedor
docker compose exec api sh
docker compose exec agent bash
```

### Backend

```bash
cd backend

# Desarrollo
pnpm dev

# Build para producción
pnpm build

# Iniciar en producción
pnpm start

# Tests
pnpm test

# Prisma
pnpm prisma:generate    # Generar cliente
pnpm prisma:migrate     # Crear migración
pnpm db:push            # Aplicar schema sin migración
```

### Agent

```bash
cd agent

# Desarrollo
python -m uvicorn api.main:app --reload --port 8000

# Tests
pytest

# Linting
ruff check .
```

### Frontend

```bash
cd frontend

# Desarrollo
pnpm dev

# Build
pnpm build

# Preview build
pnpm preview

# Tests
pnpm test

# Linting
pnpm lint
```

## 📊 Base de Datos

### Aplicar cambios al schema

```bash
cd backend
pnpm db:push
```

### Crear migraciones

```bash
cd backend
pnpm prisma:migrate
```

### Ver datos con Prisma Studio

```bash
cd backend
npx prisma studio
```

## 🧪 Testing

```bash
# Backend tests
cd backend && pnpm test

# Agent tests
cd agent && pytest

# Frontend tests
cd frontend && pnpm test
```

## 🔐 Variables de Entorno

### Raíz (`.env` para Docker Compose)

```env
JWT_ACCESS_SECRET=<secret>
JWT_REFRESH_SECRET=<secret>
OPENROUTER_API_KEY=<key>
OPENROUTER_MODEL=openrouter/free
LOG_LEVEL=INFO
```

### Backend (`backend/.env`)

```env
PORT=3000
NODE_ENV=development
DATABASE_URL=postgresql://postgres:postgres@localhost:5435/hacklaton_db?schema=public
REDIS_URL=redis://localhost:6379
JWT_ACCESS_SECRET=<secret>
JWT_REFRESH_SECRET=<secret>
INTELLIGENCE_AGENT_URL=http://localhost:8000
```

## 🐛 Troubleshooting

### Error: "Prisma Client not generated"

```bash
cd backend
pnpm prisma:generate
```

### Error: "Cannot connect to Redis"

```bash
# Verificar que Redis está corriendo
docker compose ps redis

# O levantar solo Redis
docker compose up redis -d
```

### Error: "Cannot connect to database"

```bash
# Verificar que PostgreSQL está corriendo
docker compose ps postgres

# O levantar solo PostgreSQL
docker compose up postgres -d
```

### Reiniciar base de datos desde cero

⚠️ **Esto borra todos los datos**

```bash
docker compose down -v
docker compose up postgres redis -d
cd backend && pnpm db:push
```

## 📚 Documentación Adicional

- [Docker Setup](./README.docker.md) - Guía detallada de Docker
- [Backend API](./backend/README.md) - Documentación del backend
- [Intelligence Agent](./agent/README.md) - Documentación del agent
- [Frontend](./frontend/README.md) - Documentación del frontend

## 🤝 Contribuir

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📝 Licencia

Este proyecto fue creado para el Hackathon.

## 👥 Equipo

Desarrollado por el equipo de Academy para el Hackathon.
