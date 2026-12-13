# Checkout

**Story SHOP-1, as it arrived:** *As a customer, I want to see my order summary at checkout, so that I know what I pay.
Acceptance criteria: show the items and the total.*

**Status:** Approved by the PO on 1 Dec 2026, after the 11 questions in [questions.md](questions.md).

## Goal
Customers see exactly what they will pay, in their own language, before they place the order.

## Scope
- **In:** the order lines, the delivery fee, the totals with VAT, placing the order, English and Arabic.
- **Out:** payment, addresses, editing the cart, delivery fees by city, coupons (a separate spec: `specs/coupon/`).

## Requirements

### CHK-101 Order lines
- When the customer opens checkout, the app shall show each cart line with its name, quantity and line total.
- The line total shall be the unit price times the quantity.
- Status: Confirmed

### CHK-102 Totals
- The app shall show the subtotal, the delivery fee and the total, where total = subtotal + delivery.
- The app shall show the VAT included in the total at 15%: total × 15 ÷ 115, rounded to the nearest halala.
- The app shall show every amount with a thousands separator and two decimals: "SAR 1,234.50" in English, "1,234.50 ر.س" in Arabic.
- Status: Confirmed

### CHK-103 Delivery fee
- While the subtotal is below SAR 200.00, the app shall charge SAR 15.00 for delivery.
- While the subtotal is SAR 200.00 or more, the app shall show delivery as "Free".
- Status: Confirmed

### CHK-104 Place order
- When the customer taps Place order, the app shall show "Order placed" and send `order_placed`.
- After the order is placed, the app shall disable Place order, so one tap places one order.
- Status: Confirmed

### CHK-105 Arabic and right to left
- Where the app language is Arabic, the app shall show the texts below and lay the screen out right to left.
- When the customer taps the language button, the app shall switch between English and Arabic.
- Status: Confirmed

## How the screen behaves
Every arrow is a requirement, so every arrow has a test.

```mermaid
stateDiagram-v2
  direction LR
  [*] --> Reviewing: opens checkout<br/>CHK-101, CHK-102, CHK-103
  Reviewing --> Reviewing: taps the language button<br/>CHK-105
  Reviewing --> Placed: taps Place order<br/>CHK-104
  Placed --> Placed: Place order is disabled<br/>CHK-104
```

## Errors, empty and offline states
None in this version. Checkout always opens with items in the cart, and placing an order does not call a server yet
(payment and the order API are out of scope).

## Texts (English and Arabic)
| Key | English | Arabic |
|---|---|---|
| checkoutTitle | Checkout | إتمام الشراء |
| orderSummary | Order summary | ملخص الطلب |
| quantity | Qty | الكمية |
| subtotal | Subtotal | المجموع الفرعي |
| delivery | Delivery | التوصيل |
| free | Free | مجاني |
| total | Total | الإجمالي |
| vatIncluded | Includes VAT (15%) | شامل ضريبة القيمة المضافة (15%) |
| placeOrder | Place order | تأكيد الطلب |
| orderPlaced | Order placed | تم تأكيد الطلب |
| otherLanguage | العربية (on the English screen) | English (on the Arabic screen) |

## Analytics
| Event | When | Fields |
|---|---|---|
| `order_placed` | Place order tapped | `total` (SAR, number), `item_count` (pieces, not lines) |

## Open questions
None. All 11 are answered in [questions.md](questions.md).
