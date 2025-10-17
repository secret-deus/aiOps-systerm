# Deployment

Deployment configurations for the ops platform.

## Environments

- **dev**: Development environment
- **staging**: Staging environment
- **production**: Production environment

Configuration for each environment is stored in the `environments/` directory.

## Structure

```
environments/
  |- dev/
  |- staging/
  |- production/
```

Add infrastructure-as-code (Terraform, Kubernetes manifests, etc.) for each environment.
