"""Seed photo labs with products into the database."""

import asyncio
import sys
from pathlib import Path

# Add backend to path
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "backend"))

from app.database import async_session
from app.models.lab import Lab, LabProduct

LABS = [
    {
        "name": "FotoLab Beograd",
        "email": "info@fotolabbg.rs",
        "address": "Knez Mihailova 10, Beograd",
        "phone": "+381 11 123 4567",
        "website": "https://fotolabbg.rs",
        "products": [
            {"name": "10x15 cm", "price": 30, "currency": "RSD", "sort_order": 1},
            {"name": "13x18 cm", "price": 50, "currency": "RSD", "sort_order": 2},
            {"name": "15x21 cm", "price": 70, "currency": "RSD", "sort_order": 3},
            {"name": "20x30 cm", "price": 150, "currency": "RSD", "sort_order": 4},
            {"name": "30x45 cm", "price": 350, "currency": "RSD", "sort_order": 5},
        ],
    },
    {
        "name": "PrintShop Novi Sad",
        "email": "narudzbine@printshopns.rs",
        "address": "Bulevar Oslobođenja 22, Novi Sad",
        "phone": "+381 21 456 7890",
        "products": [
            {"name": "10x15 cm", "price": 25, "currency": "RSD", "sort_order": 1},
            {"name": "13x18 cm", "price": 45, "currency": "RSD", "sort_order": 2},
            {"name": "20x30 cm", "price": 130, "currency": "RSD", "sort_order": 3},
            {"name": "30x45 cm", "price": 300, "currency": "RSD", "sort_order": 4},
            {"name": "Canvas 40x60 cm", "price": 2500, "currency": "RSD", "sort_order": 5},
        ],
    },
]


async def seed():
    async with async_session() as db:
        for lab_data in LABS:
            products = lab_data.pop("products")
            lab = Lab(**lab_data)
            db.add(lab)
            await db.flush()

            for prod in products:
                db.add(LabProduct(lab_id=lab.id, **prod))

            print(f"  Created lab: {lab.name} with {len(products)} products")

        await db.commit()
        print("\nDone! Labs seeded successfully.")


if __name__ == "__main__":
    asyncio.run(seed())
