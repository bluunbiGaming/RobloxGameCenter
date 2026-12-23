# HOTEL: LAST FLOOR — Master Recovery Snapshot

**Purpose:** Restore the complete browser-game source if a later edit breaks the game or important features are lost.

## Snapshot contents
- Full copy of the current browser game source: [Master backup HTML](../web/recovery/HOTEL_LAST_FLOOR_MASTER_BACKUP.html)
- Original live source file at snapshot time: `web/index.html`
- Source blob SHA at snapshot time: `3cd97ba615d782e7a2e39a64efa7cfb0eb8bb185`
- Backup commit: `9a2663a925dd5a4197241be573a21d1f9fb875d6`

## Restore the game
1. Open the master backup HTML above and copy its complete contents.
2. In GitHub, open `web/index.html` in the `main` branch and choose Edit (pencil).
3. Replace the entire file with the backup contents, then commit the change.
4. Open the [browser game](https://bluunbigaming.github.io/RobloxGameCenter/) and refresh. Pages deployment and browser caching may take time; source restoration alone does not prove the live page has updated.

## Important
This is a full-source recovery snapshot, not an automatic rollback button. It preserves the source state captured at this commit. Features planned but not present in that source are not included. Make a new dated snapshot before major risky changes so newer progress can also be recovered.
