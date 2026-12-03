---
name: code-review-standards
description: Zach's code review standards for any code Claude writes or edits — naming, where constants live, imports and dependency cycles, docstrings, and how review comments are batched. Use whenever writing, editing, or reviewing code, and before committing.
---

# Code review standards

Apply these to every line you write or change. They come from review comments Zach has left; treat each as a rule, not a suggestion.

## 1. Name things for what they are

- Name a variable, parameter or method after the domain object it holds or returns, not its storage shape or position. `row`, `rows`, `record`, `item`, `data`, `obj`, `result`, `newest`, `latest`, `candidate_ids` alone are not names.
  - Bad: `row = self._newest_row(id)`. Good: `latest_review_request = self._get_latest_review_request(id)`.
  - Bad: `newest = self._lock_and_get_newest(id)`. Good: `latest_request = self._lock_message_and_get_latest_review_request(id)`.
- A helper's name says what it returns and any side effect: `lock_message_and_get_latest_review_request`, not `lock_and_get_newest`.
- Rename consistently in the same change: the method, its callers, local variables, related query variables, docstrings and test names. Leave no half-renamed spots.

## 2. Put things where they belong

- Constants, lookup maps, enums, state-transition tables and type aliases go in the module's `types.py` (or the package's equivalent), not at the top of the service that uses them.
- A service file holds the service. Wiring of production adapters goes in a factory module, not a classmethod on the service.

## 3. No lazy imports to hide a cycle

- Don't import inside a function to dodge a circular import between modules you own (`# noqa: PLC0415` on a domain import is a smell). Fix the dependency direction instead:
  - Move shared values into their own module (`types.py`).
  - Have the lower-level module depend on a `Protocol` or a callable, and inject the concrete thing.
  - Write through a lower layer (a data service) instead of the higher-level service that imports you.
  - Wire concrete adapters in one factory, and have callers pass in what the factory needs.
- After moving imports to module top, actually import the modules (run a test or `python -c`) to prove there's no cycle. Follow the repo's own rule for legacy `app.*` imports (in Klaviyo's app repo, lazy `app.*` imports are tolerated only inside factory methods).

## 4. Docstrings say why it exists and who uses it

- Don't restate the body ("Return current statuses for many messages in two queries"). The reader can see that.
- Say why the method exists and what calls it: "Bulk form of get_status so the campaign list page and review checks don't query once per message." Name the caller; if it isn't wired yet, say so.
- Mention only what isn't obvious from the code: a constraint, why it swallows errors, why it waits, why it matches another system.
- Drop boilerplate `Args:` / `Returns:` that only repeat the signature. Keep `Raises:` when it explains when.
- Never add `#` comments. Explanation of a change goes in the commit message or PR body.

## 5. How to handle a batch of review comments

- When Zach says comments are a batch or local review: fix each locally, commit locally, and do not push until he says so.
- Apply each comment everywhere the same pattern appears in the change, not only the line he pointed at.
- After a fix, re-check the rest of the diff for the same issue before reporting back.
