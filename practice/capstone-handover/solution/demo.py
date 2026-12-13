"""One-shot terminal demonstration, not a browser UI or persistent task store."""
import json
import sys
from tasks import search_state

if __name__ == '__main__':
    tasks = ["Buy milk", "Book train", "Read book"]
    print(json.dumps(search_state(tasks, sys.argv[1] if len(sys.argv) > 1 else "")))
