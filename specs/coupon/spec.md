# Apply a coupon at checkout

**Story SHOP-2, as it arrived:** *As a customer, I want to enter a coupon code at checkout, so that I pay less.
Acceptance criteria: the discount is applied to the order total.*

**Status:** Approved by the PO for the live demo.

## Goal
Customers pay less when they enter a valid coupon code at checkout, and always understand why a code did not work.

## Scope
- In: one coupon per order, on the checkout screen, for signed-in customers and guests.
- Out: stacking several coupons, coupons in the cart, automatic coupons.

## Requirements

### CPN-101 Coupon field
- When the customer opens checkout, the app shall show a "Coupon code" field with an Apply button.
- While the field is empty, the app shall disable Apply.
- Status: Confirmed

### CPN-102 Apply a valid coupon
- When the customer taps Apply with a valid code, the app shall show a discount line and the new total within 2 seconds.
- Status: Confirmed

### CPN-103 One coupon per order
- While a coupon is applied, the app shall hide the field and show the applied code with a Remove link.
- Status: Confirmed

### CPN-104 Expired coupon
- If the coupon has expired, then the app shall show "This coupon has expired" under the field and keep the old total.
- Status: Confirmed

### CPN-105 Unknown or used code
- If the code is unknown or already used, then the app shall show "This code is not valid" under the field and keep the old total.
- Status: Confirmed

### CPN-106 Network failure
- If the request fails or takes longer than 10 seconds, then the app shall show "Couldn't apply the coupon. Try again." and keep the typed code.
- Status: Confirmed

### CPN-107 Remove a coupon
- When the customer taps Remove, the app shall show the total without the discount and show the empty field again.
- Status: Confirmed

### CPN-108 Arabic and right-to-left
- Where the app language is Arabic, the app shall show the texts below and lay the field out right to left.
- Status: Confirmed

| Key | English | Arabic |
|---|---|---|
| field | Coupon code | رمز الكوبون |
| apply | Apply | تطبيق |
| remove | Remove | إزالة |
| expired | This coupon has expired | انتهت صلاحية هذا الكوبون |
| invalid | This code is not valid | هذا الرمز غير صالح |
| failed | Couldn't apply the coupon. Try again. | تعذّر تطبيق الكوبون. حاول مرة أخرى. |

### CPN-109 Analytics
- When a coupon is applied, the app shall send `coupon_applied` with `discount_amount`.
- When a coupon is rejected, the app shall send `coupon_rejected` with `reason` (`expired`, `invalid` or `network`).
- The app shall never send the coupon code itself.
- Status: Confirmed

## Open questions
| # | Question | Owner | Due |
|---|---|---|---|
| Q1 | Is the discount shown before or after VAT? | PO | before planning |
