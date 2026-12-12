"""New Orleans Building Permits - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Roofing permits in the last 7 days
run = client.actor("Turboextract/new-orleans-building-permits").call(run_input={
    "issuedWithinDays": 7,
    "permitTypes": [
        "roofing"
    ],
    "maxResults": 500
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("permitType"), item.get("contractor"), item.get("constructionValue"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
