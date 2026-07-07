# LearnForge Database Migration

A Node.js-based database migration service for the LearnForge application using Prisma ORM and PostgreSQL. This service handles database schema migrations and is designed to run in containerized environments with automated CI/CD deployment.

## Overview

This project provides automated database migration capabilities for the LearnForge application, featuring:
- Prisma ORM for database schema management
- PostgreSQL database support
- Docker containerization
- GitHub Actions CI/CD pipeline
- Semantic versioning with automated releases
- Multi-environment support (local, dev, uat, production)

## Prerequisites

- Node.js 20+
- PostgreSQL database
- Docker (for containerized deployment)
- AWS CLI (for environment configuration)

## Database Schema

The current database schema includes:

### User Model
- `id`: UUID primary key
- `email`: Unique email address
- `password`: User password (hashed)
- `createdAt`: Timestamp of creation
- `updatedAt`: Timestamp of last update

## Project Structure

```
learnforge-db-migration/
├── aws/
│   └── secrets/
│       └── local.env          # Local environment configuration
├── prisma/
│   ├── migrations/            # Database migration files
│   └── schema.prisma          # Prisma schema definition
├── .github/
│   └── workflows/
│       └── db-migration.yml   # GitHub Actions workflow
├── Dockerfile                 # Docker configuration
├── package.json              # Node.js dependencies
└── .releaserc                # Semantic release configuration
```

## Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd learnforge-db-migration
```

2. Install dependencies:
```bash
npm install
```

3. Set up environment variables:
```bash
# Copy the local environment file
cp aws/secrets/local.env .env
```

## Configuration

### Environment Variables

The application requires the following environment variables:

- `DATABASE_URL`: PostgreSQL connection string
  ```
  DATABASE_URL="postgresql://username:password@localhost:5432/database_name"
  ```

### AWS Configuration

For production deployments, the application uses AWS IAM roles and S3 for environment configuration:
- IAM Role: `arn:aws:iam::<your-aws-account-id>:role/GitHub`
- S3 Bucket: `antartyka-s3/environment-keys/postgres-db/`

## Usage

### Local Development

1. Ensure PostgreSQL is running
2. Set up your `.env` file with the correct `DATABASE_URL`
3. Run migrations:
```bash
npx prisma migrate deploy
```

### Docker Deployment

1. Build the Docker image:
```bash
docker build -t learnforge-db-migration .
```

2. Run the container:
```bash
docker run --env-file .env learnforge-db-migration
```

### Prisma Commands

- **Generate Prisma Client**: `npx prisma generate`
- **Deploy Migrations**: `npx prisma migrate deploy`
- **Create Migration**: `npx prisma migrate dev --name migration_name`
- **Reset Database**: `npx prisma migrate reset`
- **View Database**: `npx prisma studio`

## CI/CD Pipeline

The project includes a GitHub Actions workflow that:

1. Triggers on pushes to the `release/local` branch
2. Installs dependencies
3. Configures AWS credentials using OIDC
4. Downloads environment configuration from S3
5. Runs Prisma migrations
6. Executes semantic release for versioning

### Branch Strategy

- `main`: Production releases
- `release/uat`: UAT environment (prerelease)
- `release/dev`: Development environment (prerelease)
- `release/local`: Local environment (prerelease)

## Migration Management

### Creating New Migrations

1. Modify the Prisma schema (`prisma/schema.prisma`)
2. Create a new migration:
```bash
npx prisma migrate dev --name your_migration_name
```

3. Review the generated SQL in `prisma/migrations/`
4. Commit and push changes

### Applying Migrations

Migrations are automatically applied during deployment via:
- GitHub Actions (CI/CD)
- Docker container startup
- Manual execution: `npx prisma migrate deploy`

## Security

- Database credentials are managed through AWS Secrets Manager
- Environment files are stored securely in S3
- IAM roles are used for AWS authentication
- No sensitive data is committed to the repository

## Troubleshooting

### Common Issues

1. **Migration fails**: Check database connectivity and permissions
2. **Environment variables missing**: Verify `.env` file or AWS S3 configuration
3. **Prisma client not generated**: Run `npx prisma generate`

### Debug Mode

To debug environment configuration:
```bash
# View environment variables (remove in production)
cat .env
```

## Contributing

1. Create a feature branch from `release/local`
2. Make your changes
3. Test migrations locally
4. Create a pull request
5. Ensure CI/CD pipeline passes

## License

This project is private and unlicensed.

## Support

For issues and questions, please contact the development team or create an issue in the repository.