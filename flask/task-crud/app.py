import json
import os

from flask import Flask, jsonify, request

app = Flask(__name__)

DATA_FILE = os.path.join(os.path.dirname(__file__), "tasks.json")
VALID_STATUSES = ["Pending", "In Progress", "Completed"]
REQUIRED_FIELDS = ["id", "title", "description", "status"]


# ---------- File helpers ----------

def load_tasks():
    """Read all tasks from the JSON file. Return an empty list if the file doesn't exist."""
    try:
        with open(DATA_FILE, "r", encoding="utf-8") as file:
            return json.load(file)
    except FileNotFoundError:
        return []


def save_tasks(tasks):
    """Overwrite the JSON file with the given list of tasks."""
    with open(DATA_FILE, "w", encoding="utf-8") as file:
        json.dump(tasks, file, indent=4, ensure_ascii=False)


def find_task(tasks, task_id):
    """Return the task with the given id, or None if it doesn't exist."""
    for task in tasks:
        if task["id"] == task_id:
            return task
    return None


# ---------- Validation ----------

def validate_task(data):
    """
    Return an error message (str) if the data is invalid, or None if it's valid.

    TODO:
    ...
    """
    if data is None:
        return "Request body must be JSON"

    for field in REQUIRED_FIELDS:
        if field not in data or str(data[field]).strip() == "":
            return f"Field '{field}' is required"

        if data["status"] not in VALID_STATUSES:
            return f"Invalid status. Use one of: {VALID_STATUSES}"

    return None


# ---------- Endpoints ----------

@app.route("/tasks", methods=["GET"])
def get_tasks():
    """Model endpoint: list tasks, optionally filtered by ?status=..."""
    tasks = load_tasks()
    status = request.args.get("status")

    if status:
        if status not in VALID_STATUSES:
            return jsonify({"error": f"Invalid status. Use one of: {VALID_STATUSES}"}), 400
        tasks = [task for task in tasks if task["status"] == status]

    return jsonify(tasks), 200


@app.route("/tasks", methods=["POST"])
def create_task():
    """
    TODO:
    1. Get the JSON body with request.get_json().
    ...
    5. Return the new task with 201 (Created).
    """
    data = request.get_json(silent=True)

    error = validate_task(data)
    if error:
        return jsonify({"error": error}), 400

    tasks = load_tasks()
    if find_task(tasks, data["id"]) is not None:
        return jsonify({"error": f"Task with id {data['id']} already exists"}), 409

    new_task = {
        "id": data["id"],
        "title": data["title"],
        "description": data["description"],
        "status": data["status"],
    }

    tasks.append(new_task)
    save_tasks(tasks)
    return jsonify(new_task), 201

@app.route("/tasks/<int:task_id>", methods=["PUT"])
def update_task(task_id):
    """
    TODO:
    1. Load tasks and find the one with task_id. If it doesn't exist -> 404.
    2. Get the JSON body and validate it.                   
        Question for you: should the client be allowed to change the id? 🤔
    3. Update title, description and status. Save.
    4. Return the updated task with 200.
    """
    tasks = load_tasks()
    task = find_task(tasks, task_id)
    if task is None:
        return jsonify({"error": f"Task with id {task_id} not found"}), 404

    data = request.get_json(silent=True)
    if data is None:
        return jsonify({"error": "Request body must be JSON"}), 400

    data["id"] = task_id  # the id always comes from the URL

    error = validate_task(data)
    if error:
        return jsonify({"error": error}), 400

    task["title"] = data["title"]
    task["description"] = data["description"]
    task["status"] = data["status"]
    save_tasks(tasks)
    return jsonify(task), 200


@app.route("/tasks/<int:task_id>", methods=["DELETE"])
def delete_task(task_id):
    """
    TODO:
    1. Load tasks and find the one with task_id. If it doesn't exist -> 404.
    2. Remove it from the list. Save.
    3. Return a confirmation message with 200.
    """
    tasks = load_tasks()
    task = find_task(tasks, task_id)
    if task is None:
        return jsonify({"error": f"Task with id {task_id} not found"}), 404

    tasks.remove(task)
    save_tasks(tasks)
    return jsonify({"message": f"Task with id {task_id} deleted"}), 200


if __name__ == "__main__":
    app.run(debug=True)