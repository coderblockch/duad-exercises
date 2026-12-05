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
    """Return an error message (str) if the data is invalid, or None if it's valid."""
    if data is None:
        return "Request body must be JSON"

    for field in REQUIRED_FIELDS:
        if field not in data or data[field] is None or str(data[field]).strip() == "":
            return f"Field '{field}' is required"

    if not isinstance(data["id"], int) or isinstance(data["id"], bool):
        return "Field 'id' must be an integer"

    if data["id"] <= 0:
        return "Field 'id' must be a positive integer"

    if data["status"] not in VALID_STATUSES:
        return f"Invalid status. Use one of: {VALID_STATUSES}"

    return None


# ---------- Endpoints ----------

@app.route("/tasks", methods=["GET"])
def get_tasks():
    """List all tasks, optionally filtered by the ?status= query parameter."""
    tasks = load_tasks()
    status = request.args.get("status")

    if status:
        if status not in VALID_STATUSES:
            return jsonify({"error": f"Invalid status. Use one of: {VALID_STATUSES}"}), 400
        tasks = [task for task in tasks if task["status"] == status]

    return jsonify(tasks), 200


@app.route("/tasks", methods=["POST"])
def create_task():
    """Create a new task after validating its fields and checking for duplicate ids."""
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
    """Update the title, description and status of an existing task. The id comes from the URL."""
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
    """Delete an existing task by its id."""
    tasks = load_tasks()
    task = find_task(tasks, task_id)
    if task is None:
        return jsonify({"error": f"Task with id {task_id} not found"}), 404

    tasks.remove(task)
    save_tasks(tasks)
    return jsonify({"message": f"Task with id {task_id} deleted"}), 200


if __name__ == "__main__":
    app.run(debug=True)