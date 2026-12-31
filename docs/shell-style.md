# Shell script style

## Comments and messages

- Explain the purpose of a block when the code alone leaves it unclear. Document requirements such as initialization order and effects on user files.
- Keep command names, options, and identifiers verbatim in comments and messages. Write error messages that identify the failed operation or missing prerequisite.

## Functions

- Group steps into a function when they have a clear shared purpose or implement an operation used in several places. Keep short, related commands together when extracting them would make the script harder to follow.
- Name functions after what they do. Pass required inputs as arguments and use `local` for internal variables.
- For scripts with several stages, use `main` to show their order and propagate errors from required steps.

## Editing

- Keep the declared interpreter and LF line endings. Use that interpreter for syntax checks.
- Preserve behavior during refactors, including execution order, exit status, and the scope of aliases and variables.
