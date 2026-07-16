import pandas as pd
import random

from config import fake, RAW_DATA, NUM_USERS, COUNTRIES


def generate_users():

    users = []

    for user_id in range(1, NUM_USERS + 1):

        users.append({

            "user_id": user_id,

            "first_name": fake.first_name(),

            "last_name": fake.last_name(),

            "email": f"user{user_id}@example.com",

            "gender": random.choice(["Male", "Female"]),

            "country": random.choice(COUNTRIES),

            "registration_date": fake.date_between(
                start_date="-2y",
                end_date="today"
            )
        })

    users_df = pd.DataFrame(users)

    users_df.to_csv(
        RAW_DATA / "users.csv",
        index=False
    )

    print(f"✅ Users Generated : {len(users_df)}")

    return users_df