# HOTEL: LAST FLOOR — Master Recovery Folder

This folder is the recovery point for the hotel game.

## Files
- **[Full master game source backup](./HOTEL_LAST_FLOOR_MASTER_BACKUP.html)** — entire saved `web/index.html`, not a partial code snippet.
- **[Master recovery record / feature checklist](./MASTER_RECOVERY_MANIFEST.md)** — game identity, style, lobby, elevator, controls, camera, dodges, collision, game modes, cosmetics, loft/economy/social requirements, and honest implementation notes.

## Restore the saved code
1. Open the full master source backup and copy its entire contents.
2. In GitHub, open `web/index.html` on the `main` branch and select Edit.
3. Replace the entire file with the backup source and commit.
4. Refresh the [browser game](https://bluunbigaming.github.io/RobloxGameCenter/) after Pages deploys.

## Snapshot details
- Source file: `web/index.html`
- Saved source SHA: `3cd97ba615d782e7a2e39a64efa7cfb0eb8bb185`
- Backup file SHA: `3cd97ba615d782e7a2e39a64efa7cfb0eb8bb185`
- Backup file size: 142728 characters
- Full-source recovery snapshot; not an automatic rollback button.

**Important:** The HTML backup restores exactly the code present in the saved source. The manifest preserves requested features and future design details too, but clearly marks that planned features may not yet be implemented or runtime-tested.
