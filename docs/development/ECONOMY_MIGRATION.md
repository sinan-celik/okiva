# v0.30 Local economy migration

`EconomyStore` uses one JSON record (`okiva_economy_v1`, schema=1) for base help balances, claimed achievement IDs, and spent achievement bonuses. First access imports old SharedPreferences keys without deleting them. The v0.8 welcome grant is applied during import only if it was not previously applied and an old balance exists. Unsupported/corrupt JSON fails closed; never reset inventory silently.

**Limitations:** a single SharedPreferences write is not a transactional database and is not server-authoritative. Concurrent app processes, OS-level crashes during write, cross-device synchronization, purchases and anti-cheat require a durable transactional store and/or backend. No live purchases should depend on this local ledger. Test on upgrade paths v0.26-v0.29 and clean install before release.
