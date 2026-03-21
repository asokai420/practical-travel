#!/usr/bin/env python3
import json
import urllib.request
import urllib.parse

SUPABASE_URL = "https://bajhkenibrrolprvpgcf.supabase.co"
KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJhamhrZW5pYnJyb2xwcnZwZ2NmIiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc3NDAxOTM0NywiZXhwIjoyMDg5NTk1MzQ3fQ._KJ0G78ZU5AVdhQAknMkGiNKEdhvKClWXv8HnaGn7Ng"

HEADERS = {
    "apikey": KEY,
    "Authorization": f"Bearer {KEY}",
    "Content-Type": "application/json",
    "Prefer": "return=representation"
}

def post(path, data):
    url = f"{SUPABASE_URL}/rest/v1/{path}"
    body = json.dumps(data).encode()
    req = urllib.request.Request(url, data=body, headers=HEADERS, method="POST")
    try:
        with urllib.request.urlopen(req) as resp:
            return json.loads(resp.read())
    except urllib.error.HTTPError as e:
        print(f"ERROR {e.code}: {e.read().decode()}")
        return None

def insert_one(table, record):
    result = post(table, [record])
    if result and len(result) > 0:
        return result[0]
    return None

# Existing IDs
EXISTING = {
    "asia": "2a0b9eae-cc50-42aa-8fc5-dad02d32d5cd",
    "europe": "f97424b5-24ff-4043-a58f-e66362d11302",
    "north_america": "3601f342-2670-4281-8148-ebfc06f87721",
    "france": "d067dd60-5d74-4edb-a29c-22ea7a976f87",
    "japan": "2c8f5f2c-c55f-4ec2-9e7c-f1e9ca2d8f1c",
    "united_states": "033781dc-dbe2-4290-9874-d40c0a73839f",
    "colorado": "d730a44e-2217-4e3e-97f0-c529d63067d8",
    "new_york_state": "7b0aaf1c-546a-417c-ad6a-03344523e24a",
}

ids = dict(EXISTING)

# Step 1: Add new continents
print("Adding continents...")
for name, slug in [("Oceania", "oceania"), ("Africa", "africa"), ("South America", "south-america"), ("Middle East", "middle-east")]:
    r = insert_one("locations", {"name": name, "slug": slug, "type": "continent"})
    if r:
        ids[slug.replace("-", "_")] = r["id"]
        print(f"  Added continent: {name} -> {r['id']}")

# Step 2: Add countries
print("Adding countries...")
countries = [
    # Europe
    ("United Kingdom", "united-kingdom", "country", ids["europe"]),
    ("Netherlands", "netherlands", "country", ids["europe"]),
    ("Spain", "spain", "country", ids["europe"]),
    ("Portugal", "portugal", "country", ids["europe"]),
    ("Italy", "italy", "country", ids["europe"]),
    ("Czech Republic", "czech-republic", "country", ids["europe"]),
    ("Austria", "austria", "country", ids["europe"]),
    ("Germany", "germany", "country", ids["europe"]),
    ("Turkey", "turkey", "country", ids["europe"]),
    # Asia
    ("Thailand", "thailand", "country", ids["asia"]),
    ("Singapore", "singapore-country", "country", ids["asia"]),
    ("Indonesia", "indonesia", "country", ids["asia"]),
    # Middle East
    ("United Arab Emirates", "uae", "country", ids["middle_east"]),
    # Africa
    ("Morocco", "morocco", "country", ids["africa"]),
    # North America
    ("Mexico", "mexico", "country", ids["north_america"]),
    # South America
    ("Argentina", "argentina", "country", ids["south_america"]),
    # Oceania
    ("Australia", "australia", "country", ids["oceania"]),
]

for name, slug, ctype, parent_id in countries:
    r = insert_one("locations", {"name": name, "slug": slug, "type": ctype, "parent_id": parent_id})
    if r:
        key = slug.replace("-", "_")
        ids[key] = r["id"]
        print(f"  Added country: {name} -> {r['id']}")

# Step 3: Add US states
print("Adding US states...")
us_states = [
    ("Louisiana", "louisiana"),
    ("California", "california"),
    ("Oregon", "oregon"),
    ("Illinois", "illinois"),
    ("Florida", "florida"),
]
for name, slug in us_states:
    r = insert_one("locations", {"name": name, "slug": slug, "type": "state", "parent_id": ids["united_states"]})
    if r:
        ids[slug] = r["id"]
        print(f"  Added state: {name} -> {r['id']}")

# Step 4: Add cities
print("Adding cities...")
cities = [
    # Europe
    ("London", "london", ids["united_kingdom"], 51.5074, -0.1278),
    ("Amsterdam", "amsterdam", ids["netherlands"], 52.3676, 4.9041),
    ("Barcelona", "barcelona", ids["spain"], 41.3851, 2.1734),
    ("Lisbon", "lisbon", ids["portugal"], 38.7223, -9.1393),
    ("Rome", "rome", ids["italy"], 41.9028, 12.4964),
    ("Prague", "prague", ids["czech_republic"], 50.0755, 14.4378),
    ("Vienna", "vienna", ids["austria"], 48.2082, 16.3738),
    ("Berlin", "berlin", ids["germany"], 52.5200, 13.4050),
    ("Istanbul", "istanbul", ids["turkey"], 41.0082, 28.9784),
    # Asia
    ("Bangkok", "bangkok", ids["thailand"], 13.7563, 100.5018),
    ("Singapore", "singapore", ids["singapore_country"], 1.3521, 103.8198),
    ("Kyoto", "kyoto", ids["japan"], 35.0116, 135.7681),
    ("Bali", "bali", ids["indonesia"], -8.6705, 115.2126),
    # Middle East
    ("Dubai", "dubai", ids["uae"], 25.2048, 55.2708),
    # Africa
    ("Marrakech", "marrakech", ids["morocco"], 31.6295, -7.9811),
    # North America
    ("Mexico City", "mexico-city", ids["mexico"], 19.4326, -99.1332),
    ("New Orleans", "new-orleans", ids["louisiana"], 29.9511, -90.0715),
    ("San Francisco", "san-francisco", ids["california"], 37.7749, -122.4194),
    ("Portland", "portland", ids["oregon"], 45.5051, -122.6750),
    ("Chicago", "chicago", ids["illinois"], 41.8781, -87.6298),
    ("Miami", "miami", ids["florida"], 25.7617, -80.1918),
    # South America
    ("Buenos Aires", "buenos-aires", ids["argentina"], -34.6037, -58.3816),
    # Oceania
    ("Sydney", "sydney", ids["australia"], -33.8688, 151.2093),
]

for name, slug, parent_id, lat, lng in cities:
    r = insert_one("locations", {
        "name": name,
        "slug": slug,
        "type": "city",
        "parent_id": parent_id,
        "lat": lat,
        "lng": lng
    })
    if r:
        print(f"  Added city: {name} -> {r['id']}")
    else:
        print(f"  FAILED: {name}")

print("Done!")
