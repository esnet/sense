---
title: Configure the SENSE Keycloak realm
description: "Set up the portal redirect and Orchestrator service account in the SENSE Keycloak realm."
permalink: /docs/sense-o/configuration/keycloak/
sidebar:
  nav: sense-o
---

Start with a running Keycloak deployment, the imported `StackV` realm, and realm-administrator access. Use the public
HTTPS origin of your SENSE Portal when configuring redirects.

## Configure the portal client

1. In the Keycloak Admin Console, select the `StackV` realm and open **Clients → Portal**.
2. Under **Valid redirect URIs**, add the portal origin followed by `/*`, for example `https://sense.example.org/*`.
   Include the HTTPS port if it is part of the public origin. Keep the hostname explicit.
3. Save the client settings.

## Configure the Orchestrator service account

In the `StackV` realm, open **Clients → StackV**. Under **Service account roles**, assign the `realm-management`
roles appropriate for your deployment.

| Access | Roles |
| --- | --- |
| Read-only administration | `view-users` and `view-realm` |
| Manage users and roles from the portal | `manage-users` and `manage-realm` |

Under **Client scopes**, add `kc-admin-api` as a default scope. Supply the service account's client ID and secret to
the Orchestrator. For Helm deployments, see [Prepare the configuration]({{ '/docs/sense-o/installation/kubernetes/#prepare-the-configuration' | relative_url }}).

Assign `_CLASS_SYSTEM_ADMIN` to your initial SENSE administrator in the `StackV` realm, then verify that the
administrator can sign in to the portal and access **Admin Panels**.
