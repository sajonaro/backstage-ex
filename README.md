# Contoso Developer Portal - Backstage Setup

This repository contains a complete Backstage setup with Docker Compose, PostgreSQL database, and integration with your Azure DevOps project.

## Prerequisites

- Docker and Docker Compose installed
- Azure DevOps Personal Access Token for private repositories

## Quick Start

1. **Clone this repository**
   ```bash
   git clone <this-repo-url>
   cd backstage-ex
   ```

2. **Start the services**
   ```bash
   docker-compose up --build
   ```

3. **Access Backstage**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:7007

## Project Registration

### Your Azure DevOps Project

Your project "Reporting via AI Databricks POC" is configured to be automatically discovered by Backstage. To complete the registration:

1. **Add the catalog-info.yaml file to your Azure DevOps repository**
   
   Copy the contents of `sample-catalog-info.yaml` from this repository and create a new file called `catalog-info.yaml` in the root of your Azure DevOps repository:
   
   ```
   https://dev.azure.com/InnovationLabInsart/Innovation%20Lab/_git/Reporting-via-AI-databricks-poc
   ```

2. **Optional: Configure Azure DevOps Authentication**
   
   For private repositories, create a Personal Access Token in Azure DevOps and add it to your environment:
   
   ```bash
   export AZURE_DEVOPS_TOKEN=your_token_here
   ```
   
   Or add it to a `.env` file:
   ```
   AZURE_DEVOPS_TOKEN=your_token_here
   ```

## Configuration Files

### Key Files Explained

- **`docker-compose.yml`** - Orchestrates Backstage and PostgreSQL services
- **`Dockerfile`** - Builds the Backstage application container
- **`app-config.yaml`** - Main Backstage configuration including:
  - Database connection to PostgreSQL
  - Azure DevOps integration
  - Catalog locations
  - TechDocs configuration
- **`catalog-info.yaml`** - Defines the main system, domain, and team entities
- **`sample-catalog-info.yaml`** - Template for your Azure DevOps project registration

## Features Included

### 🏗️ Software Catalog
- Automatic discovery of your Azure DevOps project
- System and component relationships
- Team and ownership information

### 📚 TechDocs
- Documentation as code
- Automatic documentation generation
- Search and discovery

### 🔧 Scaffolding Templates
- Pre-configured software templates
- Standardized project creation

### 🔍 Search & Discovery
- Find services, APIs, and documentation
- Tag-based filtering
- Ownership tracking

## Database

The setup includes a PostgreSQL database with:
- Database: `backstage_plugin_catalog`
- User: `backstage`
- Password: `backstage`
- Port: `5432`

Data is persisted in a Docker volume `postgres_data`.

## Development

### Local Development

To run Backstage in development mode:

```bash
# Start only the database
docker-compose up postgres

# Install dependencies and run locally
yarn install
yarn dev
```

### Adding New Projects

1. Create a `catalog-info.yaml` file in your project repository
2. Add the repository URL to `app-config.yaml` under `catalog.locations`
3. Restart Backstage to discover the new project

### Customization

- **Themes**: Modify the frontend theme in `packages/app/src/App.tsx`
- **Plugins**: Add new plugins in `packages/app/src/plugins/`
- **Templates**: Add custom scaffolding templates
- **Integrations**: Configure additional Git providers in `app-config.yaml`

## Troubleshooting

### Common Issues

1. **Database Connection Issues**
   ```bash
   # Check if PostgreSQL is running
   docker-compose ps
   
   # View logs
   docker-compose logs postgres
   ```

2. **Azure DevOps Integration Issues**
   - Ensure your Personal Access Token has the correct permissions
   - Check that the repository URL is accessible
   - Verify the `catalog-info.yaml` file exists in your repository

3. **Build Issues**
   ```bash
   # Clean rebuild
   docker-compose down
   docker-compose build --no-cache
   docker-compose up
   ```

### Logs

View application logs:
```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f backstage
docker-compose logs -f postgres
```

## Next Steps

1. **Add your catalog-info.yaml** to your Azure DevOps repository
2. **Customize the configuration** to match your organization's needs
3. **Add more projects** by creating catalog-info.yaml files in other repositories
4. **Set up CI/CD integration** for automated deployments
5. **Configure authentication** for production use

## Support

For Backstage documentation and support:
- [Official Backstage Documentation](https://backstage.io/docs)
- [Backstage Community](https://github.com/backstage/backstage)
- [Azure DevOps Integration Guide](https://backstage.io/docs/integrations/azure/discovery)

## Architecture

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   Frontend      │    │    Backend       │    │   PostgreSQL    │
│   (React)       │◄──►│   (Node.js)      │◄──►│   Database      │
│   Port: 3000    │    │   Port: 7007     │    │   Port: 5432    │
└─────────────────┘    └──────────────────┘    └─────────────────┘
                                │
                                ▼
                       ┌──────────────────┐
                       │  Azure DevOps    │
                       │  Integration     │
                       └──────────────────┘
