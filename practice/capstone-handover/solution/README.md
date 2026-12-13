# Offline task-search handover

A one-shot local task-title search model for the course capstone. Python 3.10+
and Git 2.28+; standard library only, no install command, credentials or service.

```bash
python3 -m unittest discover -s tests -v
python3 demo.py '  BOOK  '
python3 demo.py xyz
python3 demo.py ''
```

Expected: nine tests pass; first demo shows Book train then Read book, second
shows `No matching tasks`, clearing restores all three in their original order.
The process exits after printing JSON. There is no local web address, server,
persistent database or browser input field. This does not complete lesson 44's
UI-field acceptance condition. Use the course's handover guide for release,
review and correction records; local testing is not a hosted check or approval.
