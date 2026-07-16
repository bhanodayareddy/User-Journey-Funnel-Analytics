import sys
from pathlib import Path

sys.path.append(str(Path(__file__).resolve().parent))

from generators.generate_users import generate_users
from generators.generate_products import generate_products
from generators.generate_sessions import generate_sessions
from generators.generate_events import generate_events
from generators.generate_orders import generate_orders

print("=" * 60)
print("USER JOURNEY DATA GENERATOR")
print("=" * 60)

generate_users()
generate_products()
generate_sessions()
generate_events()
generate_orders()
print("=" * 60)
print("Dataset generation completed successfully!")
print("=" * 60)