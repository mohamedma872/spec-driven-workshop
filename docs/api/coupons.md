# Coupon service

The backend team has already built this service. The app talks to it through `CouponApi` in
`lib/src/coupons/coupon_api.dart`. While you practise, the app uses `FakeCouponApi`, which answers
the same way the real service does, so no server is needed.

## Validate a code

```mermaid
sequenceDiagram
  participant App
  participant Service as Coupon service
  App->>Service: validate(code, subtotal)
  alt the code is valid
    Service-->>App: Accepted: code, discount
  else expired, unknown or already used
    Service-->>App: Rejected: reason
  else no network or a server error
    Service--xApp: CouponNetworkException
  else no answer at all
    Note over App,Service: The service has no timeout.<br/>How long to wait is a question for your spec.
  end
```

`POST /v1/coupons/validate`

```json
{ "code": "SAVE10", "subtotal": 25300 }
```

`subtotal` is in halalas (SAR 253.00 = 25300).

| Answer | Body | In the app |
|---|---|---|
| 200 OK | `{ "code": "SAVE10", "discount": 2530 }` | `CouponAccepted(code, discount)` |
| 422 | `{ "error": "expired" }` | `CouponRejected(CouponRejectReason.expired)` |
| 422 | `{ "error": "unknown" }` | `CouponRejected(CouponRejectReason.unknown)` |
| 422 | `{ "error": "already_used" }` | `CouponRejected(CouponRejectReason.alreadyUsed)` |
| No network, 5xx | | throws `CouponNetworkException` |

- Codes are not case sensitive, and spaces before and after the code are ignored.
- The discount is never more than the subtotal.
- The service has no timeout of its own. The app decides how long to wait.

## Test codes

`FakeCouponApi` knows these codes. Each answer takes 0.7 seconds, except `SLOW`.

| Code | Answer |
|---|---|
| `SAVE10` | Accepted: 10% of the subtotal, at most SAR 50.00 |
| `WELCOME25` | Accepted: SAR 25.00 off |
| `EXPIRED15` | Rejected: expired |
| `USED20` | Rejected: already used |
| `OFFLINE` | Network failure |
| `SLOW` | Accepted (SAR 5.00 off), but only after 15 seconds |
| Anything else | Rejected: unknown |
