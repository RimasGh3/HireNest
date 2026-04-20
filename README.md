# HireNest - Fullstack Internship Platform

A modern internship platform built with Go (backend) and Next.js (frontend).

## 🚀 Quick Start with Docker

### Prerequisites

- Docker and Docker Compose installed
- Git

### 1. Clone the Repository

```bash
git clone <your-repo-url>
cd HireNest
```

### 2. Set Up Environment Variables

#### Backend (.env file in hirenest-backend/)

Create `hirenest-backend/.env`:

```
# Database Configuration
DATABASE_HOST=localhost
DATABASE_USER=admin
DATABASE_PASSWORD=Rimasgh3@kfupm
DATABASE_NAME=hirenest
DATABASE_PORT=5432
DATABASE_SSL_MODE=disable

# JWT Configuration
JWT_SECRET=&#@!$%&*()_+1234567890abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ

# MinIO Configuration
MINIO_ENDPOINT=api.s3.dev.is.sa
MINIO_ACCESS_KEY=QTpqT0AJYbcmIYJZeMzx
MINIO_SECRET_KEY=aCSTg9USn8prSdEWw9HyRhBJQ8ZaEUFrkkKdDBi8
MINIO_REGION=is-sa-eastern-1
MINIO_USE_SSL=true

# Server Configuration
SERVER_PORT=8080
CORS_ORIGIN=http://localhost:3000
```

#### Frontend (.env file in hirenest-frontend/)

Create `hirenest-frontend/.env`:

```
# API Configuration
NEXT_PUBLIC_API_BASE_URL=http://localhost:8080

# Environment
NODE_ENV=development
```

### 3. Run with Docker Compose

```bash
# Build and start all services
docker-compose up --build

# Or run in background
docker-compose up -d --build
```

### 4. Access the Application

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8080
- **Database**: localhost:5432

### 5. Useful Docker Commands

```bash
# View logs
docker-compose logs -f

# Stop services
docker-compose down

# Rebuild and restart
docker-compose up --build --force-recreate

# Access backend container
docker-compose exec backend sh

# Access frontend container
docker-compose exec frontend sh

# Access database
docker-compose exec db psql -U postgres -d hirenest
```

## 🛠️ Development Setup (Without Docker)

### Backend (Go)

```bash
cd hirenest-backend
go mod download
go run main.go
```

### Frontend (Next.js)

```bash
cd hirenest-frontend
npm install
npm run dev
```

## 📁 Project Structure

```
HireNest/
├── hirenest-backend/     # Go backend
│   ├── main.go
│   ├── models/
│   ├── routes/
│   ├── middleware/
│   ├── utils/
│   └── Dockerfile
├── hirenest-frontend/    # Next.js frontend
│   ├── src/
│   ├── public/
│   └── Dockerfile
└── docker-compose.yml
```

## 🔧 Configuration

### Environment Variables

The application uses environment variables for configuration. See the `.env` examples above for required variables.

### Database

- PostgreSQL 15
- Auto-migrated on startup
- Persistent volume for data storage

### File Storage

- MinIO S3-compatible storage
- Configured for resume and image uploads

## 🚀 Deployment

### Production Docker Setup

For production deployment, update the environment variables:

- Set `NODE_ENV=production` in frontend
- Use strong JWT secrets
- Configure production MinIO credentials
- Set appropriate CORS origins

### Docker Compose Production

```bash
# Use production compose file
docker-compose -f docker-compose.prod.yml up -d
```

## 🐛 Troubleshooting

### Common Issues

1. **Port conflicts**: Ensure ports 3000, 8080, and 5432 are available
2. **Database connection**: Check if PostgreSQL container is running
3. **Environment variables**: Verify all required .env files exist
4. **Build errors**: Clear Docker cache with `docker system prune`

### Logs

```bash
# View all logs
docker-compose logs

# View specific service logs
docker-compose logs backend
docker-compose logs frontend
docker-compose logs db
```

## 📝 API Documentation

The backend API runs on port 8080 with the following endpoints:

- `POST /register/student` - Student registration
- `POST /register/company` - Company registration
- `POST /login` - User login
- `GET /internships` - Get internships
- `POST /posting` - Post internship (company only)
- `POST /application` - Submit application (student only)
- And more...

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test with Docker
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License.

---
