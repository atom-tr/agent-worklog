# [RB-<CATEGORY>-<ID>] <Runbook Title>

## 1. Metadata
- **Severity**: P1 (Critical) | P2 (High) | P3 (Medium) | P4 (Low)
- **Component**: <Platform / App Name>
- **Target Environments**: <env list, e.g. dev | staging | prod>
- **Target Repo**: `<gitops / IaC repo>`
- **Dashboards**: Grafana UID / LGTM link

## 2. Symptoms & Alerts
- Alert name from Prometheus / Alertmanager / CloudWatch.
- Observable symptoms (HTTP 502/504, Pod CrashLoopBackOff, Secret sync failed).

## 3. Pre-flight Triage

```bash
# Check Pod status
kubectl get pods -n <namespace> -l app=<app-name>

# Check recent events
kubectl get events -n <namespace> --sort-by='.lastTimestamp'
```

## 4. Triage Workflow

```mermaid
flowchart TD
    A[Start: Alert Triggered] --> B{Resource Exists?}
    B -- No --> C[Check ArgoCD Sync & Git commit]
    B -- Yes --> D{Pod Status?}
    D -- CrashLoopBackOff --> E[Inspect logs: kubectl logs]
    D -- Pending --> F[Check Node resources & PVC]
    D -- Running --> G[Check Service, Ingress, Dependencies]
```

## 5. Resolution Steps

### Root Cause A: <Issue Description A>
- **Investigation**:
  ```bash
  kubectl describe <resource> <name> -n <namespace>
  ```
- **Remediation**:
  <Remediation actions>

### Root Cause B: <Issue Description B>
- **Investigation**:
  <Query Loki logs or Grafana Tempo traces>
- **Remediation**:
  <Remediation actions>

## 6. Verification
- Verify deployment rollout completed:
  ```bash
  kubectl rollout status deployment/<deployment-name> -n <namespace>
  ```
- Smoke test endpoint via curl / ingress.

## 7. Rollback Plan
- Fallback/rollback strategy if remediation exceeds SLA or fails to resolve the issue.
