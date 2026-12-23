# v0.32 Progress refactoring

GameProgressService is a narrow orchestration boundary: local progression is authoritative for offline play, optional Play Games synchronization is best-effort and cannot block completion. GameScreen remains responsible for animation and navigation.

Follow-ups: test platform sync failure and app lifecycle; move animation state into a dedicated controller only after profiling. SharedPreferences progress writes are not transactional, so concurrent completion and achievements require further hardening.
