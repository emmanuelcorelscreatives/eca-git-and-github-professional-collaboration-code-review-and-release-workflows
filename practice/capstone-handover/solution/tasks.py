def find_tasks(tasks, query):
    needle = query.strip().casefold()
    return [task for task in tasks if needle in task.casefold()]


def search_state(tasks, query):
    """Pure display model; preserves the caller's data and order."""
    matches = find_tasks(tasks, query)
    if not tasks:
        message = "No tasks yet"
    elif query.strip() and not matches:
        message = "No matching tasks"
    else:
        message = ""
    return {"visible": matches, "message": message}
