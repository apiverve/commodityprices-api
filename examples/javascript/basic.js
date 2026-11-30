/**
 * Commodity Prices API - Basic Usage Example
 *
 * This example demonstrates the basic usage of the Commodity Prices API.
 * API Documentation: https://docs.apiverve.com/ref/commodityprices
 */

const API_KEY = process.env.APIVERVE_API_KEY || 'YOUR_API_KEY_HERE';
const API_URL = 'https://api.apiverve.com/v1/commodityprices';

/**
 * Make a GET request to the Commodity Prices API
 */
async function callCommodityPricesAPI() {
  try {
    // Query parameters
    const params &#x3D; new URLSearchParams({
            commodity: &#x27;copper&#x27;,
            group: &#x27;base_metals&#x27;,
            unit: &#x27;lb&#x27;
        });

    const response = await fetch(`${API_URL}?${params}`, {
      method: 'GET',
      headers: {
        'x-api-key': API_KEY
      }
    });

    // Check if response is successful
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }

    const data = await response.json();

    // Check API response status
    if (data.status === 'ok') {
      console.log('✓ Success!');
      console.log('Response data:', data.data);
      return data.data;
    } else {
      console.error('✗ API Error:', data.error || 'Unknown error');
      return null;
    }

  } catch (error) {
    console.error('✗ Request failed:', error.message);
    return null;
  }
}

// Run the example
callCommodityPricesAPI()
  .then(result => {
    if (result) {
      console.log('\n📊 Final Result:');
      console.log(JSON.stringify(result, null, 2));
    }
  });
