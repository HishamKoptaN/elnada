#!/usr/bin/env python3
"""تعبئة حقول التصنيف/السعر القطاعي في مستندات Firestore القديمة.

السلوك الافتراضي هو معاينة (dry-run) ولا يكتب أي شيء. للتنفيذ الفعلي مرّر --apply
مع مسار ملف service account عبر FIREBASE_SERVICE_ACCOUNT_JSON.
"""
import argparse
import json
import os
import sys

try:
    import google.cloud.firestore as firestore  # type: ignore
    from google.oauth2 import service_account  # type: ignore
except ImportError:
    print(" pip install google-cloud-firestore", file=sys.stderr)
    sys.exit(2)

COLLECTIONS = "customers"
DAILY_PRICES = "product_daily_prices"
CATEGORY = "category"
SEGMENT_PRICE = "segment_price"


def parse_args():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--project", default="abujena-dawajen-dev-676ae")
    p.add_argument("--apply", action="store_true", help="تنفيذ الكتابة (افتراضي: معاينة)")
    return p.parse_args()


def normalize_category(value):
    return value if value == "segment" else "wholesale"


def segment_price(data):
    """السعر القطاعي = السعر القديم إن لم يكن محدداً."""
    value = data.get(SEGMENT_PRICE)
    if isinstance(value, (int, float)) and value > 0:
        return value
    price = data.get("price", 0)
    return price if isinstance(price, (int, float)) else 0


def main():
    args = parse_args()
    cred_path = os.environ.get("FIREBASE_SERVICE_ACCOUNT_JSON")
    if not cred_path:
        print("FIREBASE_SERVICE_ACCOUNT_JSON مطلوب", file=sys.stderr)
        sys.exit(2)
    creds = service_account.Credentials.from_service_account_file(cred_path)
    db = firestore.Client(project=args.project, credentials=creds)

    customers = db.collection(COLLECTIONS).stream()
    prices = db.collection(DAILY_PRICES).stream()
    updated_customers = updated_prices = 0
    for doc in customers:
        data = doc.to_dict() or {}
        if CATEGORY not in data:
            updated_customers += 1
            if args.apply:
                doc.reference.update({CATEGORY: normalize_category(data.get(CATEGORY))})
    for doc in prices:
        data = doc.to_dict() or {}
        if SEGMENT_PRICE not in data:
            updated_prices += 1
            if args.apply:
                doc.reference.update({SEGMENT_PRICE: segment_price(data)})
    mode = "APPLIED" if args.apply else "DRY-RUN"
    print(json.dumps({
        "mode": mode,
        "project": args.project,
        "customers_to_update": updated_customers,
        "prices_to_update": updated_prices,
    }, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
