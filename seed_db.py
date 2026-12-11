"""Standalone script to initialize tables and seed ABC Technologies Pvt. Ltd. demo data."""
import argparse

from app.database import Base, SessionLocal, engine
from app.seed import seed_demo_data


def main():
    parser = argparse.ArgumentParser(description="Seed SMB CyberGuard demo database.")
    parser.add_argument("--reset", action="store_true", help="Reset demo organization data to baseline.")
    args = parser.parse_args()

    Base.metadata.create_all(bind=engine)
    db = SessionLocal()
    try:
        org = seed_demo_data(db, force_reset=args.reset)
        print(f"Seeded demo organization: {org.name} (id={org.id})")
    finally:
        db.close()


if __name__ == "__main__":
    main()
