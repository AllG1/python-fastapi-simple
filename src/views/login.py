""" API endpoints for login page """

from fastapi import APIRouter, Request, Form
from utils import create_response

router = APIRouter(prefix="/lo", tags=["Login Endpoints"])


@router.post("/login")
async def login(request: Request, username: str = Form(...), password: str = Form(...)):
    """
    Handle login form submission.
    """
    # I'll set Database connection and check the username and password from the database. 
    # For now, I'll just check if the username is "admin" and the password is "password".
    if username == "admin" and password == "password":
        # make a session or token for the user here
        session_token = "dummy_session_token"  # I'll replace with actual session/token creation logic
        return create_response(message="Login successful!", data={"session_token": session_token}, status_code=200)
    else:
        return create_response(message="Invalid credentials.", status_code=401)


@router.get("/logout")
async def logout(request: Request):
    """
    Handle user logout.
    """
    # I would typically clear the user's session or token.
    return create_response(message="Logout successful!", status_code=200)