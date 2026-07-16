import pandas as pd
import random

from config import (
    RAW_DATA,
    NUM_PRODUCTS,
    PRODUCT_CATEGORIES
)


def generate_products():

    products = []

    product_id = 1

    products_per_category = NUM_PRODUCTS // len(PRODUCT_CATEGORIES)

    for category, items in PRODUCT_CATEGORIES.items():

        for _ in range(products_per_category):

            product_name = random.choice(items)

            products.append({

                "product_id": product_id,

                "product_name": product_name,

                "category": category,

                "price": round(random.uniform(50, 5000), 2)

            })

            product_id += 1

    products_df = pd.DataFrame(products)

    products_df.to_csv(
        RAW_DATA / "products.csv",
        index=False
    )

    print(f"✅ Products Generated : {len(products_df)}")

    return products_df