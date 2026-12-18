# REST API Design Guidance

Use these checks when designing, changing or reviewing resource-oriented HTTP APIs. Apply them to the
actual contract and risk. Other interface styles may need different conventions. Record justified
exceptions and preserve existing client contracts unless a change is approved.

## API-01 — Design around resources

- Intent: Give domain resources stable identities and use HTTP methods to express ordinary operations.
- Applicability: Resource-oriented HTTP endpoints.
- Required evidence: Map representative resources and operations to routes, such as
  `GET /orders/{order_id}` and `POST /orders`.
- Verification: Review the route inventory for action-heavy paths and consistent resource ownership.
- Exception: A domain operation without a natural resource model may use a documented POST endpoint.
  Model an operation as a resource when its lifecycle or status matters.

## API-02 — Make URLs predictable

- Intent: Use consistent collection names, identifier placement and multi-word path spelling.
- Applicability: Related routes in the same API.
- Required evidence: Record naming conventions and examples for collection, item and related-resource routes.
  Prefer plural collections and lowercase hyphenated path segments for a new API.
- Verification: Compare routes for the same concepts, including nested resources where ownership matters.
- Exception: Preserve established public routes or external contracts when renaming would break clients.

## API-03 — Respect HTTP method semantics

- Intent: Make method behavior and retry expectations explicit.
- Applicability: Every HTTP operation.
- Required evidence: Document inputs, effects and retry behavior. GET retrieves without requested state
  changes, POST creates or processes, PUT replaces the target representation, PATCH applies a partial
  modification, and DELETE removes the target association.
- Verification: Test method behavior, repeated requests and failure paths. GET is safe and idempotent.
  PUT and DELETE are idempotent in intended effect even if responses differ. POST and PATCH need an
  explicit retry decision. Apply the recipe's deduplication guidance where side effects warrant it.
- Exception: Document supported method and patch media types for the specific contract. Use conditional
  requests when needed to prevent lost updates.

## API-04 — Return meaningful status codes

- Intent: Let clients distinguish success, acceptance and failure using HTTP semantics.
- Applicability: All HTTP responses.
- Required evidence: Map outcomes to codes. Use 201 for creation, 202 for accepted asynchronous work
  and 204 for success without a response body. Distinguish malformed requests (400), missing or invalid
  authentication (401), forbidden access (403), missing resources (404), state conflicts (409),
  unprocessable content (422) and rate limiting (429) where applicable.
- Verification: Test representative successes and failures. Include a `WWW-Authenticate` challenge with
  401, and provide status tracking for asynchronous work where appropriate. Consider `Retry-After`
  for rate limits. For 201, identify the created resource with `Location` when appropriate.
- Exception: A successful retrieval may describe a failed business process. Apply the API's documented
  access-disclosure policy when choosing between 403 and 404.

## API-05 — Standardize errors

- Intent: Give clients stable machine-readable identifiers and useful, safe messages.
- Applicability: API error responses, including validation failures.
- Required evidence: Define one error contract. Prefer RFC 9457 Problem Details for a new HTTP API.
  Document problem types, status, messages and field-level details where relevant.
- Verification: Check content type, HTTP/body status agreement, stable identifiers and field locations
  across representative errors. Ensure responses exclude secrets and internal diagnostics.
- Exception: Retain a compatible existing error format when migration would break clients. Document
  any extensions, such as an `errors` array with JSON Pointers and per-field codes.

Example validation response using `application/problem+json` and API-defined extensions

```json
{
  "type": "https://api.example.com/problems/validation",
  "title": "Validation failed",
  "status": 422,
  "detail": "Correct the indicated fields.",
  "errors": [
    { "pointer": "/quantity", "code": "out_of_range", "detail": "Quantity must be positive." }
  ]
}
```

## API-06 — Use query parameters for collection options

- Intent: Keep paths focused on resource identity and make collection options discoverable.
- Applicability: Filtering, searching, sorting and pagination of collections.
- Required evidence: Document allowed query parameters, defaults and limits, such as
  `GET /orders?status=paid&sort=-created_at`. Avoid hidden mutations through query flags.
- Verification: Test defaults, invalid values, bounds and stable ordering where pagination depends on it.
- Exception: Query parameters may identify a resource when the domain or an existing contract requires
  it. Large or complex searches may use a documented POST processing endpoint.

## API-07 — Manage compatibility and versioning

- Intent: Protect clients when contracts evolve.
- Applicability: Changes to a published or shared API.
- Required evidence: Compare old and new request and response schemas, behavior and error semantics.
  Record the versioning decision, affected consumers and migration or deprecation plan for breaking changes.
  Define the support window, replacement contract and client migration steps before retiring a version.
  Use the established version mechanism, such as a major version in the path, when a new version is needed.
  Consider `Deprecation` and `Sunset` headers when communicating planned retirement.
- Verification: Run compatibility or contract tests against supported clients or schemas. Check changes
  such as a numeric price becoming an object for client impact.
- Exception: Compatible changes may not need a new version. Follow the existing version policy and
  assess strict clients before treating additive fields as safe.

## API-08 — Keep representations consistent

- Intent: Make payloads and collection behavior predictable across endpoints.
- Applicability: Related request and response representations.
- Required evidence: Record property naming, timestamps, null and missing values, pagination and error
  conventions. For a new API, `snake_case` JSON fields and UTC RFC 3339 timestamps are useful defaults.
  Choose and document page limits and continuation behavior. Consider cursors for changing collections
  and use a stable sort with a tie-breaker when needed.
- Verification: Compare schemas and test representative payloads and page boundaries across endpoints.
- Exception: Respect external or existing formats through documented adapters where needed. Use a
  different representation only when the domain requires it.

## Review record

- Story, API owner and contract location
- Applicable API-01 through API-08 checks and justified exceptions
- Route, schema, status, error and compatibility evidence
- Tests run, results, unresolved risks and migration decisions

## References

- [HTTP Semantics, RFC 9110](https://www.rfc-editor.org/rfc/rfc9110.html)
- [PATCH Method for HTTP, RFC 5789](https://www.rfc-editor.org/rfc/rfc5789.html)
- [Problem Details for HTTP APIs, RFC 9457](https://www.rfc-editor.org/rfc/rfc9457.html)
- [Additional HTTP Status Codes, RFC 6585](https://www.rfc-editor.org/rfc/rfc6585.html)
- [JSON Pointer, RFC 6901](https://www.rfc-editor.org/rfc/rfc6901.html)
- [Internet Timestamps, RFC 3339](https://www.rfc-editor.org/rfc/rfc3339.html)
- [Deprecation Header, RFC 9745](https://www.rfc-editor.org/rfc/rfc9745.html) and
  [Sunset Header, RFC 8594](https://www.rfc-editor.org/rfc/rfc8594.html) for supported deprecation signaling
- [Microsoft REST API design guidance](https://learn.microsoft.com/en-us/azure/architecture/best-practices/api-design)
