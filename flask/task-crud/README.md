# Task CRUD API (Flask)

REST API to create, read, update and delete tasks, stored in a JSON file.

## Setup

## Endpoints
| Method | Endpoint | Description |
|---|---|---|
| GET | /tasks?status=Pending | List tasks (optional status filter) |
| POST | /tasks | Create a task |
| PUT | /tasks/<id> | Update a task (id cannot be changed) |
| DELETE | /tasks/<id> | Delete a task |

## Validations
- Unique id (409 if duplicated)
- title, description and status are required (400)
- status must be: Pending, In Progress or Completed (400)
- Non-existent task on PUT/DELETE returns 404
