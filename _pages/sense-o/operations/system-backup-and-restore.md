---
title: Export and Restore SENSE-O Configuration
description: "Use the SENSE Portal to move selected settings, drivers, and service profiles between deployments."
permalink: /docs/sense-o/operations/system-backup-and-restore/
sidebar:
  nav: sense-o
---

System archives are available starting in [SENSE-O 26.08]({{ '/releases/sense-o/26.08/' | relative_url }}). They contain
selected system settings, driver configurations, and service profiles. Use your deployment's database and recovery
procedures for service instances, tasks, runtime state, and history. Archive files can contain credentials, so store
them securely.

Use a portal account with `SYSTEM_ADMIN` to export or restore a full system archive.

## Export and restore an archive

1. In the SENSE Portal, open **Admin Settings** and find **Backup & Restore**.
2. Select **Download Backup**. Review any export warnings, then save the JSON file.
3. On the destination, select **Restore Backup**, supply the archive, and select **Review**.
4. Review the settings, drivers, and profiles. If you change an import choice, select **Re-Check Plan**.
5. Type `RESTORE`, then select **Restore System**.
6. Verify the restored configuration. Inspect new drivers before plugging them in. They remain unplugged after restore.

## Choose an import mode

| Domain | Behavior |
| --- | --- |
| Settings | `MERGE` keeps existing keys omitted from the archive. `REPLACE` removes archivable keys omitted from it. |
| Drivers | Configurations are matched by topology URI. Existing properties omitted from the archive are retained. |
| Profiles | `COPY` creates profiles under new IDs. `RESTORE` preserves IDs and overwrites matching profiles. |

Open **Export Settings** or **Import Settings** in the same panel to work with only the settings domain.
