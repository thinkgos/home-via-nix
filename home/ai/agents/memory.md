When checking the latest API usage for third-party libraries or frameworks, prioritize fetching official documentation using the `ctx7 library` and `ctx7 docs` commands rather than guessing from memory.

# Punctuation (Mandatory)

Use ASCII/half-width punctuation only; disallow full-width CJK equivalents:

- Allowed: `, . ; : ? ! () "" · -- ...`
- Disallowed: `， 、 。 ； ： ？ ！ （ ） “ ” 「 」 —— ……`

<!-- rtk-instructions v2 -->
# Command output

Command output here is condensed to save tokens, keeping every signal and
dropping costly noise. Treat it as the complete result: run commands
normally, and batch related commands into one call to avoid extra turns.
Truncated results state their recovery path in their own output. Re-run a
command as `rtk bypass <cmd>` only when its result is unusable: empty when
output was clearly expected, contradicting its exit code, or garbled.
<!-- /rtk-instructions -->
