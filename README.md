# Career Apply – GitHub Pages Starter

## Publish on GitHub
1. Download and extract this ZIP.
2. Create a GitHub repository named `career-apply`.
3. Upload `index.html` to the repository root.
4. Open Settings → Pages.
5. Under Build and deployment choose Deploy from a branch, branch `main`, folder `/ (root)`, then Save.
6. Wait for GitHub Pages to publish the site.

## Important limitations
This is a front-end demo. Demo applications are stored only in the visitor's browser localStorage. There is no secure admin login, shared database, document upload, employer verification, or real payment integration.

The ₹21 amount is illustrative and payment is disabled. Before collecting any recruitment fee, verify the vacancy and authority to recruit, applicable laws, payment-provider approval, clear fee purpose and refund policy. Do not use a personal QR as proof of payment. For live payments, implement a backend that creates orders and verifies provider signatures/webhooks. Never put payment secret keys in GitHub or browser code.


## Post-payment confirmation message
The demo confirmation screen includes: "Thank You for Applying! Your application has been received. You will be contacted soon by our team."
In production, display this confirmation only after the backend verifies the payment with the payment provider. The starter does not collect or verify payments.
