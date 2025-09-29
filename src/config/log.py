""" Logging configuration for the application. """
# https://docs.python.org/3/library/logging.config.html

logging_config = {
    "version": 1,
    "disable_existing_loggers": False,
    "formatters": {
        "default": {
            "format": "[%(asctime)s][%(levelname)s][%(filename)s:%(lineno)d][%(funcName)s] %(message)s",
        },
    },
    "handlers": {
        "console": {
            "class": "logging.StreamHandler",
            "formatter": "default",
            "level": "DEBUG",
        },
        "logfile": {
            "class": "logging.FileHandler",
            "formatter": "default",
            "level": "INFO",
            "filename": "./logs/app.log",
        },
    },
    "loggers": {
        "app": {
            "handlers": ["console", "logfile"],
            "level": "INFO",
            "propagate": True,
        },
    },
}