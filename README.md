# Custom Node-RED Docker Image

This repository contains a customized Node-RED Docker image with pre-installed contrib nodes.

## Features

- Based on the official Node-RED Docker image
- Pre-installed contrib nodes for extended functionality
- Automated builds via GitHub Actions
- Easy customization through browser editing

## Installed Nodes

- `node-red-dashboard` - Create dashboards
- `node-red-contrib-telegrambot` - Telegram integration
- `node-red-node-email` - Email functionality
- `node-red-contrib-moment` - Date/time manipulation

## Quick Start

### Pull and Run

```bash
docker pull ghcr.io/<your-username>/nodered-custom:latest
docker run -d -p 1880:1880 -v node_red_data:/data --name mynodered ghcr.io/<your-username>/nodered-custom:latest
```

Access Node-RED at `http://localhost:1880`

### Using Docker Compose

Create a `docker-compose.yml`:

```yaml
version: '3.8'
services:
  node-red:
    image: ghcr.io/<your-username>/nodered-custom:latest
    ports:
      - "1880:1880"
    volumes:
      - node_red_data:/data
    environment:
      - TZ=America/New_York
    restart: unless-stopped

volumes:
  node_red_data:
```

Run with: `docker-compose up -d`

## Customization

### Adding More Nodes

1. Edit the `Dockerfile` in GitHub's web interface
2. Add your desired nodes to the `RUN npm install` line
3. Commit the changes
4. GitHub Actions will automatically build and push the new image

### Finding Node Packages

Search for nodes at: https://flows.nodered.org/

## Build Information

- **Registry**: GitHub Container Registry (ghcr.io)
- **Automated Builds**: Triggered on push to main/master branch
- **Manual Builds**: Available via "Actions" → "Build and Push Docker Image" → "Run workflow"

## Setup Instructions

### First-Time Setup

1. **Create the repository** on GitHub
2. **Enable GitHub Container Registry**:
   - Go to your GitHub profile → Settings → Developer settings → Personal access tokens
   - Or let GitHub Actions use the automatic `GITHUB_TOKEN`
3. **Add the files**:
   - Create `Dockerfile` in the root
   - Create `.github/workflows/docker-build.yml`
4. **Push changes** - the workflow will run automatically

### Alternative: Using Docker Hub

If you prefer Docker Hub over GitHub Container Registry:

1. Create a Docker Hub account and repository
2. Add secrets to your GitHub repository:
   - `Settings` → `Secrets and variables` → `Actions`
   - Add `DOCKERHUB_USERNAME` and `DOCKERHUB_TOKEN`
3. Edit the workflow file and uncomment the Docker Hub login section
4. Update the `REGISTRY` env variable to your Docker Hub username

## Troubleshooting

### Workflow Fails

- Check the "Actions" tab for error details
- Ensure you have proper permissions for the container registry
- Verify the Dockerfile syntax

### Node Installation Fails

- Check if the node package name is correct
- Some nodes may have additional dependencies - add them to the Dockerfile

## License

MIT License - Feel free to use and modify as needed.
