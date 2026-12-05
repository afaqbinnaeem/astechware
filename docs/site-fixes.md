# Case studies site fixes

Dec 5, 2026. Fix list for astechware.com/case-studies.

Rules:

- Use only facts already on the page or written here. Missing numbers, quotes, or results stay as a code comment for Ahmad, never as made-up page copy.
- Client projects stay in the past or present tense. Workflow examples stay hypothetical (we’d, would, could) and say they use sample data.
- Keep these anchor IDs: procore-sage-mismatch, change-order-pay-application, room-or-video-visit, outside-server, closings-report, customer-priced-order, members-slipping.

## Fix 3 card titles

Client projects. Featured rows are marked featured.

1. Construction · Las Vegas general contractor. How one contractor keeps three companies’ subcontract bills in the right QuickBooks. Estimates, subcontracts, bills and payments from one login, each company syncing to its own QuickBooks. Construction. Featured. slug construction-management-platform
2. Waste hauling · Shoreline Waste. From a rental checkout to a photo-verified pickup and monthly bill. Rental bookings set the pickups, drivers capture GPS-verified photos, and invoices go out monthly. Logistics & field service. Featured. slug shoreline-waste-logistics
3. HVAC · Red Dragon HVAC. How an HVAC technician’s text becomes a manager-approved Google post. A texted job photo becomes a drafted post, and a manager approves it before it publishes. Logistics & field service. slug red-dragon-hvac
4. Legal · Serva Legal. How Serva turns a law firm’s email into a signed affidavit and invoice. Intake, GPS proof, reviewed server notes, affidavits signed in its own tool, and invoicing in one platform. Legal. Featured. slug serva-legal-process-serving
5. Real estate · InstaShowing. Which offer did the seller see and sign? Showings, offer versions and signatures kept on the listing, with every view of an offer logged. Real estate. Featured. slug instashowing-real-estate
6. Real estate · Deal analyzer. From a property address to an offer price an investor can check. Comps, the numbers and the reasoning behind the offer price, side by side. Real estate. slug ai-deal-analyzer
7. Real estate payments · Vestra. How one rent payment gets split between the owner, reserves and fees. Each payment split between owner, maintenance reserve and platform fee as it’s paid, with the ledger entries recorded automatically. Real estate. slug vestra-payments
8. Healthcare · Private clinic group. How a private clinic books visits and keeps unsigned notes out of the chart. Appointments sync as bookings change. Draft visit notes reach the chart after provider approval. Healthcare. Featured. slug private-clinic-booking-scribe
9. Distribution · Restaurant Resource. How buyers find the right equipment part while supplier stock keeps changing. Part numbers with punctuation and typos found in under a second, with stock updated from supplier feeds. More industries. slug restaurant-resource-rescue
10. Fitness · ATP Pilates. How ATP members book a class and keep practicing between visits. A member app for booking and guided practice, and a studio dashboard staff control. More industries. slug atp-pilates-platform
11. Recreation · GolfPay360. When two golfers try to book the same 7 a.m. tee time. Tee-time booking and payment that commits one booking under peak traffic, never two. More industries. slug golfpay360-tee-time-booking
12. Fintech · Zofi Cash. From earned wages to an advance payroll can settle. Real-time wage accrual, advances, and repayment through payroll deductions. More industries. slug zofi-cash-fintech
13. Software · Word of Mouth. How Word of Mouth moved a live marketplace off legacy PHP in stages. Old and new systems ran side by side, with routing that could send traffic back. More industries. slug word-of-mouth-modernization
14. Marketing · EventVesta. From one event brief to an approved calendar of posts and ads. Drafted posts and ad copy for each event, edited and approved before anything runs. More industries. slug eventvesta-ai-marketing

Workflow examples.

15. Related · Construction. A Procore change mapped to the wrong Sage company. How we’d catch it before anything posts to Sage. Construction. construction-management-platform#procore-sage-mismatch
16. Related · Construction. An approved change order missing from the pay application. How we’d put earned change-order work on the next pay application, with retainage shown. Construction. construction-management-platform#change-order-pay-application
17. Workflow · Construction. The buyer changed the shower after trade orders went out. How we’d revise each trade’s order and hold the invoice that still bills the old tub. Construction. option-change-after-orders
18. Workflow · 3PL & fulfillment. The shipper ordered 10 cases. The warehouse would have picked 10 pieces. How we’d hold the order until the case size is confirmed, then send 120 pieces to pick. Logistics & field service. shipper-order-to-pick
19. Workflow · Freight. A delivered load that can’t be billed yet. How we’d tie the linehaul and the detention charge to their own documents and approvals. Logistics & field service. freight-load-billing
20. Workflow · Waste hauling. Where the $48 overweight charge came from. How we’d tie each tonnage and rental-day charge to its scale ticket and photos. Logistics & field service. rolloff-weight-charge
21. Workflow · HVAC. The homeowner booked by phone. Why is the branch still calling? How we’d link a web inquiry to the job booked by phone. Logistics & field service. hvac-inquiry-ownership
22. Workflow · Home services. One brand closed 106 jobs. Which 100 belong in the group report? How we’d keep each brand’s own count while the group reports one definition. Logistics & field service. acquired-brands-job-counts
23. Workflow · Personal injury. Three months of records came back. Why can’t the demand go out? How we’d track “received” and “complete” separately, so a partial packet can’t slip through. Legal. medical-records-completeness
24. Related · Legal. The attempt was logged offline. Which time goes into review? How we’d keep the reported attempt time beside the time the record arrived. Legal. serva-legal-process-serving#outside-server
25. Related · Real estate. The contract is signed. Does it belong in Monday’s closings total? How we’d show which event moved the closings forecast. Real estate. instashowing-real-estate#closings-report
26. Related · Healthcare. The provider is free. Is the room? How we’d check provider, room and video rules before a time is offered. Healthcare. private-clinic-booking-scribe#room-or-video-visit
27. Related · Distribution. An emailed order in the customer’s own part numbers. How we’d match each line to the catalog and price it at the account’s contract price. More industries. restaurant-resource-rescue#customer-priced-order
28. Related · Fitness. Attendance dropped. Is the member still practicing at home? How we’d put between-class practice next to attendance before anyone follows up. More industries. atp-pilates-platform#members-slipping
29. Workflow · Recreation. Why an active member landed on the win-back list. How we’d check activity across clubs before a win-back message goes out. More industries. multi-club-member-activity

## Fix 4 sample tables

Table A, #procore-sage-mismatch, after the first paragraph. Caption Sample record.

| What accounting would check | Sample record |
| Approved change | Commitment change order, $12,400 |
| Expected company | Company A, from the controller-approved project-to-company mapping |
| Company the export would post to | Company B |
| Decision | Held before posting. A reviewer checks the job and commitment, corrects the mapping and reruns the check. |
| After the correction | Ready for the existing accounting acceptance and export to Sage |

Line under it: Checking the amount alone would pass this change. Checking which company owns the commitment catches it.

Table B, #change-order-pay-application, after the first paragraph.

| Draft owner pay application, this change order | Amount |
| Change-order work earned through the cutoff | $8,600 |
| Previously billed against this change | $0 |
| Retainage held this period (10%) | $860 |
| Requested this period | $7,740 |

Line under it: The controller could open the signed change order before including the line, and the $860 would stay visible as owner-held retainage until release.

Table C, roll-off page, after the rental-days paragraph.

| Charge | How it’s worked out | Evidence | Amount |
| Weight over allowance | 2.60 t on the ticket − 2.00 t included = 0.60 t × $80 | Scale ticket image | $48.00 |
| Extra rental days | Dropped the 3rd, swapped the 14th: 11 days − 7 included = 4 × $10 | Drop and swap photos | $40.00 |

Table D, freight page, after the detention paragraph.

| Load L-20419 | Amount | Evidence | Status |
| Linehaul | $2,150.00 | Rate confirmation, signed delivery receipt | Ready to bill |
| Detention, 2 hours | $120.00 | Arrival and departure times, broker notified | Waiting for broker approval |

Table E, home-services page, after the Brand A paragraph.

| Brand A, reporting week | Jobs |
| Closed jobs (Brand A’s own count) | 106 |
| No-charge callbacks, shown on their own line | 6 |
| Meet the agreed revenue-job definition (group report) | 100 |

Table F, #customer-priced-order, after the emailed-order paragraph.

| One line of the emailed order | Sample value |
| Customer’s part number | KIT-14 |
| Matched by | The account’s saved part-number list |
| Catalog item | RR-55231 · Door gasket, 20 × 26 in |
| Pack size | 1 each |
| Price for this account | $38.40 contract price (list $46.00) |
| Stock | 12 available · supplier update today, 08:42 |

Table G, #closings-report, after the first paragraph.

| Transaction | Expected close | Revised close | Closing evidence | In Monday’s closed total? |
| 418 Birch Ln (sample) | Fri, Dec 4 | Fri, Dec 11 | Not yet recorded | No, still under contract |

Table H, #room-or-video-visit, after the first paragraph.

| 40-minute consult | Provider | Equipped room | Offered on web and phone? |
| Tue 9:00 | Free | Booked until 9:30 | No |
| Tue 10:00 | Free | Free, preparation done by 9:50 | Yes |

## Fix 5 wording

3PL sentence becomes: This worked example describes how we’d map a shipper’s sample order into warehouse pick instructions; the files and figures are illustrative.

Keep the Restaurant Resource link and “order mapping, EDI, stock advice and billing would be new work”.

Multi-club sentence becomes: We’d bring club activity into a shared member view, using sample club-management and CRM records in this example.

Related headings:

- Clinic: The provider is free. Is the room?
- Serva: The attempt was logged offline. Which time goes into review?
- InstaShowing: The contract is signed. Does it belong in Monday’s closings total?
- Restaurant Resource: An emailed order in the customer’s own part numbers
- ATP: Attendance dropped. Is the member still practicing at home?
- Both construction headings stay.

Also on this page starts: A related workflow example on sample data, separate from this client’s build:

Freight subheading: When the receivables are factored

## Fix 6 claims and invitations

- Junior team members produce senior quality underwriting output from day one → Every analysis shows its comps and assumptions, so a senior reviewer can check a junior analyst’s work quickly.
- In emerging markets, 70% of the workforce faces high interest predatory lending between pay cycles. → In many emerging markets, hourly workers turn to high-interest lenders between pay cycles.
- Zero manual HR work across the advance to repayment lifecycle. → Advances are repaid through payroll deductions, without HR handling each one by hand.
- After the payroll-repayment paragraph on Zofi: If a payout fails or a timesheet is corrected, the employer’s admin resolves it in the dashboard.
- Instant payouts rather than 3 to 5 day ACH waits. → Instant payouts to eligible accounts, instead of a 3 to 5 day ACH wait.
- Vestra phrase starting “Zero manual” → Each payout ties back to the ledger entries that produced it.
- GolfPay360 In short: More than 70% of bookings now come through web and app.
- GolfPay360 Results: Higher digital adoption: more than 70% of bookings now come through web and app.
- Post calendars and ad drafts in minutes instead of days. → A drafted post calendar and ad copy from one event brief, edited and approved before anything runs.
- Heading Modernizing a legacy platform without downtime → Moving a live marketplace off legacy PHP in stages
- InstaShowing In short Faster offer to contract cycles. → Every offer version and signature kept on the listing, with each view logged.
- Remove “, which shortens the time from offer to contract, ” from the InstaShowing what-changed sentence.
- your system is not court grade → your system isn’t ready for a court challenge

Closing invitations:

- GolfPay360: Bring your busiest tee-time release. We’ll trace what happens when two golfers reach the same slot.
- Deal analyzer: Bring one deal you passed on. We’ll trace which comps and assumptions set the price.
- Vestra: Bring one payment your team still splits by hand. We’ll follow it from the charge to each payout.
- Zofi: Bring one pay cycle and your payroll export. We’ll work through how an advance would be repaid.
- Word of Mouth: Bring the part of your platform nobody wants to touch. We’ll plan how it could move without a big-bang cutover.
- EventVesta: Bring one upcoming event. We’ll map how its posts and ads would go from brief to approval.

## Fix 7 Shoreline and Red Dragon

Shoreline heading: How Shoreline Waste turns a rental checkout into a photo-verified pickup and a monthly bill

Label: Client project, Shoreline Waste, United States

In short problem: Routes came from static sheets, a missed-pickup claim had no photo to check, and service had to follow vacation-rental bookings.

In short built: Route planning, an iOS driver app with GPS-verified photos, booking sync with Airbnb, Vrbo and Hostaway, a customer portal, messaging and monthly invoicing.

In short result: A pickup can be traced from the booking that created it, to the photo that proves it, to the invoice that bills it.

Opening: Shoreline Waste hauls trash for homes and vacation rentals, and for a rental the right pickup day depends on when guests check out. Before the platform, routes came from static sheets, fuel use wasn’t monitored, and when a customer said a bin had been missed, the office had no photo to check. Without proof, a claim tends to turn into a refund.

From a booking to a pickup: A booking in Hostaway, Airbnb, Vrbo or any calendar link becomes a service request on its own. Pickup is the first trash day after checkout, plus every trash day during a longer stay. A cancellation comes off the schedule automatically, and in-season weekly service overrides both.

Dispatch plans routes in the operator app, and drivers are assigned to routes based on who is available. The driver follows turn-by-turn directions in the iOS app. At the stop, photo capture only opens once GPS places the driver inside the customer’s service area, so the photo shows where the work happened. Redo stops and on-call stops added mid-route reach the driver straight away, and the app is designed to keep working offline.

From the photo to the bill: Customers see their properties, service months and trash days in a portal, request changes for an admin to approve, and get photo updates. SMS and portal chat land in one inbox, with one conversation per property. Monthly invoices charge the saved card and send reminders, unpaid accounts pause and resume on their own, and pricing is set per town. A completed stop can trigger billing, so dispatch, finance and support work from the same record.

The platform also runs more than one hauling company: each connects its own Stripe account and gets its own business phone number. Drivers are paid per route, with scheduling against available routes, earnings, cashouts and a monthly bonus.

Why we built it this way: A route says where a truck should go. A geofenced photo says where it went. An invoice says what the customer owes. Keeping all three on the same stop lets the office answer a missed-pickup claim with evidence instead of a refund.

What changed: Routes are generated instead of planned by hand, every completed stop carries a GPS-verified photo, and rental bookings set the pickup schedule without anyone retyping them. Shoreline reports less wasted fuel and fewer missed-pickup disputes since routes and photo proof moved onto the platform.

Closing: Bring one missed-pickup claim. We’ll trace what your office could show the customer.

Red Dragon heading: How a Red Dragon HVAC technician’s text becomes a manager-approved Google post

Label: Client project, Red Dragon HVAC, United States

In short problem: Technicians finished good work every day, but posting it took steps nobody had time for, so the company’s local profiles went stale.

In short built: A pipeline that turns a texted job photo into a drafted Google Business Profile and Facebook post, published only after a manager approves it.

In short result: Technicians post by sending a text: no app, no login, no caption writing.

Opening: Red Dragon HVAC’s technicians finish installs and repairs every day. Photos of that work are the proof a homeowner looks for on Google, but writing a caption and posting it from the field rarely happened. The company wanted something field staff would actually use, and it wanted management in control of what went out under its name.

From a text to a post: A technician texts a job photo to the company’s number. The system strips the photo’s metadata, keeps the location for a local caption, and identifies the equipment in the shot, for example a Carrier Infinity furnace, so the caption is technically accurate. It drafts a post for Google Business Profile and Facebook or Instagram. A manager reviews each draft in a dashboard and approves it or stops it before anything publishes.

Why we built it this way: A technician’s time belongs on the job, so the only step we asked of them was the text they already know how to send. A post goes out under the company’s name, so a manager approves every one. Keeping those two roles apart is why the workflow gets used and why management trusts what publishes.

What changed: Job photos reach the company’s Google and Facebook profiles as approved posts, without technicians installing an app or writing a word. Red Dragon reports higher local search rankings and more leads since the posts started going out.

Closing: Bring a week of your technicians’ job photos. We’ll talk through what each could become as a post your manager approves.

## Fix 8 addresses

- /case-studies/medical-voice-ai → /case-studies/private-clinic-booking-scribe
- /case-studies/flss-legal-process-serving → /case-studies/serva-legal-process-serving
- /case-studies/golfpay360-saas → /case-studies/golfpay360-tee-time-booking

Old addresses 301. Anchors carry over in the browser.

## Fix 9 rollout notes

Construction: We launched estimating and subcontracts first, then invoices, payments and the QuickBooks sync. The owner approved each stage, and the estimator tested estimates on live bids. Before switching over, we ran a month of real subcontractor bills through the platform alongside the existing QuickBooks process and checked that each one landed in the right company with the right numbering. AP reviews bills that exceed the contract balance. If a sub’s insurance expires, payment stays on hold until current coverage is recorded. Our team handles fixes and changes.

Shoreline Waste: We launched route planning and the iOS driver app on a first set of routes, then added the customer portal, booking sync and invoicing. Zach, Shoreline’s founder, signed off each stage, and drivers tested the app on real routes. For two weeks the generated routes ran alongside the old route sheets while we compared stop order, completion photos and missed stops. Now drivers flag blocked bins and missed stops in the app, the office handles them from the shared inbox, and our team handles fixes and changes.

Serva Legal: We launched email intake and case records first, then dispatch, affidavits, signing and invoicing. Serva’s office checked each draft case against the original instruction. For two weeks, real instructions ran through both the platform and the old Google Sheets and Apps Script setup, and the affidavits and invoices were compared line by line. Now every server note passes through the office’s approval queue before it reaches an affidavit, and our team handles fixes and changes.

InstaShowing: We launched showing scheduling and seller approvals first, then the offer ledger and signatures. InstaShowing’s team tested the workflow on real listings, checking that every showing, offer version and signature was recorded in the right order. Scheduling conflicts and offer questions are now handled by the team inside the platform, and our team handles fixes and changes.

Private clinic: We launched online and phone booking synced with athenahealth first, then the scribe with a first group of providers. The clinic’s leadership approved each stage, and providers tested the scribe on real visits, reviewing every draft against their own judgment before signing. We watched the booking sync for errors before each new location went live. Today providers correct anything flagged “VERIFY” before approving a note, the front desk handles booking issues, and our team monitors the athenahealth connection.

Proof screenshots stay empty until each client’s written OK. The clinic page has no screenshot slot.
