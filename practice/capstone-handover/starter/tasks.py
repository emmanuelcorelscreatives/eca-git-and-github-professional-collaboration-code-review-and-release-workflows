def find_tasks(tasks, query):
    needle = query.casefold()
    return [task for task in tasks if needle in task.casefold()]
