# Pygeoapi NetCDF (xarray) Docker Setup

This repository contains a minimal **Docker-based deployment of
pygeoapi** configured to serve **NetCDF (`.nc`) data using the xarray
provider**.

The setup is designed to make it easy to:

-   Run a local pygeoapi instance
-   Serve NetCDF datasets through OGC API endpoints
-   Package the configuration in a reproducible Docker environment
-   Share or deploy the service easily

------------------------------------------------------------------------

# Architecture

The repository runs a single container:

-   **pygeoapi container**
    -   Built from a custom Dockerfile
    -   Serves pygeoapi on port `80` inside the container
    -   Exposes the service on **localhost:5000**
    -   Uses **xarray provider** to serve NetCDF data

```{=html}
<!-- -->
```
    Client → localhost:5000 → Docker container → pygeoapi → NetCDF data

------------------------------------------------------------------------

# Repository Structure

    .
    ├── docker-compose.yml
    ├── Dockerfile
    ├── pygeoapi-config.yml
    ├── data/
    │   └── your-data.nc
    └── README.md

### Files

**docker-compose.yml**\
Defines the pygeoapi service and container configuration.

**Dockerfile**\
Builds a custom pygeoapi image with xarray support.

**pygeoapi-config.yml**\
pygeoapi configuration file defining services, collections, and
providers.

**data/**\
Directory containing NetCDF files served by pygeoapi.

------------------------------------------------------------------------

# Requirements

You must have the following installed:

-   Docker
-   Docker Compose

Verify installation:

    docker --version
    docker compose version

------------------------------------------------------------------------

# Running the Service

Clone the repository:

    git clone <your-repo-url>
    cd <repo>

Start the service:

    docker compose up --build

Once running, the API will be available at:

    http://localhost:5000

------------------------------------------------------------------------

# Example Endpoints

pygeoapi exposes standard OGC API endpoints.

### Landing Page

    http://localhost:5000

### OpenAPI definition

    http://localhost:5000/openapi

### Collections

    http://localhost:5000/collections

### Specific collection

    http://localhost:5000/collections/<collection-id>

------------------------------------------------------------------------

# Data Configuration

NetCDF datasets are mounted into the container using Docker volumes:

    volumes:
      - ./data:/data:ro

Your `pygeoapi-config.yml` should reference the dataset path:

    provider:
      name: xarray
      data: /data/your-file.nc

------------------------------------------------------------------------

# Configuration

Environment variables used by the container:

  Variable                Description
  ----------------------- ----------------------------
  `PYGEOAPI_SERVER_URL`   Public URL of the API
  `PYGEOAPI_CONFIG`       Path to configuration file

Example:

    PYGEOAPI_SERVER_URL=http://localhost:5000
    PYGEOAPI_CONFIG=/pygeoapi/local.config.yml

------------------------------------------------------------------------

# Development Notes

This repository is intended for:

-   Testing pygeoapi with NetCDF datasets
-   Prototyping geospatial APIs
-   Deploying environmental or scientific datasets

Because pygeoapi is fully standards-compliant, the API supports:

-   **OGC API Features**
-   **OGC API Coverages**
-   **OGC API Processes** (if configured)

------------------------------------------------------------------------

# Useful Links

pygeoapi documentation:

https://docs.pygeoapi.io/

pygeoapi GitHub:

https://github.com/geopython/pygeoapi

------------------------------------------------------------------------

# License

MIT License

