---
title: Manage SENSE Portal Users and Roles
description: "Review registration requests, approve access, and manage direct role assignments in the SENSE Portal."
permalink: /docs/sense-o/operations/user-administration/
sidebar:
  nav: sense-o
---

Registration is an access request from a user who has already authenticated with Keycloak. The portal requires
`SYSTEM_ADMIN` for **Admin Panels**. Approvals and role changes also require the corresponding backend permission and
a Keycloak service account configured for management. [Configure the SENSE Keycloak realm]({{ '/docs/sense-o/configuration/keycloak/' | relative_url }})

## Review a registration

1. Open **Admin Panels → Roles → Users**. Use **Search Users** to find the requester.
2. Select the user and choose **View Registration** to review the submitted details.
3. Select **Approve**. Approval adds `SYSTEM_AUTHORIZED_USER` and requires `KEYCLOAK_USER_MANAGER`.

## Manage direct role assignments

Select a user in **Admin Panels → Roles → Users**. The role chips show their assignments. Add or remove direct roles
there. To change an inherited role, update its assignment at the source. Role changes require `KEYCLOAK_ROLE_MANAGER`.
