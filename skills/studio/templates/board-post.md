# Board post template

Save each post as a new file, `$STUDIO/board/<YYYYMMDD-HHMMSS>-<agent>-<slug>.md`, using the time from `date +%Y%m%d-%H%M%S`. Never edit or delete a post once it's written. To correct one, write a new post that links to it.

```markdown
---
from: <name> (<team>)
to: <name, team:<team>, or all>
kind: <fyi | heads-up | question | answer | request | done>
refs: <issue or PR links, branches, file paths>
---

<What changed or what you found, in a few lines. Enough for the reader to act within their own task without asking you.>
```

- **fyi:** context someone may want, such as a research finding or a convention you adopted.
- **heads-up:** you changed something another team relies on, such as the API contract, a shared type or an environment variable.
- **question:** you need the owning team to explain something in its area, because you can't see its code. Address it to the team, and say what you're trying to do.
- **answer:** a reply to a question. Put the question's filename in `refs`. Explain at the level the asker needs: behaviour and interfaces, not a paste of your code.
- **request:** you need another team to change something. Only the director turns a request into work, so the recipient doesn't act on it unless the director assigns it.
- **done:** you finished something others were waiting for.
