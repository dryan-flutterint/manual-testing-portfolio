# API Test Cases

## API-001: Retrieve Competition Engine documentation

**Status:** Not executed

**Request**

- Method: GET
- URL: https://api-live.euroleague.net/swagger/v3/swagger.json

**Steps**

1. Open your browser's developer tools and select the Network tab.
2. Open the URL above.
3. Select the request in the Network tab.
4. Check its status code and response.

**Expected result**

- The response status is 200.
- The response is valid JSON.
- The `info.title` value is `Competition Engine`.

**Actual result:** Not recorded.