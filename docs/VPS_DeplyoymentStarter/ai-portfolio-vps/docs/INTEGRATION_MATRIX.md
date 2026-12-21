# Repository-specific integration matrix — NOT YET VERIFIED

The existing six GitHub repositories have not been cloned or inspected for this deliverable. Never assume the example service names, endpoints, image paths, or environment variables are correct.

| Project | Required inspection | Required production gate |
|---|---|---|
| 01 Enterprise RAG | API/frontend build paths, pgvector migration, ingestion workers, model keys | Retrieval eval, tenant isolation, ingestion and citation tests |
| 02 Data Quality | Validation worker, schema and lineage tables, notifications, actual test_governed_process.py | Baseline/quality/drift datasets, approval and audit tests |
| 03 Operations Agent | State-machine, tool registry, approval API, idempotency store | No state-changing action without approval; injection tests |
| 04 ML Decision Service | MLflow registry, model artifact trust policy, batch scheduler | Model load, calibration, drift and rollback tests |
| 05 UAV Copilot | SITL/network sensors, event formats, STIX store, video processing | Synthetic attack evaluation; isolate simulator from live systems |
| 06 Inference Lab | GPU requirement, benchmark runners, model weights, artifact format | Resource quotas and reproducibility; scheduled/on-demand jobs |

For each repository establish: Dockerfile, compose service name, internal port, healthcheck, required secrets, database role/schema, migrations, image registry path, background worker, storage volume, CPU/memory limit, auth middleware, regression suite, smoke test, and rollback procedure.

Do not expose admin dashboards or raw application ports publicly. Caddy's API endpoint intentionally returns HTTP 503 until a reviewed authenticated routing configuration is installed.
