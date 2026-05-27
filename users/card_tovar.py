from PyQt6.QtWidgets import QFrame
from PyQt6.QtCore import pyqtSignal, Qt
from ui.card_view import Ui_FrameCard
from utils.helpers import load_image


class Card(QFrame, Ui_FrameCard):
    clicked = pyqtSignal(int)

    def __init__(self, product):
        super().__init__()
        self.setupUi(self)
        self.product_id = product['product_id']
        self.discount = float(product.get('discount', 0) or 0)
        self.price = float(product['min_price'])
        stock = float(product.get('stock_quantity', 0) or 0)

        pix = load_image(product.get('image_path'), 'images/picture.png', (280, 180))
        self.label.setPixmap(pix)
        self.label.setAlignment(Qt.AlignmentFlag.AlignCenter)
        self.label.setFrameShape(QFrame.Shape.Box)

        info_text = f"""
        <b>Категория товара:</b> {product.get('type_name', '-')}<br>
        <b>Наименование товара:</b> {product['name']}<br>
        <b>Описание товара:</b> {product.get('description', '-')}<br>
        <b>Производитель:</b> {product.get('manufacturer', '-')}<br>
        <b>Поставщик:</b> {product.get('supplier', '-')}<br>
        <b>Цена:</b> {self.price:.0f} ₽<br>
        <b>Единица измерения:</b> {product.get('unit', 'шт')}<br>
        <b>Количество на складе:</b> {stock:.0f} шт
        """

        if self.discount > 0:
            new_price = self.price * (1 - self.discount / 100)
            info_text += f"<br><b>Цена со скидкой:</b> {new_price:.0f} ₽"

        self.label_2.setText(info_text)
        self.label_2.setAlignment(Qt.AlignmentFlag.AlignTop)
        self.label_2.setFrameShape(QFrame.Shape.Box)

        self.label_3.setText(f"{self.discount:.0f}%\nСКИДКА")
        self.label_3.setAlignment(Qt.AlignmentFlag.AlignCenter)
        self.label_3.setFrameShape(QFrame.Shape.Box)

        if self.discount > 15:
            self.label_3.setStyleSheet("background-color: #2E8B57;")
        else:
            self.label_3.setStyleSheet("")

        if stock <= 0:
            self.label_2.setStyleSheet("background-color: #ADD8E6;")
        else:
            self.label_2.setStyleSheet("")

        self.setMinimumHeight(220)
        self.setFrameShape(QFrame.Shape.Box)

    def mousePressEvent(self, event):
        self.clicked.emit(self.product_id)
        super().mousePressEvent(event)