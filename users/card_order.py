from PyQt6.QtWidgets import QFrame
from PyQt6.QtCore import pyqtSignal, Qt
from ui.card_view_order import Ui_FrameCardOrder


class CardOrderManager(QFrame, Ui_FrameCardOrder):
    clicked = pyqtSignal(int)

    def __init__(self, order):
        super().__init__()
        self.setupUi(self)
        self.order_id = order['order_id']
        total = float(order['total_amount'])

        # Формат для заказов
        info_text = f"""
        <b>Заказ №{order['order_id']}</b><br>
        Клиент: {order.get('client_name', '-')}<br>
        Товар: {order.get('product_name', '-')}<br>
        Количество: {order['quantity']} шт<br>
        Сумма: {total:.0f} ₽<br>
        Статус: {order['status']}
        """
        self.label_2.setText(info_text)
        self.label_2.setAlignment(Qt.AlignmentFlag.AlignTop)
        self.label_2.setFrameShape(QFrame.Shape.Box)

        # Дата заказа
        if order.get('order_date') and hasattr(order['order_date'], 'strftime'):
            date_str = order['order_date'].strftime('%d.%m.%Y %H:%M')
        else:
            date_str = str(order.get('order_date', 'Дата не указана'))
        self.label.setText(date_str)
        self.label.setAlignment(Qt.AlignmentFlag.AlignCenter)
        self.label.setFrameShape(QFrame.Shape.Box)

        self.setFrameShape(QFrame.Shape.Box)
        self.setMinimumHeight(180)

    def mousePressEvent(self, event):
        self.clicked.emit(self.order_id)
        super().mousePressEvent(event)