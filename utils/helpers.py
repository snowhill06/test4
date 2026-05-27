from PyQt6.QtWidgets import QMessageBox
from PyQt6.QtGui import QPixmap
from PyQt6.QtCore import Qt
import os


def msg_error(text):
    QMessageBox.warning(None, "Ошибка", text)


def msg_info(text):
    QMessageBox.information(None, "Успех", text)


def load_image(path, default='images/picture.png', size=(300, 200)):
    if path and os.path.exists(path):
        pix = QPixmap(path)
    else:
        pix = QPixmap(default)
    return pix.scaled(size[0], size[1], Qt.AspectRatioMode.KeepAspectRatio, Qt.TransformationMode.SmoothTransformation)