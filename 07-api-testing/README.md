# EuroLeague API Tests

A Postman collection for practising API testing with EuroLeague game data.

These API checks are separate from the 20 manual website scenarios in the
[test strategy](../01-test-strategy/test-strategy.md#core-website-scenarios).

## Run the tests

1. Open Postman and select **Import**.
2. Select `EuroLeague API Tests.postman_collection.json`.
3. Open **Valid Games 24_25** and click **Send**.
4. Check **Test Results** in the response area.

The tests check the HTTP status, that games are returned, and that each
game belongs to the requested season and round.

## Notes

The theory behind these checks is in
[Core Areas of API Testing](../TESTING-FRAMEWORK/core-areas-of-api-testing.md),
with a template for each area in
[API Test Templates](../TESTING-FRAMEWORK/api-test-templates.md).

This is an independent learning project. The endpoint and response may
change; the checks are based on observed behaviour, not an official contract.