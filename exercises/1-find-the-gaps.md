# Exercise 1 · Find the gaps

![You are here: step 2, Clarify](../docs/images/step-2-clarify.svg)

**In pairs, 15 minutes.** The facilitator plays the product owner: ask them anything.

> **Apply a coupon at checkout**
>
> As a customer, I want to enter a coupon code at checkout, so that I pay less.
>
> *Acceptance criteria:* The discount is applied to the order total.

It looks complete, but it is not. List every question you would need answered before anyone builds it.

## Look in the same five places

```mermaid
mindmap
  root((Coupon story))
    Happy path
      ?
    Errors
      ?
    Texts in English and Arabic
      ?
    Data: money, VAT, delivery
      ?
    Analytics
      ?
```

## Steps

1. Run the app (`flutter run -d chrome`) and look at the checkout screen. Where would the coupon go?
2. Skim the finished example, [`specs/checkout/questions.md`](../specs/checkout/questions.md): its 11 questions show the kind of gaps to look for.
3. Read the coupon service, [`docs/api/coupons.md`](../docs/api/coupons.md). What does it say that the story does not?
4. Copy the template and write your questions in it. Aim for **15 or more**:

   ```sh
   cp handouts/questions-template.md specs/coupon/questions.md
   ```

5. Ask the product owner, and write each answer next to its question.

Some questions to start you off: *One coupon, or several? Expired, or already used? Before or after VAT?
The exact Arabic message? Guests too? What if the network fails?*

---
Next: [Exercise 2 · Write the spec →](2-write-the-spec.md)
