import random

import pandas as pd

from config import RAW_DATA

# Load datasets
sessions = pd.read_csv(RAW_DATA / "sessions.csv")
products = pd.read_csv(RAW_DATA / "products.csv")

# Keep only purchase sessions
purchase_sessions = sessions[
    sessions["session_outcome"] == "purchase"
]


def generate_orders():

    orders = []

    order_id = 1

    payment_methods = [
        "Credit Card",
        "Debit Card",
        "UPI",
        "Net Banking",
        "Wallet"
    ]

    for _, session in purchase_sessions.iterrows():

        product = products.sample(1).iloc[0]

        quantity = random.randint(1, 3)

        unit_price = float(product["price"])

        discount = round(
            unit_price * random.uniform(0, 0.20),
            2
        )

        subtotal = (unit_price * quantity) - discount

        tax = round(subtotal * 0.18, 2)

        total = round(subtotal + tax, 2)

        orders.append({

            "order_id": order_id,

            "user_id": session["user_id"],

            "session_id": session["session_id"],

            "product_id": product["product_id"],

            "quantity": quantity,

            "unit_price": unit_price,

            "discount": discount,

            "tax": tax,

            "total_amount": total,

            "payment_method": random.choice(
                payment_methods
            ),

            "payment_status": "Success",

            "purchase_time": session["session_end"]

        })

        order_id += 1

    orders_df = pd.DataFrame(orders)

    orders_df.to_csv(
        RAW_DATA / "orders.csv",
        index=False
    )

    print(f"✅ Orders Generated : {len(orders_df)}")

    return orders_df