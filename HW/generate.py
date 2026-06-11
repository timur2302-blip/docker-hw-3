import csv
import random
import os
import sys

NUM_ROWS = 50

COLUMNS = ["Brand", "Horsepower", "Price_mln", "Condition"]


def generate_row():
    return {

    "Brand": random.choice(["Omoda", "Changan", "Geely", "Haval"]),
    "Horsepower": random.randint(100, 250),
    "Price_mln": round(random.uniform(1.5, 4.0), 2),
    "Condition": random.choice(["New", "Used"])
    }

OUTPUT_DIR = sys.argv[1] if len(sys.argv) > 1 else "/data"
OUTPUT_FILE = os.path.join(OUTPUT_DIR, "data.csv")

os.makedirs(OUTPUT_DIR, exist_ok=True)

rows = [generate_row() for _ in range(NUM_ROWS)]

with open(OUTPUT_FILE, "w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(f, fieldnames=COLUMNS)
    writer.writeheader()
    writer.writerows(rows)

