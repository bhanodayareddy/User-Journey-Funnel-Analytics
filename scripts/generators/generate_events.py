import random
from datetime import timedelta

import pandas as pd

from config import RAW_DATA

users = pd.read_csv(RAW_DATA / "users.csv")

products = pd.read_csv(RAW_DATA / "products.csv")

sessions = pd.read_csv(RAW_DATA / "sessions.csv")

EVENT_FLOW = {

    "purchase":[
        "website_visit",
        "login",
        "search",
        "product_view",
        "add_to_cart",
        "checkout",
        "purchase"
    ],

    "checkout_abandon":[
        "website_visit",
        "login",
        "search",
        "product_view",
        "add_to_cart",
        "checkout"
    ],

    "cart_abandon":[
        "website_visit",
        "login",
        "search",
        "product_view",
        "add_to_cart"
    ],

    "browse_only":[
        "website_visit",
        "search",
        "product_view"
    ],

    "bounce":[
        "website_visit"
    ]
}

PAGE_MAPPING = {

    "website_visit":"Home",

    "login":"Login",

    "search":"Search",

    "product_view":"Product",

    "add_to_cart":"Cart",

    "checkout":"Checkout",

    "purchase":"Payment"
}

def generate_events():

    events = []

    event_id = 1

    for _, session in sessions.iterrows():

        session_id = session["session_id"]
        user_id = session["user_id"]
        outcome = session["session_outcome"]

        start_time = pd.to_datetime(session["session_start"])

        product_id = random.randint(1, len(products))

        flow = EVENT_FLOW[outcome]

        current_time = start_time

        for sequence, event in enumerate(flow, start=1):

            # Every event happens 10-180 seconds later
            current_time += timedelta(
                seconds=random.randint(10, 180)
            )

            # Only these events are related to products
            if event in [
                "product_view",
                "add_to_cart",
                "checkout",
                "purchase"
            ]:
                pid = product_id
            else:
                pid = None

            # Search keyword only for search event
            if event == "search":
                keyword = random.choice(
                    products["product_name"].tolist()
                )
            else:
                keyword = None

            # Previous page
            if sequence == 1:
                referrer = None
            else:
                referrer = PAGE_MAPPING[
                    flow[sequence-2]
                ]

            events.append({

                "event_id": event_id,

                "session_id": session_id,

                "user_id": user_id,

                "product_id": pid,

                "event_name": event,

                "page_name": PAGE_MAPPING[event],

                "event_timestamp": current_time,

                "event_sequence": sequence,

                "time_on_page_seconds":
                    random.randint(15, 240),

                "search_keyword": keyword,

                "referrer_page": referrer

            })

            event_id += 1

    events_df = pd.DataFrame(events)

    events_df.to_csv(
        RAW_DATA / "events.csv",
        index=False
    )

    print(f"✅ Events Generated : {len(events_df)}")

    return events_df