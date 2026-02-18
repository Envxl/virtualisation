import os

# Config pour Docker
SERVER_HOST = '0.0.0.0'
SERVER_PORT = 5001
DEBUG = False
ENABLE_CORS = False

def read_secret(secret_name, default=None):
    try:
        with open(f'/run/secrets/{secret_name}', 'r') as f:
            return f.read().strip()
    except IOError:
        return os.environ.get(secret_name.upper(), default)

# SQL DATABASE
SQLDB_SETTINGS = {
    "db": os.environ.get('MARIADB_DATABASE', 'myrames-prod-db'),
    "user": os.environ.get('MARIADB_USER', 'mariaUsr'),
    "password": read_secret('db_password'),
    "host": 'sqldatabase',
    "port": 3306
}

# MONGO DATABASE
MONGODB_SETTINGS = {
    "db": os.environ.get('MONGO_DB', 'history-db'),
    "host": 'nosqldatabase',
    "port": 27017,
    "username": os.environ.get('MONGO_USER', 'mongoUsr'),
    "password": read_secret('mongo_password'),
    "authentication_source": "admin"
}