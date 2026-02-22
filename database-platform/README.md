# Database Platform - Day 2 Project

Multi-container database development environment.

## Services

| Service | Port | Credentials |
|---------|------|-------------|
| MySQL | 3306 | devops / devops123 |
| PostgreSQL | 5433 | devops / devops123 |
| MongoDB | 27017 | admin / admin123 |
| Redis | 6379 | Password: redis123 |
| phpMyAdmin | 8080 | devops / devops123 |

## Commands
```bash
# Start all
docker compose up -d

# View status
docker compose ps

# View logs
docker compose logs -f

# Stop all
docker compose down
```

## Access

- phpMyAdmin: http://localhost:8080
- MySQL: localhost:3306
- PostgreSQL: localhost:5433
- MongoDB: localhost:27017
- Redis: localhost:6379

---
**Day 2 - Frank Anning**

## Known Issues
- phpMyAdmin has DNS resolution issues (network configuration)
- Workaround: Use CLI access or VS Code database extensions

## Accessing Databases

### MySQL (Works!)
```bash
docker compose exec mysql mysql -u devops -pdevops123 devops_db
```

### PostgreSQL (Works!)
```bash
docker compose exec postgres psql -U devops -d devops_db
```

### MongoDB (Works!)
```bash
docker compose exec mongodb mongosh -u admin -p admin123
```

### Redis (Works!)
```bash
docker compose exec redis redis-cli -a redis123
```

## Known Issues
- phpMyAdmin has DNS resolution issues (network configuration)
- Workaround: Use CLI access or VS Code database extensions

## Accessing Databases

### MySQL (Works!)
```bash
docker compose exec mysql mysql -u devops -pdevops123 devops_db
```

### PostgreSQL (Works!)
```bash
docker compose exec postgres psql -U devops -d devops_db
```

### MongoDB (Works!)
```bash
docker compose exec mongodb mongosh -u admin -p admin123
```

### Redis (Works!)
```bash
docker compose exec redis redis-cli -a redis123
```
