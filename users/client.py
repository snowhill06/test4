from PyQt6.QtWidgets import QMainWindow, QVBoxLayout
from ui.main_card_open_Guest import Ui_MainWindowGuest
from db_manager import db_connect
from users.card_tovar import Card


class ClientWindow(QMainWindow, Ui_MainWindowGuest):
    def __init__(self, user_id, full_name):
        super().__init__()
        self.setupUi(self)
        self.user_id = user_id
        self.label.setText(f"Клиент: {full_name}")

        self.layout_cards = QVBoxLayout(self.scrollAreaWidgetContents)
        self.layout_cards.setContentsMargins(10, 10, 10, 10)
        self.layout_cards.setSpacing(10)

        self.pushButton.clicked.connect(self.back_to_auth)

        self.load_products()

    def back_to_auth(self):
        from users.auth import AuthWindow
        self.auth_win = AuthWindow()
        self.auth_win.show()
        self.close()

    def load_products(self):
        while self.layout_cards.count():
            item = self.layout_cards.takeAt(0)
            widget = item.widget()
            if widget:
                widget.deleteLater()

        db = db_connect()
        if not db:
            return

        with db.cursor() as cur:
            cur.execute("""
                SELECT p.product_id, p.article, p.name, p.description, p.min_price, p.discount,
                       p.image_path, p.unit, p.manufacturer, p.supplier, p.workshop_number, p.persons_required,
                       pt.type_name,
                       COALESCE(SUM(m.stock_quantity), 0) as stock_quantity
                FROM products p
                LEFT JOIN product_types pt ON p.product_type_id = pt.type_id
                LEFT JOIN product_materials pm ON p.product_id = pm.product_id
                LEFT JOIN materials m ON pm.material_id = m.material_id
                GROUP BY p.product_id
                ORDER BY p.name
            """)
            products = cur.fetchall()
        db.close()

        for product in products:
            card = Card(product)
            self.layout_cards.addWidget(card)

        self.layout_cards.addStretch()