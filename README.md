# Philosophers Catalogue

A web catalogue of philosophers, their works and philosophical notions, with personalised recommendations. Built as a diploma project.

## Table of Contents

- [Features](#features)
- [Architecture](#architecture)
- [Tech Stack](#tech-stack)
- [Getting Started](#getting-started)
- [Configuration](#configuration)
- [Project Structure](#project-structure)
- [Development](#development)
- [Contributing](#contributing)

## Features

- Browse philosophers, works, notions, branches and schools.
- User accounts and authentication (ASP.NET Core Identity API endpoints).
- User interactions with catalogue items, used as input for recommendations.
- Recommendation algorithms over catalogue data, including an embedding-based similarity service.
- Data enrichment from Wikipedia and Wikidata via a scheduled Quartz job.
- OpenAPI documentation with Scalar UI in development.

## Architecture

```
client (React, :5173) --> server (ASP.NET Core, :8080) --> PostgreSQL (:5432)
                                  |
                                  +--> recommenderService (FastAPI, :8000)
```

The server owns the data and the recommendation logic. The Python service computes text-embedding similarity (sentence-transformers + cosine similarity) for catalogue items.

## Tech Stack

| Part | Stack |
|---|---|
| Client (`client/`) | React 19, TypeScript, Vite, MUI, zustand, react-hook-form, react-router-dom |
| Server (`Philosophers-Catalogue/`) | C#, .NET 9, ASP.NET Core, Identity, Quartz |
| Data access (`Philosophers-Catalogue.DataAccess/`) | EF Core, Npgsql, NodaTime, PostgreSQL |
| Recommender (`recommenderService/`) | Python 3.12, FastAPI, scikit-learn, sentence-transformers |

## Getting Started

### Prerequisites

- [Docker](https://www.docker.com/) with Docker Compose

### Run

The whole application (database, API, client) starts with one command:

```bash
docker compose up --build
```

| Service | URL |
|---|---|
| Client | http://localhost:5173 |
| API | http://localhost:8080 |
| PostgreSQL | localhost:5432 |

Stop with `docker compose down`. Add `-v` to also delete the database volume.

The recommender service is commented out in `compose.yaml`. Enable it after fixing its volume mount.
## Configuration

| Setting | Where | Purpose |
|---|---|---|
| `ConnectionStrings:DefaultConnection` | `Philosophers-Catalogue/appsettings.json` | PostgreSQL connection |
| `Wikipedia:RuWikiBaseUrl`, `Wikipedia:WikidataBaseUrl` | `Philosophers-Catalogue/appsettings.json` | Wikipedia/Wikidata API endpoints |
| `VITE_BASE_API_URL` | `client/.env`, `compose.yaml` | API base URL for the client |

Credentials in `compose.yaml` and `appsettings.json` are development defaults. Change them for any real deployment.

## Project Structure

```
client/                              React + TypeScript SPA
Philosophers-Catalogue/              ASP.NET Core API, services, Quartz jobs
Philosophers-Catalogue.DataAccess/   EF Core models, configurations, migrations, seed data
recommenderService/                  FastAPI embedding-similarity service
docs/                                Agent and domain documentation
compose.yaml                         Local multi-service environment
```

## Development

```bash
cd client && pnpm lint && pnpm build           # client checks
dotnet build Philosophers-Catalogue/Philosophers-Catalogue.csproj   # server build (same as CI)
```

Schema changes need an EF Core migration in `Philosophers-Catalogue.DataAccess/Migrations`. See [AGENTS.md](AGENTS.md) for working conventions.

## Contributing

1. Create a branch from `main`.
2. Keep changes small and focused.
3. Make sure the server builds and the client passes `pnpm lint` and `pnpm build`.
4. Open a pull request against `main`.

