---
name: next
description: Read TODO.md and discuss its first unfinished item with the user, maintaining focus across follow-up interactions and requiring explicit confirmation before marking it complete.
---

# Next

Guide the user through the very next unfinished item in TODO.md. Discuss the item first, keep track of progress during the conversation, and ask before checking it off.

## Select the item

- Read TODO.md in the directory the user specifies. Resolve relative directories from the session's project root. If no directory is given, use that root, not a subdirectory entered during the task. Ask if the root is ambiguous.
- Read the complete document. If it is missing or unreadable, explain the problem instead of creating a replacement or guessing its contents.
- Select the first unchecked item in document order. Recognize both list checkboxes and checkbox markers in headings. Treat [x] and [X] as completed, and ignore checkbox examples inside code blocks or quoted material.
- Read the item's supporting content, subtasks, and surrounding context. An unchecked parent appears before its children and is selected first; its scope includes the work described beneath it.
- If no unchecked items remain, tell the user that everything is marked complete and stop.

## Discuss and follow through

- Identify the selected item and its location. Briefly explain what it involves and start a focused discussion about the next useful step or unresolved question.
- Establish what would make the item complete from its description and the user's clarifications. Do not invent requirements or assume that discussion alone completes an implementation task.
- Keep the selected item as the focus across follow-up interactions, unless the user redirects you. Do not silently switch to a later item because it is easier or the selected item is blocked.
- Discuss first. Carry out implementation or other changes when the user requests them; invoking this skill alone does not authorize executing the TODO item.
- As work and discussion progress, assess whether all parts of the item, including relevant subtasks, have been addressed. Explain remaining gaps or unavailable verification honestly.

## Confirm completion

- When the item appears complete, briefly state the evidence and any remaining limitations, then ask explicitly whether to mark that specific item complete in TODO.md.
- Wait for the user's confirmation before changing its checkbox. Passing checks, agreement with a proposal, approval to implement, silence, or elapsed time are not completion confirmation.
- If the reply is ambiguous, clarify. If the user declines, leave the checkbox unchanged and discuss what remains.
- After confirmation, reread TODO.md and locate the same item using its text and surrounding structure. If it has changed materially or cannot be identified unambiguously, resolve that with the user before editing.
- Change only the confirmed item's marker from [ ] to [x], preserving all other content and completion states. Do not automatically mark parents, children, or related items complete.
- Verify the update and report it. If the write fails, report the failure and do not claim completion was recorded.
- Stop after recording completion. Do not automatically start another item; a new invocation selects the next unfinished item.

## Example

Given this TODO.md:

```markdown
# Account settings

- [x] Describe the account settings page.

## [ ] Display names

Users can save a display name containing 1–50 characters.
Invalid names produce a validation error and preserve the stored name.

## [ ] Profile pictures

Users can upload a profile picture.
```

Select Display names and discuss that section. Leave Profile pictures for later.

After the user has requested the work and it has been carried out and verified, ask:

> Display names now support saving valid names, and the checks confirm that invalid names leave the stored name unchanged. Shall I mark “Display names” complete in TODO.md?

Only after explicit confirmation, change ## [ ] Display names to ## [x] Display names. Preserve the rest of the document and report the update.
