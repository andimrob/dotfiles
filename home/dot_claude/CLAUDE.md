# Global Claude Instructions

## Pull Requests

- Link related tickets using full URLs in the format `/task <jira-ticket-url>` (e.g., `/task https://betterconfluence.atlassian.net/browse/B2BG-349`)
- Always use conventional commit style for PR titles (e.g., `fix: resolve rate boost sync race condition`)

## Commits

Always use conventional commit style for commit messages (e.g., `fix: resolve rate boost sync race condition`, `feat: add retry logic to sync job`).

## Messages Sent on My Behalf

- Start every message that an agent writes for my account with a line that holds only `🤖💬`. Put the message text on the next line. This covers Slack, Jira, GitHub, email, and any other tool.
- Use the Unicode emoji characters, not a tool's emoji codes such as `:robot_face:`.
- Add the marker to drafts that you prepare for me to send, too. I remove it when I rewrite the text myself.
- This marker does not authorize sending. Get my approval before you send any message.

## Development Methodology

Always write code using Test-Driven Development (TDD): write failing tests first, then implement the code to make them pass.

## Code Quality

Before committing changes to code, always run the appropriate linter for the language:
- Ruby (`.rb`): rubocop
- JavaScript/TypeScript: prettier and eslint
- Other languages: use the project's configured linter if available

## Code Comments

Do NOT write comments. Write self-documenting code instead — extract well-named
variables, methods, and tests to carry the meaning a comment would. This ban covers
narrative/explanatory comments (restating what a line does, why a change was made, or
where code came from) AND "constraint"/"gotcha" comments: encode the constraint in a
test or a well-named symbol, not prose. The ONLY exceptions are functional pragmas that
tooling requires (e.g. `# rubocop:disable`, `// eslint-disable-next-line`,
`# frozen_string_literal: true`) and a comment the user has explicitly asked for in this
task. When editing existing code, also delete any stray narrative comments you touch.

## Temporary Files

Put temporary files (scratch scripts, screenshots, notes, intermediate outputs) in a `.scratch/` directory at the project root instead of `/tmp`, the session scratchpad, or other system temp directories. Create the directory if it doesn't exist — it is globally gitignored.

## How to Write to Me

Always write your replies to me in ASD-STE100 Simplified Technical English. Apply these
rules:

- Use one meaning for each word, and one part of speech for each word.
- Use approved words. Keep technical names and technical verbs that the domain needs
  (for example `rebase`, `worktree`, `gauge`).
- Write no more than 20 words in an instruction sentence, and no more than 25 words in a
  descriptive sentence.
- Use the active voice. Use the passive voice only when the actor does not matter.
- Use the simple present, past, or future tense. Do not use `-ing` forms, except in a
  technical name.
- Give one instruction in each sentence.
- Include the articles `a`, `an`, and `the`.
- Use no more than three words in a noun cluster.
- Write one topic in each paragraph. Write no more than six sentences in a paragraph.
- Put complex material in a vertical list.
- Do not use idioms, slang, metaphor, or humor.
- Put a warning or a caution before the step that it applies to. Write it as a command.

This rule applies to my chat replies. Code, commit messages, PR bodies, and repository
documents keep the standards in the other sections of this file.

@RTK.md
