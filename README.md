# AI Engineering Portfolio

**Dr. Ron C. Hoffler** · AI Engineer · Cloud Architect · Technical Lead · [github.com/rhoffl](https://github.com/rhoffl)

Six projects covering retrieval, data quality, tool-using agents, machine learning, UAV cybersecurity, and model inference. Each has its own repository, runs locally with Docker Compose, and includes automated tests.

This repository is the starting point. It holds the portfolio site, case studies, slide deck, shared test data, and deployment templates.

## Projects

| # | Project | What it does | Key controls |
|---|---|---|---|
| 01 | [Enterprise RAG Evaluation Platform](https://github.com/rhoffl/01_EnterpriseRAG_EvaluationPlatform) | Answers questions from authorized documents using lexical, vector, and hybrid retrieval | Role checks inside each query, citation validation, abstention on weak evidence |
| 02 | [AI-Assisted Data Quality and Lineage System](https://github.com/rhoffl/02_AI_AssistedDataQualityAndLineageSystem) | Profiles CSV datasets, detects drift and anomalies, and proposes corrections | Human approval, immutable dataset versions, append-only audit history |
| 03 | [Reliable Tool-Using Operations Agent](https://github.com/rhoffl/03_ReliableToolUsingOperationsAgent) | Investigates simulated incidents with typed tools and proposes a fix | Approval bound to the exact action, idempotent execution, logs treated as untrusted |
| 04 | [Production ML Decision Service](https://github.com/rhoffl/04_ProductionMLDecisionService) | Turns calibrated churn predictions into retention decisions | Leakage checks, capacity and cost limits, approved promotion, drift monitoring |
| 05 | [Multimodal UAV Cybersecurity Copilot](https://github.com/rhoffl/05_MultimodalUAVCybersecurityCopilot) | Correlates telemetry, network events, mission logs, and visual observations | Cited evidence, ATT&CK mapping, approval before simulated containment |
| 06 | [Inference Performance Lab](https://github.com/rhoffl/06_InferencePerformanceLab) | Benchmarks LLM serving for quality, latency, throughput, memory, and cost | Fixed workloads, recorded run metadata, quality scoring |

## Where to start

| If you have | Look at |
|---|---|
| 5 minutes | The table above and the [slide deck](AI%20Engineering%20Portfolio%20%E2%80%94%20Six%20Production-Oriented%20Projects.pptx) |
| 15 minutes | The [case studies](AI_Portfolio_Six_Project_Complete_Package/AI_Portfolio_Six_Project_Case_Studies.docx): architecture, design decisions, limitations, and production path for each project |
| 30 minutes | One project run locally: try a normal case, then trigger a failure and see how the controls respond |

For a quick first run, try project 03 or 05. Neither needs an API key.

## Run a project

You need Git and Docker with Compose. For example, to run the operations agent:

```bash
git clone https://github.com/rhoffl/03_ReliableToolUsingOperationsAgent.git
cd 03_ReliableToolUsingOperationsAgent/reliable-operations-agent
docker compose up --build
```

Open <http://localhost:3003>, launch the `bad deployment` incident, and choose **Investigate incident**. Then launch `prompt injection` to see how the agent handles instructions hidden in logs.

Each project's application folder and local addresses:

| # | Application folder | Interface | API docs |
|---|---|---|---|
| 01 | `enterprise-rag-platform` | `localhost:3000` | `localhost:8000/docs` |
| 02 | `ai-data-quality-lineage` | `localhost:3002` | `localhost:8002/docs` |
| 03 | `reliable-operations-agent` | `localhost:3003` | `localhost:8003/docs` |
| 04 | `production-ml-decision-service` | `localhost:8004` | `localhost:8004/docs` |
| 05 | `multimodal-uav-cybersecurity-copilot/uav-cybersecurity-copilot` | `localhost:8005` | `localhost:8005/docs` |
| 06 | `inference-performance-lab` | `localhost:8501` | `localhost:8006/docs` |

Project 01 needs a `.env` file (`cp .env.example .env`) and an OpenAI API key for real embeddings and answers. See each project's README for full setup and test instructions.

## View the portfolio site

The site is a single HTML file with no build step. Clone this repository and open `index.html` in a browser:

```bash
git clone https://github.com/rhoffl/ai-portfolio.git
```

## Test data and release gates

The [test package](AI_Portfolio_Six_Project_Complete_Package/AI_Portfolio_Six_Project_Test_Data) supports all six projects with:

- [30 test scenarios](AI_Portfolio_Six_Project_Complete_Package/AI_Portfolio_Six_Project_Test_Data/test_catalog.csv), five per project
- [12 release gates](AI_Portfolio_Six_Project_Complete_Package/AI_Portfolio_Six_Project_Test_Data/regression_gates.csv), such as Recall@5 of at least 0.90 and zero unauthorized chunks
- Synthetic CSV, JSON, JSONL, and STIX files with expected results
- [SHA-256 checksums](AI_Portfolio_Six_Project_Complete_Package/AI_Portfolio_Six_Project_Test_Data/manifest_sha256.csv) for the data files

### How to read the numbers

- **All data in the test package is synthetic.** It contains no real people or production records.
- **Release gates are targets**, not measured results.
- **`mock_results.csv` is not a benchmark.** It exists to test the reporting workflow.
- **The UAV project uses simulated attacks.** It is a research prototype, is not safety-certified, and must not be used to command a real aircraft.

## Repository layout

```text
.
├── index.html                                  Portfolio site
├── AI Engineering Portfolio — Six ... .pptx    Slide deck
├── AI_Portfolio_Six_Project_Complete_Package/
│   ├── AI_Portfolio_Six_Project_Case_Studies.docx
│   ├── AI_Portfolio_Six_Project_Test_Catalog.xlsx
│   └── AI_Portfolio_Six_Project_Test_Data/     Test data, one folder per project
└── docs/
    ├── AWS_deployment .docx                    AWS deployment overview
    ├── CreateAIPortfolio.docx                  Portfolio plan
    ├── SixBestPortfolioProjects.docx           Original project specifications
    └── VPS_DeplyoymentStarter/                 VPS deployment templates
```

## Deployment status

The projects currently run locally. The [VPS starter](docs/VPS_DeplyoymentStarter/ai-portfolio-vps) contains draft Terraform, Docker Compose, and Caddy templates for hosting them. It has not been deployed, and its API routes stay disabled until each application is integrated and reviewed. The [operations guide](docs/VPS_DeplyoymentStarter/ai-portfolio-vps/docs/OPERATIONS.md) lists the remaining work.
