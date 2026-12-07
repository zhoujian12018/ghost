import logging


def create_logger():
    logger = logging.getLogger("app_exec")
    formatter = logging.Formatter("[%(asctime)s] - %(levelname)s: %(message)s", datefmt="%Y-%m-%d %H:%M:%S")

    console_handler = logging.StreamHandler()
    console_handler.setFormatter(formatter)

    # file_handler = logging.FileHandler("app.log", encoding="utf8")
    # file_handler.setFormatter(formatter)

    logger.setLevel(logging.INFO)
    # logger.addHandler(console_handler)
    # logger.addHandler(file_handler)
    return logger


def stor_logger():
    logger_set = logging.getLogger("app")
    formatter = logging.Formatter("[%(asctime)s] - %(levelname)s: %(message)s", datefmt="%Y-%m-%d %H:%M:%S")

    console_handler = logging.StreamHandler()
    console_handler.setFormatter(formatter)

    file_handler = logging.FileHandler("app.log", encoding="utf8")
    file_handler.setFormatter(formatter)

    logger_set.setLevel(logging.INFO)
    # logger_set.addHandler(console_handler)
    logger_set.addHandler(file_handler)
    return logger_set


logger = stor_logger()
