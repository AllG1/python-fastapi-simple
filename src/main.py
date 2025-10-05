import logging.config

import uvicorn
from fastapi import FastAPI
from utils import create_response
from config import logging_config, set_default_env

# =========================================================================
# Init Logger
# =========================================================================

logging.config.dictConfig(logging_config)

# =========================================================================
# Set Configuration
# =========================================================================
set_default_env()


# =========================================================================
# Init FastAPI Application
# =========================================================================
app = FastAPI(
    title="Simple FastAPI Application",
    description="A simple FastAPI application with basic CRUD operations.",
    version="1.0.0",
)

# =========================================================================
# Handle General Exceptions
# =========================================================================
@app.exception_handler(Exception)
def validation_exception_handler(request, err):
    base_error_message = f"Failed to execute: {request.method}: {request.url}"
    return create_response(message=f"{base_error_message}. Detail: {err}", status_code=400)


# ========================================================================
# Default Route
# ========================================================================
@app.get("/")
def read_root():
    return create_response(message="Welcome to the Simple FastAPI Application!", status_code=200)


# ========================================================================
# Register Routers
# ========================================================================


if __name__ == "__main__":
    uvicorn.run("main:app", host="0.0.0.0", port=8000, reload=True)