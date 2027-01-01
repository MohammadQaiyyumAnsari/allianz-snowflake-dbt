import csv, random, os
from datetime import datetime, timedelta

os.makedirs("raw_data", exist_ok=True)
random.seed(42)

def rand_date(days=180):
    return (datetime(2026, 12, 31) - timedelta(days=random.randint(0, days))).strftime("%Y-%m-%d")

# 1. MySQL: policies
with open("raw_data/mysql_policies.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["policy_id", "insured_id", "coverage_type", "region", "annual_premium_eur", "start_date"])
    for i in range(1, 501):
        w.writerow([f"POL-{i:05d}", f"A{random.randint(901, 1050)}", random.choice(["AUTO", "HEALTH", "HOME", "LIFE"]),
                    random.choice(["Germany", "Austria", "France", "Italy"]), round(random.uniform(300, 3500), 2), rand_date(365)])

# 2. Teradata: claims_hist
with open("raw_data/td_claims_hist.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["claim_id", "policy_id", "claim_amount_eur", "claim_status", "claim_date"])
    for i in range(1, 301):
        w.writerow([f"CLM-{i:05d}", f"POL-{random.randint(1, 500):05d}", round(random.uniform(100, 15000), 2),
                    random.choice(["APPROVED", "PENDING", "REJECTED"]), rand_date(180)])

# 3. SAP HANA: gl_entries
with open("raw_data/sap_gl_entries.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["gl_id", "entry_type", "amount_eur", "posting_date"])
    for i in range(1, 401):
        w.writerow([f"GL-{i:05d}", random.choice(["REINSURANCE_DEBIT", "REINSURANCE_CREDIT"]), round(random.uniform(500, 50000), 2), rand_date(90)])

# 4. Salesforce: broker_cases (also has insured country for SCD2 snapshot)
with open("raw_data/sf_brokers.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["insured_id", "broker_id", "country", "email", "updated_at"])
    for i in range(901, 1051):
        w.writerow([f"A{i}", f"BRK-{random.randint(1, 20):02d}", random.choice(["Germany", "Austria", "France"]),
                    f"insured{i}@allianz-demo.de", rand_date(60)])

print("Allianz raw CSVs generated in raw_data/!")
