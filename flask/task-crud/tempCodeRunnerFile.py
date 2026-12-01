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

    # Block 3: status check goes here

    # Block 4: final return goes here


# ---------- Endpoints ----------
