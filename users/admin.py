from PyQt6.QtWidgets import QMainWindow, QVBoxLayout
from ui.main_card_open_Manager import Ui_MainWindowManager
from db_manager import db_connect
from users.card_tovar import Card
from users.card_order import CardOrderManager
from dialogs.item_dialog import ItemDialog


class AdminWindow(QMainWindow, Ui_MainWindowManager):
    def __init__(self, user_id, full_name):
        super().__init__()
        self.setupUi(self)
        self.user_id = user_id
        self.label.setText(f"Администратор: {full_name}")

        # Контейнер для товаров
        self.layout_products = QVBoxLayout(self.scrollAreaWidgetContents_2)
        self.layout_products.setContentsMargins(10, 10, 10, 10)
        self.layout_products.setSpacing(10)

        # Контейнер для заказов
        self.layout_orders = QVBoxLayout(self.scrollAreaWidgetContents)
        self.layout_orders.setContentsMargins(10, 10, 10, 10)
        self.layout_orders.setSpacing(10)

        self.BackAuth_2.clicked.connect(self.back_to_auth)

        self.comboBox_4.currentTextChanged.connect(self.load_products)
        self.comboBox_3.currentTextChanged.connect(self.load_products)
        self.lineEdit_2.textChanged.connect(self.load_products)

        self.load_filters()
        self.load_products()
        self.load_orders()

    def back_to_auth(self):
        from users.auth import AuthWindow
        self.auth_win = AuthWindow()
        self.auth_win.show()
        self.close()

    def load_filters(self):
        db = db_connect()
        if not db:
            return

        with db.cursor() as cur:
            cur.execute("SELECT DISTINCT type_name FROM product_types")
            types = cur.fetchall()
        db.close()

        self.comboBox_4.clear()
        self.comboBox_4.addItem("Все типы")
        for t in types:
            self.comboBox_4.addItem(t['type_name'])

        self.comboBox_3.clear()
        self.comboBox_3.addItem("По названию ↑")
        self.comboBox_3.addItem("По названию ↓")
        self.comboBox_3.addItem("По цене ↑")
        self.comboBox_3.addItem("По цене ↓")

    def load_products(self):
        # Очищаем
        while self.layout_products.count():
            item = self.layout_products.takeAt(0)
            widget = item.widget()
            if widget:
                widget.deleteLater()

        db = db_connect()
        if not db:
            return

        type_filter = self.comboBox_4.currentText()
        sort_by = self.comboBox_3.currentText()
        search_text = self.lineEdit_2.text().strip().lower()

        query = """
            SELECT p.product_id, p.article, p.name, p.description, p.min_price, p.discount,
                   p.image_path, p.unit, p.manufacturer, p.supplier,
                   pt.type_name,
                   COALESCE(SUM(m.stock_quantity), 0) as stock_quantity,
                   GROUP_CONCAT(DISTINCT mat.name SEPARATOR ', ') as materials
            FROM products p
            LEFT JOIN product_types pt ON p.product_type_id = pt.type_id
            LEFT JOIN product_materials pm ON p.product_id = pm.product_id
            LEFT JOIN materials m ON pm.material_id = m.material_id
            LEFT JOIN materials mat ON pm.material_id = mat.material_id
            GROUP BY p.product_id
        """

        products = []
        with db.cursor() as cur:
            cur.execute(query)
            products = cur.fetchall()
        db.close()

        if type_filter != "Все типы":
            products = [p for p in products if p.get('type_name') == type_filter]

        if search_text:
            products = [p for p in products if search_text in p['name'].lower()]

        if sort_by == "По названию ↑":
            products.sort(key=lambda x: x['name'])
        elif sort_by == "По названию ↓":
            products.sort(key=lambda x: x['name'], reverse=True)
        elif sort_by == "По цене ↑":
            products.sort(key=lambda x: float(x['min_price']))
        elif sort_by == "По цене ↓":
            products.sort(key=lambda x: float(x['min_price']), reverse=True)

        for product in products:
            card = Card(product)
            card.clicked.connect(lambda pid=product['product_id']: self.edit_product(pid))
            self.layout_products.addWidget(card)

        self.layout_products.addStretch()

    def edit_product(self, product_id):
        dialog = ItemDialog(product_id=product_id, parent=self)
        if dialog.exec():
            self.load_products()

    def load_orders(self):
        while self.layout_orders.count():
            item = self.layout_orders.takeAt(0)
            widget = item.widget()
            if widget:
                widget.deleteLater()

        db = db_connect()
        if not db:
            return

        with db.cursor() as cur:
            cur.execute("""
                SELECT o.order_id, o.quantity, o.order_date, o.total_amount, o.status,
                       p.name as product_name,
                       CONCAT(u.surname, ' ', u.name) as client_name
                FROM orders o
                JOIN products p ON o.product_id = p.product_id
                JOIN users u ON o.user_id = u.user_id
                ORDER BY o.order_date DESC
            """)
            orders = cur.fetchall()
        db.close()

        for order in orders:
            card = CardOrderManager(order)
            self.layout_orders.addWidget(card)

        self.layout_orders.addStretch()