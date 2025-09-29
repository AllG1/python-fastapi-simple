import logging.config

import uvicorn
from fastapi import FastAPI
from config import logging_config

# =========================================================================
# Init Logger
# =========================================================================

logging.config.dictConfig(logging_config)

# =========================================================================
# Set Configuration
# =========================================================================


# =========================================================================
# Init FastAPI Application
# =========================================================================
app = FastAPI(
    title="Simple FastAPI Application",
    description="A simple FastAPI application with basic CRUD operations.",
    version="1.0.0",
)

if __name__ == "__main__":
    uvicorn.run("main:app", host="0.0.0.0", port=8000, reload=True)