# Great Houses' Compact — faction name and Thieu Uy title

Installed locally 03/12/2026. The approved faction name is **The Great Houses' Compact** / **Minh Ước Đại Tộc**. The approved leader name is **Thieu Uy, Keeper of the Ancient Compact** / **Thiệu Uy, Người Giữ Cổ Ước**.

Twenty-eight localization values across thirteen files cover the faction name, frontend leader text, diplomacy, lore, unit and agent labels, character name, mission issuers and refuge text. Short story references may still say Thieu Uy or the Compact. The title deliberately retains Ancient Compact, referring to the old oath.

The startup script names the existing leader on new campaigns. The identity script migrates the original family member's custom name once on existing saves, with a new title-version flag. It preserves the old flag and follows the original character if he joins Moon. It excludes duplicates and Sariwa. The installed CharacterSelected crash guard and diagnostic wrapper remain intact; no stale selection listener is restored.

No faction/subtype/name-record IDs, models, stats, quest state or building data changed. QA and launcher are unchanged. This is a local update; Workshop was not uploaded.

Validation passed all changed Loc roundtrips, an audit of every installed localization layer for the old proper faction name, Lua syntax and a fixture covering migration from the old rename flag, reload idempotency, refuge ownership and duplicate exclusion. Actual UI rendering and save migration still need a game check.

Installed SHA256: `f026b1c13a8bd4bf67d5ccbd3241ba67983f4d48185cbdfacd283c007a01640c`. Fifteen changed payloads, 4,493 unchanged. Reports and backup: `build/v74-live-qa/compact-identity/`.
