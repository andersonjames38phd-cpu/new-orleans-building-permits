// New Orleans Building Permits - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// Commercial projects worth $100,000 or more
const run = await client.actor('Turboextract/new-orleans-building-permits').call({
    "landUse": "commercial",
    "minConstructionValue": 100000,
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.permitType, item.contractor, item.constructionValue);
}
