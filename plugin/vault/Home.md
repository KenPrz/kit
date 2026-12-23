# Home

A private work log. `/kit:start` reads the newest `daily/` note every morning.

## Open work
```dataview
TABLE started, tickets, prs FROM "work" WHERE status = "open" SORT started DESC
```

## Open decisions
```dataview
LIST FROM "decisions" WHERE status = "open"
```

## Releases in flight
```dataview
TABLE ticket, version FROM "releases" WHERE status = "open"
```

## Recent days
```dataview
LIST FROM "daily" SORT file.name DESC LIMIT 7
```

Folders: `daily/` one note per day · `work/` multi-day work · `releases/` one per release · `people/` teammates · `decisions/` open or settled · `inbox.md` unsorted.
