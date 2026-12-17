# Release checks

## IDs
- DEV-001 shared environment and Git (M0). DEP-001 staging pipeline and rollback (M2).
- W01–W08 website checks below. B01, B02 ebooks, T01, T02 paid n8n templates, F01 free checklist.
- A01 enquiry capture, A02 acknowledgement and owner alert, A03 reminders and daily summary (M4).
- A04 order record and test payment, A05 fulfillment and download links, A06 receipt email and sale alert (M5).
- PAY-001 Razorpay checkout and live payment checks (P1).

## Checks
- W01 homepage. Test paths to products and booking at 375 and 1440 pixels and by keyboard.
- W02 catalog. B01 AI for Small Business Owners, B02 25 Business Tasks You Can Automate, T01 enquiry to Sheets, T02 follow-up summary. Test totals and empty cart.
- W03 services. Submit a synthetic enquiry twice. One lead and one alert.
- W04 savings. Two hours × 25 days × 70% × ₹500 gives 35 hours and ₹17,500. Test zero and invalid input.
- W05 free checklist. Deliver only to a test inbox. Keep marketing opt-in separate.
- W06 trust. Review contact, policies, metadata, sitemap and accessibility.
- W07 checkout. Server sets amounts. M5 uses the test payment step; P1 verifies Razorpay identity and amount. Duplicate events cannot duplicate grants.
- W08 recovery. Retry failed delivery without charging again. Test previous image and isolated restore.
- W09 traceability. An error page shows a reference ID that matches a server log line. /api/health shows the running commit. A bug can be traced from report to cause commit and fix commit.
