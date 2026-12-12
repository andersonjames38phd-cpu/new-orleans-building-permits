# New Orleans Building Permits Scraper: Contractor and Construction Leads

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/new-orleans-building-permits)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20permit-brightgreen)](#pricing)

**Export New Orleans building permits with type, description of work, contractor, construction value, land use, address, neighborhood, zoning and map point.** Roofing, HVAC, electrical, renovation, new construction and more. Filter by trade, value, contractor or neighborhood. No API key.

New Orleans issued 1,234 permits in the 30 days to 12 December, worth $113.7 million in declared construction value. 87% name the contractor, and 112 permits were worth $100,000 or more.

**Try it now →** [apify.com/Turboextract/new-orleans-building-permits](https://apify.com/Turboextract/new-orleans-building-permits)

---

## Why this exists

- The city permit dataset holds every permit since 2012, including address changes that are not construction work.
- Trades are spread over dozens of permit types.
- Zero values stand in for missing construction values and areas.
- Suppliers and subcontractors want this week's permits with the contractor and the value.

---

## Who this is for

- **Building material suppliers** and equipment rental firms
- **Subcontractors** looking for active general contractors
- **Roofing, HVAC and solar** companies working by neighborhood
- **Contractor insurance and finance** reps
- **Real estate investors** watching renovation activity

---

## What you get

```json
{
  "permitNumber": "26-29793-NEWC",
  "permitType": "New Construction",
  "description": "New construction of a single-family two-story home totaling 1772 sq ft. The residence will be 3 bedrooms and 2.5 bathrooms without a garage.",
  "status": "Permit Issued",
  "filedDate": "2026-10-08",
  "issueDate": "2026-12-10",
  "contractor": "Superior Construction and Development LLC",
  "constructionValue": 252400,
  "buildingArea": 1772,
  "landUse": "Single Family",
  "applicant": "Deshawn Davenport",
  "owner": "Team Robot LLC",
  "projectName": null,
  "address": "2022 Philip St",
  "city": "New Orleans",
  "state": "LA",
  "neighborhood": "Central City",
  "historicDistrict": null,
  "councilDistrict": null,
  "zoning": "HU-RM1",
  "totalFees": 1578,
  "latitude": 29.93684685235778,
  "longitude": -90.08497264997023,
  "mapUrl": "https://www.google.com/maps/search/?api=1&query=29.93684685235778,-90.08497264997023"
}
```

---

## How it works

```mermaid
flowchart LR
    A[Days and filters] --> B[City of New Orleans permits on DataDriven NOLA] --> C[Newest issue date first] --> D[Clean rows with contractor and value]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Issued within days**, like 30.
3. Add **Permit types**, like `roofing`, or a **Minimum construction value**, like 100000.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~new-orleans-building-permits/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"issuedWithinDays":7,"permitTypes":["roofing"],"maxResults":500}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/new-orleans-building-permits").call(run_input={"landUse":"commercial","minConstructionValue":100000})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["permitType"], row["contractor"], row["constructionValue"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `issuedWithinDays` | 30 | Permits issued in the last N days |
| `permitTypes` | – | Words in the permit type |
| `landUse` | any | Any, residential or commercial |
| `contractors` | – | Words in the contractor name |
| `onlyWithContractor` | false | Skip permits without a contractor |
| `minConstructionValue` | 0 | Minimum declared value in US dollars |
| `neighborhoods` | – | Subdivision or historic district |
| `keywords` | – | Words in the description or project name |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per permit delivered.** 1,000 permits cost $2.

| Option | Cost |
|---|---|
| **New Orleans Building Permits Scraper** | **$2 per 1,000 permits** |
| Paid construction lead services | $100s per month |
| Searching the city permit site by hand | hours every week |

---

## Common use cases

- **Contractor lead lists** by trade and neighborhood
- **Large project alerts** by declared value
- **Roofing demand** by area after storms
- **Competitor tracking** by contractor name
- **Datasets** on construction activity for research or AI

---

## Tips for best results

- Schedule a daily run with **Issued within days** at 1 or 2.
- Turn on **Only with a contractor** to build a contractor contact list.
- Address change records are left out, because they are not construction work.

---

## Pairs well with

- [Building Permit Leads](https://apify.com/Turboextract/building-permit-leads): permits in six large US cities
- [Philadelphia Building Permits](https://apify.com/Turboextract/philadelphia-building-permits): permits with contractor and scope
- [Baton Rouge New Businesses](https://apify.com/Turboextract/baton-rouge-new-businesses): new Louisiana businesses by industry

---

## FAQ

**Do I need a key?** No. The actor reads the Permits dataset on the City of New Orleans open data portal.

**Are phone numbers included?** No. The city does not publish them in this dataset.

**What is construction value?** The value declared on the permit application. Zero values are returned as empty.

**How far back does it go?** To January 2012.

**How fresh is the data?** The city updates it every night.

---

## SEO keywords

New Orleans building permits, NOLA permits data, New Orleans contractor leads, Louisiana construction leads, roofing leads New Orleans, New Orleans permit search export, building permit scraper, construction permit data API

---

## Support

- Actor page: https://apify.com/Turboextract/new-orleans-building-permits
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
