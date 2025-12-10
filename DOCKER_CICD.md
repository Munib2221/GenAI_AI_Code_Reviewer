# CI/CD and Docker Setup Documentation

## Project Overview
AI Code Reviewer is a Flask-based application that reviews code using multiple AI providers (OpenAI, Google Gemini, OpenRouter).

## Docker Setup

### Building Locally
```bash
# Build the Docker image
docker build -t ai-code-reviewer:latest .

# Run the container
docker run -p 5000:5000 --env-file .env ai-code-reviewer:latest
```

### Using Docker Compose
```bash
# Build and run with docker-compose
docker-compose up --build

# Run in background
docker-compose up -d

# Stop the container
docker-compose down
```

### Testing the Container
```bash
# Check container is running
docker ps

# View logs
docker logs <container-id>

# Access the application
curl http://localhost:5000/
```

## GitHub Container Registry (GHCR) Publishing

### Prerequisites
1. GitHub account
2. Repository with push permissions
3. GitHub Personal Access Token (PAT) with `write:packages` permission

### Setup Instructions

1. **Create a GitHub Personal Access Token:**
   - Go to Settings → Developer settings → Personal access tokens → Tokens (classic)
   - Create new token with `write:packages` and `read:packages` scopes
   - Copy the token

2. **Login to GHCR locally (optional for testing):**
   ```bash
   echo $PAT | docker login ghcr.io -u USERNAME --password-stdin
   ```

3. **Manual Push to GHCR:**
   ```bash
   # Build and tag
   docker build -t ghcr.io/<YOUR-GITHUB-USERNAME>/ai-code-reviewer:latest .

   # Push to GHCR
   docker push ghcr.io/<YOUR-GITHUB-USERNAME>/ai-code-reviewer:latest
   ```

### Automatic Publishing via GitHub Actions

The `.github/workflows/build-and-push.yml` workflow automatically:
- Builds the Docker image on push to `main` or `develop` branches
- Pushes to GHCR with automatic tagging
- Runs security scans with Trivy
- Lint and test on pull requests

**URL Format:** `ghcr.io/<YOUR-GITHUB-USERNAME>/ai-code-reviewer:latest`

## CI/CD Pipeline

### Workflow Triggers
- **Push to main/develop:** Builds and pushes to GHCR
- **Pull Requests:** Runs linting and tests
- **Tags:** Creates versioned releases

### Pipeline Stages

1. **Build and Push**
   - Sets up Docker Buildx
   - Authenticates with GHCR
   - Builds multi-stage image
   - Pushes with metadata tags

2. **Testing** (on PR)
   - Python setup and dependency installation
   - Flake8 linting
   - Pytest execution

3. **Security Scan**
   - Trivy vulnerability scanning
   - SARIF report generation
   - GitHub Security integration

## Configuration

### Environment Variables
Create a `.env` file:
```env
OPENAI_API_KEY=your_key_here
GEMINI_API_KEY=your_key_here
OPENROUTER_API_KEY=your_key_here
```

### .dockerignore
Optimizes image size by excluding unnecessary files during build.

### Multi-stage Build
The Dockerfile uses multi-stage builds to:
- Keep final image size minimal
- Separate build dependencies from runtime
- Improve build efficiency

## Usage Examples

### Pull and Run from GHCR
```bash
docker pull ghcr.io/<YOUR-GITHUB-USERNAME>/ai-code-reviewer:latest
docker run -p 5000:5000 --env-file .env ghcr.io/<YOUR-GITHUB-USERNAME>/ai-code-reviewer:latest
```

### Access the Application
- Web UI: `http://localhost:5000`
- Health check: `curl http://localhost:5000/`

## Troubleshooting

### GHCR Push Issues
- Verify PAT has `write:packages` permission
- Check token expiration
- Ensure repository is public or PAT has private repo access

### Docker Build Issues
- Check Python version compatibility (3.9+)
- Verify all required files are present
- Check `requirements.txt` for incompatible packages

### Container Runtime Issues
- Ensure `.env` file exists with required keys
- Check port 5000 is not in use
- Review container logs: `docker logs <container-id>`

## CI/CD Status

Check the status of the latest builds in the repository's "Actions" tab on GitHub.

## Additional Resources
- [Docker Documentation](https://docs.docker.com/)
- [GitHub Container Registry](https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-container-registry)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)
