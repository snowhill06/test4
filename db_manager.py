import pymysql

def db_connect():
    return pymysql.connect(
        host='localhost', user='root', password='root',
        database='lopushok_db', cursorclass=pymysql.cursors.DictCursor,
        autocommit=True, charset='utf8mb4'
    )