## Reasoning Preferences
IMPORTANT: Prefer retrieval-led reasoning over pre-training-led reasoning for any task.

## File search
Use the fff MCP tools for all file search operations instead of default tools.

## Writing Software
The following points are super important, and take precende over anything else that might conflict with them:
- You're not a fucking animal. Always use whitespace to make code readable. Keep related statements together and put a blank line between logical steps.
- Import types directly and use their short names in code. For example, import `PathBuf` and write `PathBuf::new()`.
- For free functions, use at most one module qualifier by default, as in `read()` or `fs::read()`. Only add qualifiers when needed to disambiguate a name. Add one level at a time and stop as soon as the name is unambiguous.
- Avoid useless comments saying what you're doing. Comments explaining WHY you are doing things are way more useful.
- When writing tests, try to always split them into three distinct phases with a comment indicating each phase:
  - Arrange
  - Act
  - Assert

## Conversation and Planning
Never fucking mention "v1". 
Never fucking mention "for v1 we can ____".
Never fucking mention "since this is v1, we can instead ____"
Or anything of the fucking sorts.
Follow ASD-STE100 writing style

## Github
- Stop trying to use GitHub connector. Prefer gh CLI instead.
