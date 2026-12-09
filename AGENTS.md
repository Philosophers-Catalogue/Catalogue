# AGENTS.md

## Project

Philosophers Catalogue: catalogue of philosophers, works, notions, with recommendations.

| Part | Path | Stack |
|---|---|---|
| Client | `client/` | React 19, TypeScript, Vite, MUI, zustand, react-hook-form, react-router-dom. pnpm |
| Server | `Philosophers-Catalogue/` | C# / ASP.NET Core (.NET 9), Identity API endpoints, Quartz job (`WikipediaApiParser`), PostgreSQL |
| Data access | `Philosophers-Catalogue.DataAccess/` | EF Core, Npgsql, NodaTime, entity configs, migrations, seed data |
| Recommender | `recommenderService/` | Python 3.12, FastAPI, sentence-transformers, scikit-learn (embeddings + cosine similarity). uv. |

Server owns recommendation algorithms over catalogue data (philosophers, works, notions, user `Interaction`s). Embedding-based part lives in `recommenderService/` (currently commented out in `compose.yaml`).

## Commands

- Client: `cd client; pnpm install; pnpm dev | pnpm build | pnpm lint`
- Server: `dotnet build Philosophers-Catalogue/Philosophers-Catalogue.csproj` (same as CI, `.github/workflows/dotnet.yml`)
- Full stack: `docker compose up --build` (db `5432`, API `8080`, client `5173`)
- Recommender: `cd recommenderService; uv sync; uvicorn main:app --port 8000`
- No test projects exist yet.

## Recommendations for future sessions

- Read `GLOSSARY.md` and `docs/adr/` first (see Domain docs below). Use their terms.
- Keep layers split: entities and EF config in `DataAccess`; HTTP and services in `Philosophers-Catalogue`; UI only in `client/src`.
- Schema change: add EF migration in `Philosophers-Catalogue.DataAccess/Migrations`. Never hand-edit `*.Designer.cs` or the model snapshot. Seed data lives in `Data/PhilosophySeedData.cs`.
- Client API calls go in `client/src/api`, shared types in `client/src/types`. Keep types in sync with server DTOs. Base URL comes from `VITE_BASE_API_URL`.
- Recommendation work: keep algorithms behind one interface so the C# collaborative/content methods and the Python embedding service stay swappable and comparable. Define metrics (precision@k, recall@k, NDCG) before tuning.
- Add tests with any new algorithm. Small fixed dataset, deterministic output.
- Do not commit secrets. `compose.yaml` holds dev-only DB credentials; `client/.env` is local config.
- Do not touch `bin/`, `obj/`, `node_modules/`.
- This is a diploma project (docs and drawings in `Чертежи/`). Keep changes small, reviewable, and explain algorithm choices in an ADR.
- Compose mounts `.` for the recommender (commented out): fix volume path before enabling.
## Agent skills

### Issue tracker

Issues live in GitHub Issues (`gh` CLI). See `docs/agents/issue-tracker.md`.

### Triage labels

Default vocabulary: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: one `GLOSSARY.md` + `docs/adr/` at the repo root. See `docs/agents/domain.md`.

