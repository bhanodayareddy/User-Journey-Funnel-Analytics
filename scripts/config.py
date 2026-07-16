"""
Project Configuration
User Journey & Funnel Analysis
"""

from pathlib import Path
from faker import Faker
import random

# =====================================================
# Project Paths
# =====================================================

BASE_DIR = Path(__file__).resolve().parent.parent

DATA_DIR = BASE_DIR / "data"

RAW_DATA = DATA_DIR / "raw"

CLEANED_DATA = DATA_DIR / "cleaned"

RAW_DATA.mkdir(parents=True, exist_ok=True)
CLEANED_DATA.mkdir(parents=True, exist_ok=True)

# =====================================================
# Faker
# =====================================================

fake = Faker()

random.seed(42)
Faker.seed(42)

# =====================================================
# Dataset Sizes
# =====================================================

NUM_USERS = 20000
NUM_PRODUCTS = 1000
NUM_SESSIONS = 80000
NUM_EVENTS = 300000
NUM_ORDERS = 10000

# =====================================================
# Countries
# =====================================================

COUNTRIES = [
    "India",
    "USA",
    "UK",
    "Canada",
    "Australia",
    "Germany",
    "Singapore",
    "UAE"
]

# =====================================================
# Devices
# =====================================================

DEVICES = [
    "Desktop",
    "Mobile",
    "Tablet"
]

# =====================================================
# Traffic Sources
# =====================================================

TRAFFIC_SOURCES = [
    "Organic Search",
    "Direct",
    "Paid Search",
    "Social Media",
    "Referral",
    "Email"
]

# =====================================================
# Event Flow
# =====================================================

FUNNEL_EVENTS = [
    "website_visit",
    "login",
    "search",
    "product_view",
    "add_to_cart",
    "checkout",
    "purchase"
]

# =====================================================
# Product Categories
# =====================================================

PRODUCT_CATEGORIES = {
    "Electronics": [
        "Laptop",
        "Smartphone",
        "Tablet",
        "Smart Watch",
        "Headphones",
        "Camera",
        "Keyboard",
        "Monitor"
    ],

    "Fashion": [
        "T-Shirt",
        "Jeans",
        "Shoes",
        "Jacket",
        "Handbag",
        "Watch",
        "Dress",
        "Cap"
    ],

    "Home & Kitchen": [
        "Chair",
        "Dining Table",
        "Mixer",
        "Microwave",
        "Pressure Cooker",
        "Lamp",
        "Vacuum Cleaner",
        "Sofa"
    ],

    "Books": [
        "Python",
        "SQL",
        "Power BI",
        "Machine Learning",
        "Artificial Intelligence",
        "Statistics",
        "Data Science",
        "Business Analytics"
    ],

    "Sports": [
        "Football",
        "Cricket Bat",
        "Basketball",
        "Tennis Racket",
        "Yoga Mat",
        "Running Shoes",
        "Gym Bag",
        "Dumbbells"
    ]
}