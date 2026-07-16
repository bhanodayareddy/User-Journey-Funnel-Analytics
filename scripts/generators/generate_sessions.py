import random
from datetime import timedelta

import pandas as pd

from config import (
    fake,
    RAW_DATA,
    NUM_SESSIONS,
    NUM_USERS,
    COUNTRIES,
    DEVICES,
    TRAFFIC_SOURCES
)


def generate_sessions():

    sessions = []

    outcomes = [
        ("purchase", 0.12),
        ("checkout_abandon", 0.08),
        ("cart_abandon", 0.25),
        ("browse_only", 0.35),
        ("bounce", 0.20)
    ]

    outcome_names = [o[0] for o in outcomes]
    outcome_weights = [o[1] for o in outcomes]

    for session_id in range(1, NUM_SESSIONS + 1):

        user_id = random.randint(1, NUM_USERS)

        start_time = fake.date_time_between(
            start_date="-1y",
            end_date="now"
        )

        duration = random.randint(30, 3600)

        end_time = start_time + timedelta(seconds=duration)

        sessions.append({

            "session_id": session_id,

            "user_id": user_id,

            "session_start": start_time,

            "session_end": end_time,

            "session_duration_seconds": duration,

            "device_type": random.choice(DEVICES),

            "traffic_source": random.choice(TRAFFIC_SOURCES),

            "country": random.choice(COUNTRIES),

            "is_returning_user": random.choice([True, False]),

            "session_outcome": random.choices(
                outcome_names,
                weights=outcome_weights,
                k=1
            )[0]

        })

    sessions_df = pd.DataFrame(sessions)

    sessions_df.to_csv(
        RAW_DATA / "sessions.csv",
        index=False
    )

    print(f"✅ Sessions Generated : {len(sessions_df)}")

    return sessions_df