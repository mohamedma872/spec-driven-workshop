# Apply a coupon at checkout

**Story SHOP-2, as it arrived:** *As a customer, I want to enter a coupon code at checkout, so that I pay less.
Acceptance criteria: the discount is applied to the order total.*

**Status:** Approved by the PO for the live demo, then updated with the 8 answers in [questions.md](questions.md)
(see "Changes after Clarify" at the end).

## Goal
Customers pay less when they enter a valid coupon code at checkout, and always understand why a code did not work.

## Scope
- In: one coupon per order, on the checkout screen, for signed-in customers and guests.
- Out: stacking several coupons, coupons in the cart, automatic coupons.

## Requirements

### CPN-101 Coupon field
- When the customer opens checkout, the app shall show a "Coupon code" field with an Apply button, above the subtotal.
- While the field is empty or holds only spaces, the app shall disable Apply.
- The field shall accept up to 20 characters.
- Status: Confirmed

### CPN-102 Apply a valid coupon
- When the customer taps Apply, the app shall send the code without spaces at either end.
- While the app waits for the answer, the app shall show a progress indicator on Apply and disable the field.
- When the service accepts the code, the app shall show a "Discount" line with the amount, and the new total.
- The total shall be subtotal − discount + delivery. Delivery is still decided by the subtotal before the discount (CHK-103).
- Status: Confirmed

### CPN-103 One coupon per order
- While a coupon is applied, the app shall hide the field and show "Coupon <CODE> applied" with a Remove link,
  where <CODE> is the code as the service returns it.
- Status: Confirmed

### CPN-104 Expired coupon
- If the coupon has expired, then the app shall show "This coupon has expired" under the field and keep the old total.
- Status: Confirmed

### CPN-105 Unknown or used code
- If the code is unknown or already used, then the app shall show "This code is not valid" under the field and keep the old total.
- Status: Confirmed

### CPN-106 Network failure
- If the request fails or gets no answer within 10 seconds, then the app shall show "Couldn't apply the coupon. Try again."
  under the field, keep the old total and keep the typed code.
- Status: Confirmed

### CPN-107 Remove a coupon
- When the customer taps Remove, the app shall show the total without the discount and show the empty field again.
- Status: Confirmed

### CPN-108 Arabic and right to left
- Where the app language is Arabic, the app shall show the texts below and lay the field out right to left.
- Status: Confirmed

### CPN-109 Analytics
- When a coupon is applied, the app shall send `coupon_applied` with `discount_amount`.
- When a coupon is rejected, the app shall send `coupon_rejected` with `reason` (`expired`, `invalid` or `network`).
- The app shall never send the coupon code itself.
- Status: Confirmed

### CPN-110 Clear the message when the code changes
- When the customer changes the code after an error, the app shall hide the error message.
- Status: Confirmed

## How the coupon field behaves
Every arrow is a requirement, so every arrow has a test.

```mermaid
stateDiagram-v2
  [*] --> Empty: opens checkout · CPN-101
  Empty --> Typed: types a code · CPN-101
  Typed --> Applying: taps Apply · CPN-102
  Applying --> Applied: valid · CPN-102, CPN-103
  Applying --> Error: expired · CPN-104<br/>unknown or used · CPN-105<br/>fails or 10 s · CPN-106
  Error --> Typed: changes the code · CPN-110
  Applied --> Empty: taps Remove · CPN-107
```

## Errors, empty and offline states
| Case | What the customer sees | Total | Field |
|---|---|---|---|
| Expired | This coupon has expired | Unchanged | Keeps the code |
| Unknown or already used | This code is not valid | Unchanged | Keeps the code |
| No network, server error, or no answer in 10 seconds | Couldn't apply the coupon. Try again. | Unchanged | Keeps the code |

## Texts (English and Arabic)
| Key | English | Arabic |
|---|---|---|
| couponField | Coupon code | رمز الكوبون |
| apply | Apply | تطبيق |
| remove | Remove | إزالة |
| discount | Discount | الخصم |
| couponApplied | Coupon {code} applied | تم تطبيق الكوبون {code} |
| couponExpired | This coupon has expired | انتهت صلاحية هذا الكوبون |
| couponInvalid | This code is not valid | هذا الرمز غير صالح |
| couponFailed | Couldn't apply the coupon. Try again. | تعذّر تطبيق الكوبون. حاول مرة أخرى. |

The discount amount is shown with a minus sign: "-SAR 25.00" in English, "-25.00 ر.س" in Arabic.

## Analytics
| Event | When | Fields |
|---|---|---|
| `coupon_applied` | The service accepted the code | `discount_amount` (SAR, number) |
| `coupon_rejected` | The code was not applied | `reason`: `expired`, `invalid` (unknown or already used) or `network` (failure or no answer in 10 seconds) |
| `order_placed` (CHK-104) | Place order tapped | `total` is the total after the discount |

## Open questions
None. The 8 questions and their answers are in [questions.md](questions.md).

## Changes after Clarify
- CPN-101: added where the field goes, spaces-only counts as empty, and the 20-character limit (Q7).
- CPN-102: removed "within 2 seconds". The app cannot control how fast the service answers; CPN-106 covers a slow answer.
  Added trimming (Q3), the waiting state (Q4) and the total formula (Q1, Q2).
- CPN-103: added the exact text (Q6).
- CPN-106: "takes longer than 10 seconds" became "gets no answer within 10 seconds", and keeps the old total.
- CPN-110: new (Q5).
- Texts: added `discount` and `couponApplied` (Q6).
