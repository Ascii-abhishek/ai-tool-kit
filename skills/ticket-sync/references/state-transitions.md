# Tracker state transitions

| From | To | Required evidence |
| --- | --- | --- |
| AI-Ready | In-Progress | Authorized claim for the configured project and a unique run |
| In-Progress | Needs-Human | Numbered scope or acceptance questions |
| In-Progress | Blocked | Operational stop, redacted cause and owner |
| In-Progress | In-Review | Candidate SHA, green gate, independent review, QA and published PR |
| Needs-Human or Blocked | AI-Ready | Recorded human decision or cleared blocker |
| In-Review | In-Progress | Review reopened or candidate replaced |
| In-Review | Done | Verified merge for the approved candidate and target branch |

## Project mapping

- Jira: map logical states to available workflow transition IDs for the configured project and issue type. Inspect the current issue's allowed transitions.
- Linear: map logical states to the target team's workflow state IDs. Read the current state before updating.
- GitHub Issues: use the project’s chosen Projects status field or mutually exclusive workflow labels. Treat issue closure as a separate configured action.
- Store mapping and host details in project configuration. Use `<TODO: project and workflow state IDs or labels>` until supplied.
- Key each publisher write by run, step and candidate. Serialize writes when the tracker lacks atomic transition support. Re-read postconditions and preserve a conflicting human change.
