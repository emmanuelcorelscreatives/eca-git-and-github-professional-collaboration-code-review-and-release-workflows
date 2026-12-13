# Lesson 44: browser-field acceptance companion

Open [index.html](index.html) directly from the local folder in a browser. No
server, packages, account or network. If opening inside a course web viewer,
first save the two files together; the JavaScript is an adjacent local file.
This is the small **browser extension** of the capstone plan, not the Python
runtime or a hosted app. It uses a read-only synthetic source list. It has no
persistence feature. JavaScript lowercase matching covers the supplied English
fixture; do not claim equivalence to Python's Unicode `casefold()`.

| Action | Expected visible titles | Expected feedback |
| --- | --- | --- |
| Open the page | Buy milk, Book train, Read book | Empty |
| Type `book`, then `  BOOK  ` | Book train, Read book | Empty |
| Enter spaces only | Buy milk, Book train, Read book | Empty |
| Type `xyz` | None | No matching tasks |
| Select **Use empty practice fixture** with `xyz` still present | None | No tasks yet |
| Deselect the fixture toggle | None | No matching tasks |
| Click **Clear search** | Buy milk, Book train, Read book | Empty; field empty and focused |

Run in this order; the last check confirms the original titles and order persist
through the view interactions (not a storage-layer test). For a challenge, first
record why showing “No matching tasks” on an empty list is misleading. In a
separate copy, swap the feedback checks to show the wrong message, reproduce the
failure, restore empty-list precedence and rerun the table. Record actual
browser/version and observed outputs. The capstone Git history in the earlier
lab remains the Python path; document this companion as a separate evidence
item, not a change inside one of its existing release tags.
