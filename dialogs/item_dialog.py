from PyQt6.QtWidgets import QDialog, QFileDialog, QMessageBox
from PyQt6.QtCore import Qt
from ui.dialog_item import Ui_Dialog
from db_manager import db_connect
from utils.helpers import load_image, msg_error, msg_info
import os
import shutil


class ItemDialog(QDialog, Ui_Dialog):
    def __init__(self, product_id=None, parent=None):
        super().__init__(parent)
        self.setupUi(self)

        self.product_id = product_id
        self.image_path = None

        self.setWindowTitle("Добавление товара" if not product_id else "Редактирование товара")

        self.pushButton_3.clicked.connect(self.save_item)
        self.pushButton_4.clicked.connect(self.load_image)

        if product_id:
            self.load_product_data()

    def load_image(self):
        file_path, _ = QFileDialog.getOpenFileName(
            self, "Выберите фото", "", "Images (*.png *.jpg *.jpeg *.bmp)"
        )
        if not file_path:
            return

        # Проверяем, не тот же ли файл
        dest_path = os.path.join("images", os.path.basename(file_path))

        # Если выбран тот же файл, который уже лежит в images
        if os.path.abspath(file_path) == os.path.abspath(dest_path):
            self.image_path = file_path
            pix = load_image(self.image_path, 'images/picture.png', (280, 180))
            self.label_16.setPixmap(pix)
            self.label_16.setAlignment(Qt.AlignmentFlag.AlignCenter)
            return

        try:
            shutil.copy(file_path, dest_path)
            self.image_path = dest_path
            pix = load_image(dest_path, 'images/picture.png', (280, 180))
            self.label_16.setPixmap(pix)
            self.label_16.setAlignment(Qt.AlignmentFlag.AlignCenter)
        except Exception as e:
            msg_error(f"Ошибка копирования фото: {e}")

    def load_product_data(self):
        db = db_connect()
        if not db:
            return

        with db.cursor() as cur:
            cur.execute("SELECT * FROM products WHERE product_id = %s", (self.product_id,))
            product = cur.fetchone()
        db.close()

        if product:
            self.lineEdit_10.setText(product['name'])
            self.lineEdit_9.setText(product.get('description', ''))
            self.lineEdit_12.setText(str(product.get('min_price', 0)))
            self.lineEdit_8.setText(str(product.get('discount', 0)))
            self.lineEdit_14.setText(product.get('article', ''))
            self.lineEdit_11.setText(product.get('workshop_number', ''))
            self.lineEdit_13.setText(str(product.get('persons_required', 1)))

            if product.get('image_path') and os.path.exists(product['image_path']):
                self.image_path = product['image_path']
                pix = load_image(self.image_path, 'images/picture.png', (280, 180))
                self.label_16.setPixmap(pix)
                self.label_16.setAlignment(Qt.AlignmentFlag.AlignCenter)

    def save_item(self):
        name = self.lineEdit_10.text().strip()
        description = self.lineEdit_9.text().strip()
        article = self.lineEdit_14.text().strip()
        workshop = self.lineEdit_11.text().strip()

        try:
            price = float(self.lineEdit_12.text().strip())
            discount = float(self.lineEdit_8.text().strip() or 0)
            persons = int(self.lineEdit_13.text().strip() or 1)
        except ValueError:
            msg_error("Цена и скидка должны быть числами")
            return

        if not name or not article:
            msg_error("Заполните название и артикул")
            return

        db = db_connect()
        if not db:
            return

        try:
            with db.cursor() as cur:
                if self.product_id:
                    cur.execute("""
                        UPDATE products 
                        SET name=%s, description=%s, min_price=%s, discount=%s,
                            article=%s, workshop_number=%s, persons_required=%s,
                            image_path=%s
                        WHERE product_id=%s
                    """, (name, description, price, discount, article, workshop, persons,
                          self.image_path, self.product_id))
                    msg_info("Товар обновлён")
                else:
                    cur.execute("""
                        INSERT INTO products (name, description, min_price, discount,
                            article, workshop_number, persons_required, image_path)
                        VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
                    """, (name, description, price, discount, article, workshop, persons,
                          self.image_path))
                    msg_info("Товар добавлен")
            db.close()
            self.accept()
        except Exception as e:
            msg_error(f"Ошибка: {e}")