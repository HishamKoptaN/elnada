#!/usr/bin/env python3
"""ترحيل أسماء العملاء من API القديم إلى Firestore.

الاستخدام:
  FIREBASE_TOKEN=... python3 scripts/migrate_customers.py

المصدر والهدف قابلان للتعديل عبر المتغيرات:
  SOURCE_API_URL, FIREBASE_PROJECT
"""

import json
import os
import sys
import urllib.request


def firestore_doc_url(project, path):
    return (
        f'https://firestore.googleapis.com/v1/projects/{project}'
        f'/databases/(default)/documents/{path}'
    )


def write_doc(token, project, path, fields):
    request = urllib.request.Request(
        firestore_doc_url(project, path),
        data=json.dumps({'fields': fields}).encode(),
        method='PATCH',
        headers={
            'Authorization': f'Bearer {token}',
            'Content-Type': 'application/json',
        },
    )
    with urllib.request.urlopen(request, timeout=60) as response:
        return json.load(response)


def fetch_customers(url):
    with urllib.request.urlopen(url, timeout=60) as response:
        payload = json.load(response)
    customers = []
    for report in payload.get('customer_daily_reports') or []:
        customer = report.get('customer') or {}
        if customer.get('id') is None:
            continue
        customers.append({
            'id': int(customer['id']),
            'number': int(customer.get('number') or 0),
            'name': customer.get('name') or '',
            'phone': customer.get('phone') or '',
        })
    return customers


def main():
    token = os.environ.get('FIREBASE_TOKEN')
    if not token:
        print('FIREBASE_TOKEN غير مضبوط', file=sys.stderr)
        return 1
    url = os.environ.get(
        'SOURCE_API_URL',
        'https://hotpink-hyena-564990.hostingersite.com/'
        'abujena-dawajen-api/api/customer-daily-reports?date=2026-11-29',
    )
    project = os.environ.get('FIREBASE_PROJECT', 'abujena-dawajen')

    customers = fetch_customers(url)
    for customer in customers:
        fields = {
            'id': {'integerValue': str(customer['id'])},
            'number': {'integerValue': str(customer['number'])},
            'name': {'stringValue': customer['name']},
            'phone': {'stringValue': customer['phone']},
            'created_at': {'stringValue': ''},
            'updated_at': {'stringValue': ''},
        }
        write_doc(token, project, f'customers/{customer["id"]}', fields)

    counter = max((c['id'] for c in customers), default=0)
    write_doc(token, project, 'counters/customers', {
        'value': {'integerValue': str(counter)},
    })
    print(f'تم ترحيل {len(customers)} عميلاً إلى {project}')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
