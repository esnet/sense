---
title: Deploy SENSE-O on Kubernetes
description: "Find and configure the Helm chart for the SENSE Orchestrator."
permalink: /docs/sense-o/installation/kubernetes/
sidebar:
  nav: sense-o
---

The `sense-orchestrator` Helm chart deploys the SENSE Orchestrator and its MySQL database. Use an existing Kubernetes
namespace and a running Keycloak deployment with the [SENSE realm configured]({{ '/docs/sense-o/configuration/keycloak/' | relative_url }}).
The commands below use the namespace `sense`.

## Select a chart version

```sh
helm repo add sense-helm https://stackv.github.io/sense-helm/
helm repo update
helm search repo sense-helm/sense-orchestrator --versions
```

Set `chart_version` to the chart version you selected. The chart version and the SENSE-O application version are
listed separately. Review the [SENSE-O release notes]({{ '/releases/sense-o/' | relative_url }}) for the application
version before changing an existing deployment.

## Prepare the configuration

Use the chart's README and defaults for your selected version to prepare `override.values.yaml`.

```sh
helm show readme sense-helm/sense-orchestrator --version "$chart_version"
helm show values sense-helm/sense-orchestrator --version "$chart_version"
```

- Set the Orchestrator's hostname using `global.domain` or `ingress.hostname`.
- Create the password Secret named by `global.credSecret`. The chart documents the entries for MySQL, TLS, and SMTP.
- Create the Keycloak connection Secret named by `auth.clientSecret`, with `host`, `client`, and `client-secret`.
- If the deployment uses client certificates, configure `tls.keystoreSecret` with a JKS keystore at `client.keystore`.

## Install

```sh
helm -n sense install sense-orchestrator sense-helm/sense-orchestrator \
  --version "$chart_version" -f override.values.yaml
```

When the application is ready, open `/StackV-web/portal/` on the configured ingress hostname and verify that you can
sign in through Keycloak.
