---
name: todo
description: Turn supplied documents or instructions into a faithful TODO.md with checkboxes for major work items, in a requested directory or the session project root.
---

# Todo

Write a TODO.md from the material the user provides or asks you to read. Preserve the material as closely as possible while making the major points trackable.

## Destination

- Write TODO.md in the directory the user specifies. Resolve relative directories from the session's project root.
- If no directory is specified, use the session's project root, not a subdirectory entered during the task. Ask only if the session does not identify a project root unambiguously.
- Read an existing TODO.md before changing it. If the user has not specified how to handle it, ask whether to replace it or combine the contents. When combining, preserve existing work and completion states.

## Preserve the material

- Read the complete supplied material before organizing it. If content is inaccessible or incomplete, explain what is missing rather than silently omitting it.
- Preserve wording, order, headings, hierarchy, explanations, examples, code blocks, links, and technical details wherever possible. Make only the changes needed to organize the work with checkboxes.
- For informal instructions without a source document, write clear tasks that retain the user's meaning. Do not invent requirements, implementation steps, priorities, or deadlines.
- Preserve unresolved questions and conflicting statements as supplied; ask if they prevent a faithful transformation instead of resolving them yourself.

## Organize the work

- Put an unchecked checkbox around each major point to tackle. Keep its supporting explanations and examples with it instead of reducing it to a short task title.
- Use list checkboxes such as - [ ] for compact tasks. Nest smaller tasks only when the supplied material supports that structure.
- For large documents, checkbox markers in headings may be more appropriate, such as ## [ ] Display names. Use them when a section represents a major unit of work, preserving its content and heading hierarchy.
- Mix heading markers and list checkboxes when that best preserves the document. Do not add checkboxes to background material that does not represent work.
- Preserve existing checkboxes and completion states. Do not mark work complete unless the supplied information establishes that it is complete.
- Heading checkbox markers may render as plain text rather than interactive checkboxes; they still serve as editable completion markers.

## Finish

Check the resulting document against the supplied material for omissions, changed meaning, lost details, and altered completion states. Save TODO.md and report its path. Creating the document does not authorize starting its tasks.

## Example

For a large document, preserve the sections and their supporting text while adding completion markers.

Source:

```markdown
# Account settings

## Display names

Users can save a display name containing 1–50 characters.

Invalid names produce a validation error and preserve the stored name.

### Reading display names

Reading a display name returns the stored value.
```

TODO.md:

```markdown
# Account settings

## [ ] Display names

Users can save a display name containing 1–50 characters.

Invalid names produce a validation error and preserve the stored name.

### [ ] Reading display names

Reading a display name returns the stored value.
```
