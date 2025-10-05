""" Utility functions for creating standardized API responses. """

from fastapi.responses import JSONResponse

def create_response(message: str, status_code: int = 200, data: dict = dict()) -> JSONResponse:
    content = dict(message=message, data=data)
    if not data:
        data = dict()
    content["data"] = data
    return JSONResponse(status_code=status_code, content=content)

