from PyQt6.QtWidgets import QMainWindow, QMessageBox
from PyQt6.QtCore import Qt
from ui.authInterface import Ui_MainWindowAuth
from db_manager import db_connect
from utils.helpers import msg_error
import sys


class AuthWindow(QMainWindow, Ui_MainWindowAuth):
    def __init__(self):
        super().__init__()
        self.setupUi(self)
        self.setWindowTitle("Авторизация")

        self.Voiti.clicked.connect(self.login)
        self.VoitiGuest.clicked.connect(self.open_guest)

        self.groupBox.setTitle("")

    def login(self):
        login = self.lineEdit.text().strip()
        pwd = self.lineEdit_2.text().strip()

        if not login or not pwd:
            msg_error("Введите логин и пароль")
            return

        db = db_connect()
        if not db:
            return

        with db.cursor() as cur:
            cur.execute("""
                SELECT u.user_id, u.surname, u.name, u.patronymic, u.login, u.phone, r.role_name
                FROM users u
                JOIN roles r ON u.role_id = r.role_id
                WHERE u.login = %s AND u.password = %s
            """, (login, pwd))
            user = cur.fetchone()
        db.close()

        if not user:
            msg_error("Неверный логин или пароль")
            return

        full_name = f"{user['surname']} {user['name']}"
        if user.get('patronymic'):
            full_name += f" {user['patronymic']}"

        if user['role_name'] == 'admin':
            from users.admin import AdminWindow
            self.win = AdminWindow(user['user_id'], full_name)
        elif user['role_name'] == 'manager':
            from users.manager import ManagerWindow
            self.win = ManagerWindow(user['user_id'], full_name)
        elif user['role_name'] == 'client':
            from users.client import ClientWindow
            self.win = ClientWindow(user['user_id'], full_name)
        else:
            from users.guest import GuestWindow
            self.win = GuestWindow()

        self.win.show()
        self.close()

    def open_guest(self):
        from users.guest import GuestWindow
        self.win = GuestWindow()
        self.win.show()
        self.close()