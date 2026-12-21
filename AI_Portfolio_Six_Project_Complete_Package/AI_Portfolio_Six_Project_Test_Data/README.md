# AI Portfolio Six Project Test Data

This package contains synthetic, privacy-safe test data and test oracles for six AI engineering portfolio projects. It supports demonstrations, unit and integration tests, regression evaluation, security testing, and interview walkthroughs. It does not contain production data or measured production claims.

## Contents

1. Enterprise RAG Evaluation Platform: 12 documents and 15 golden queries.
2. AI-Assisted Data Quality and Lineage System: 150 baseline records plus defect and drift datasets.
3. Reliable Tool-Using Operations Agent: 12 simulated incidents and expected workflows.
4. Production ML Decision Service: 1000 training records plus drift, leakage, economic-policy, and promotion cases.
5. Multimodal UAV Cybersecurity Copilot: 300 telemetry events across labeled benign and simulated-attack scenarios.
6. Inference Performance Lab: 60 benchmark prompts and 36 planned configurations.

## Recommended sequence

Run deterministic unit tests first. Load the supplied datasets into a disposable local environment. Execute project-specific integration tests. Compare results with the expected files. Apply the regression gates in `regression_gates.csv`. Security and authorization failures are blocking and must not be averaged into a general quality score.

## Integrity rules

- All identities, addresses, events, outcomes, and measurements are synthetic.
- `mock_results.csv` contains generated benchmark-shaped data. It is explicitly labeled `synthetic_mock_not_measured` and must not be presented as hardware or provider performance evidence.
- The UAV scenarios are simulated and are not safety certification evidence.
- The churn labels demonstrate the ML lifecycle. They do not establish commercial performance or treatment effect.
- The RAG corpus paraphrases training facts for local testing. Replace it with properly licensed, versioned authoritative documents before making regulatory claims.
