# Laundry Platform PRD

## Document Control

- Product: `Laundry Platform`
- Platforms: `Flutter iOS`, `Flutter Android`, `Flutter tablet/web for staff and admin surfaces`
- Status: `Draft v1`
- Date: `2026-03-31`
- Owner: `Product + Engineering`

## 1. Product Summary

Laundry Platform is a premium, on-demand laundry and garment-care application built with Flutter. It combines a customer-facing mobile experience with operational intelligence for warehouse teams, drivers, and corporate accounts.

The product is not only a pickup-and-delivery app. It is a full service orchestration system that handles scheduling, garment tracking, quality control, pricing, subscriptions, sustainability reporting, and operational analytics.

## 2. Vision

Create the most trustworthy, modern, and operationally intelligent laundry experience in the market by making every order transparent, predictable, and premium from pickup request to final delivery.

## 3. Problem Statement

Traditional laundry services are fragmented and low-visibility:

- customers struggle to schedule reliably and cannot see what is happening to their items
- special care instructions are often lost between pickup and cleaning
- businesses lack structured subscription, bulk, and corporate workflows
- operations teams have weak garment traceability and poor quality analytics
- sustainability claims are hard to prove without measurable data

## 4. Product Goals

- Deliver a polished, premium consumer experience with fast order placement and transparent tracking
- Reduce operational mistakes through RFID-based garment visibility and structured workflow states
- Increase retention through subscriptions, express options, and service personalization
- Unlock B2B growth through corporate account management and bulk ordering
- Build measurable sustainability reporting through detergent choices, water optimization, and eco dashboards

## 5. Non-Goals For Initial Release

- Marketplace aggregation of third-party laundries
- Social or referral-first growth mechanics
- Full ERP replacement for enterprise laundry chains
- International tax and compliance handling on day one

## 6. Target Users

### 6.1 Consumer Segments

- Busy professionals who want reliable pickup and delivery
- Families with recurring weekly laundry needs
- Premium garment owners who need special care confidence
- Eco-conscious customers who want sustainable options

### 6.2 Business Segments

- Small offices with recurring linen or uniform needs
- Hotels, salons, gyms, and restaurants with repeat volume
- Corporate admins who need centralized billing and usage reporting

### 6.3 Internal Users

- Drivers handling pickup and delivery
- Store or warehouse operators handling intake, sorting, and quality checks
- Operations managers monitoring throughput, maintenance, and sustainability performance

## 7. Product Principles

- Trust first: every garment, status change, and exception must be visible
- Premium simplicity: high-end experience without visual clutter
- Operational truth: customer-facing states must reflect real operational events
- Role-aware design: customers, drivers, operators, and corporate admins need different surfaces
- Measurable sustainability: eco claims must be backed by trackable metrics

## 8. Product Scope

The platform will support three product surfaces from a shared Flutter ecosystem:

- Customer app: booking, tracking, plans, payments, support, and account management
- Operations app: intake, tagging, sorting, inspection, dispatch, and POS support
- Admin and corporate workspace: account management, analytics, inventory, pricing, and sustainability dashboards

The preferred delivery model is a shared domain architecture with adaptive layouts:

- mobile-first layouts for customers and drivers
- tablet layouts for in-store and warehouse operations
- desktop/web layouts for admin analytics and corporate controls

## 9. Core User Flows

### 9.1 Customer Flow

1. User opens the app and sees next available pickup window, active plan, and recent order status.
2. User schedules pickup and delivery dates with preferred time windows.
3. User selects service type and optional express handling.
4. User adds special care instructions, eco detergent preference, insurance, and item notes.
5. Order is confirmed with live tracking from pickup to processing to delivery.
6. User receives quality inspection photos and status updates during processing.
7. Order is delivered and the user can rate service, reorder, or convert to subscription.

### 9.2 Operations Flow

1. Operator receives incoming order manifest.
2. Garments are tagged using RFID and entered into inventory.
3. AI stain detection and manual quality review identify treatment needs.
4. Automated sorting routes items by fabric, care type, and service priority.
5. Inspection photos are captured before and after treatment.
6. Dispatch status is updated in real time and exposed to customers.
7. Exceptions, lost-item claims, and insurance events are logged with full traceability.

### 9.3 Corporate Flow

1. Corporate admin creates account, team structure, and billing setup.
2. Admin schedules recurring pickups for one or more locations.
3. Usage, service mix, discounts, and sustainability metrics are visible in dashboards.
4. Finance teams access invoices, account health, and plan utilization.

## 10. Functional Requirements

### 10.1 Standard Features

#### 1. Pickup and delivery scheduling

- Users can select pickup and delivery dates with available time slots.
- Slot availability must be capacity-aware by location.
- Users can reschedule before a configurable cutoff time.
- Address book and saved instructions must speed up repeat bookings.

#### 2. Service type selection

- Support wash and fold, dry cleaning, ironing, sneaker care, bedding, delicate care, and custom service categories.
- Service selection must affect pricing, turnaround time, and eligibility for express service.

#### 3. Special care instructions

- Users can attach notes at order level and item level.
- Instructions must remain visible to operations staff throughout intake, cleaning, and QC.
- Photos can be attached for high-value or delicate items.

#### 4. Real-time order tracking

- Show a timeline with order states such as scheduled, picked up, received, sorting, cleaning, inspection, out for delivery, and completed.
- Tracking updates must be event-driven and near real time.
- Estimated completion and delivery windows must update dynamically.

#### 5. Quality inspection photos

- Capture before and after images for flagged or premium items.
- Photos must be accessible to customers and operators.
- Photos become part of claim resolution and service quality history.

#### 6. Express service option

- Users can upgrade qualifying orders to express turnaround.
- Express pricing and cutoff windows must be transparent before checkout.
- Operational rules must prevent overbooking beyond available express capacity.

#### 7. Subscription plans

- Offer monthly and annual plans with quotas, perks, pricing, and rollover rules.
- Plans can target individuals, families, and corporate teams.
- Plan renewal, upgrade, pause, and cancellation flows must be self-serve.

#### 8. Eco-friendly detergent option

- Users can opt into eco detergent per order or as an account default.
- The app must explain the benefit clearly and reflect the choice in order processing.
- Sustainability reporting should aggregate eco-option adoption.

#### 9. Bulk order discounts

- Discount rules apply automatically based on volume, service type, and plan tier.
- Pricing breakdown must be visible before confirmation.
- Business accounts can have contract-specific pricing.

#### 10. Lost item insurance

- Users can add optional coverage during checkout or via premium plans.
- Coverage rules, claim windows, exclusions, and payout limits must be explicit.
- Claim initiation should attach order history, RFID logs, and inspection photos automatically.

### 10.2 Advanced Features

#### 1. RFID garment tracking

- Every tagged garment receives a unique traceable identity.
- RFID events update garment location, process stage, and exception history.
- Search must support order ID, garment ID, and customer ID.

#### 2. Smart inventory management

- Maintain visibility of garments across pickup, intake, cleaning, QC, packing, and delivery.
- Flag stuck items, mismatched counts, and unresolved exceptions.
- Support warehouse-level and rack-level lookup for operations staff.

#### 3. AI stain detection

- Use image-based analysis to classify likely stain types and treatment urgency.
- AI output must remain operator-assistive, not fully autonomous.
- Predictions should feed treatment suggestions and QC prioritization.

#### 4. Automated sorting system

- Orders and garments are routed by service, fabric, care profile, priority, and machine compatibility.
- Sorting rules must be configurable and observable by operations managers.

#### 5. Predictive maintenance alerts

- Monitor machine usage, cycle counts, anomaly patterns, and downtime risk.
- Notify operations managers before likely washer, dryer, conveyor, or tagging-device failures.

#### 6. Water usage optimization

- Track estimated water use by machine, order type, and processing batch.
- Recommend optimized batch planning and wash settings to reduce water consumption.

#### 7. Corporate account management

- Support multi-location accounts, centralized billing, user roles, and contract pricing.
- Admins can view order history, account usage, SLA compliance, and plan consumption.

#### 8. Mobile POS integration

- Staff can create walk-in orders, collect payment, print receipts, and link customers to existing accounts.
- POS must sync with central inventory and order systems in real time or via reliable offline queue.

#### 9. Quality control analytics

- Track rewash rate, damaged-item rate, claim rate, turnaround SLA, and operator QC trends.
- Dashboards must support filters by location, service type, operator, and time period.

#### 10. Sustainable operations dashboard

- Display water savings, eco-detergent adoption, express-to-standard mix, repeat delivery efficiency, and carbon-impact proxy metrics.
- Dashboards must support internal operations views and simplified customer-facing summaries.

## 11. Release Strategy

### Phase 1: Premium Consumer MVP

- Pickup and delivery scheduling
- Service type selection
- Special care instructions
- Real-time order tracking
- Quality inspection photos
- Express service option
- Subscription plans
- Eco-friendly detergent option
- Basic bulk discount logic
- Basic lost-item insurance flow

### Phase 2: Operational Intelligence

- RFID garment tracking
- Smart inventory management
- Mobile POS integration
- Quality control analytics
- Corporate account management baseline

### Phase 3: Automation and Sustainability

- AI stain detection
- Automated sorting system integrations
- Predictive maintenance alerts
- Water usage optimization
- Sustainable operations dashboard
- Advanced corporate reporting

## 12. UX and UI Direction

### 12.1 Visual Thesis

Quiet luxury utility. The app should feel precise, calm, and premium, combining hospitality-grade trust with logistics-grade clarity. The visual language should avoid bright startup colors and overloaded cards. It should favor strong typography, deep spacing, clean surfaces, and one memorable accent.

### 12.2 Content Plan

- Home: next action, active order, plan status, and quick scheduling
- Booking: guided scheduling flow with minimal steps and clear pricing
- Tracking: immersive timeline with garment-level transparency
- Plans and Wallet: subscriptions, savings, insurance, and billing
- Account and Support: addresses, preferences, claims, sustainability settings, and help

### 12.3 Interaction Thesis

- Staged booking transitions that make scheduling feel effortless and high confidence
- A live progress timeline with subtle motion and state emphasis instead of noisy loaders
- Tactile confirmations for pickup booked, order received, and delivery dispatched

### 12.4 Design Language

- Typography: `Sora` for display moments and `Plus Jakarta Sans` for dense utility text
- Color direction: warm ivory surfaces, graphite text, eucalyptus or teal accent, restrained success and alert states
- Layout: full-width sections with disciplined spacing, sheet-based interactions, and minimal chrome
- Iconography: thin, geometric icons with strong semantic meaning
- Imagery: use garment textures, clean-fabric macro photography, and real delivery context where imagery is needed

### 12.5 Navigation Model

- Bottom navigation for customer app: `Home`, `Orders`, `Schedule`, `Plans`, `Account`
- Persistent floating primary action on Home: `Schedule Pickup`
- Staff app navigation should prioritize scanning, intake, orders, and dispatch
- Admin surfaces should use side navigation with dense operational modules

### 12.6 Screen Design Guidance

#### Home

- Surface one dominant action and one active order state
- Show plan utilization and eco impact in compact but readable modules
- Avoid dashboard-card overload; use layered sections and strong type hierarchy

#### Scheduling Flow

- Use a progressive stepper with one decision focus per screen
- Show slot availability visually, not as plain dropdowns
- Price summary should remain visible without crowding the flow

#### Tracking

- Make the order timeline the primary workspace
- Show garment count, current stage, ETA, and issue flags at a glance
- Inspection photos should feel integrated into the timeline rather than hidden in a support area

#### Plans

- Present plans as premium service tiers with clear savings logic and included benefits
- Emphasize renewal date, usage, rollover, and optional insurance

#### Claims and Support

- Build a trust-centered claim flow with evidence already attached
- Show SLA expectations and claim status clearly

### 12.7 Motion System

- 180 to 240 ms transitions for frequent navigation and sheet interactions
- 300 to 400 ms for milestone confirmations and progress-state emphasis
- Soft scale and opacity transitions for order-state updates
- Avoid decorative animation that does not improve orientation or trust

### 12.8 Accessibility

- Support large text, high contrast, screen readers, and clear focus order
- Use color plus iconography and labels for all status communication
- Ensure touch targets meet modern mobile accessibility standards

## 13. Product Requirements By Role

### Customer

- Register, sign in, and manage profile
- Save multiple addresses and pickup preferences
- Schedule one-time and recurring orders
- Choose plans, express service, eco options, and insurance
- Track orders and receive notifications
- Access inspection photos and claim support

### Driver

- View assigned route and stop order
- Scan pickup and delivery confirmation
- Capture proof of pickup and drop-off
- Report failed pickup or delivery exceptions

### Operator

- Receive intake queue
- Scan RFID tags and update garment state
- Add treatment notes and inspection images
- View AI stain suggestions and sorting outcomes
- Log quality issues and dispatch readiness

### Corporate Admin

- Manage users, locations, billing, and service rules
- View account-level analytics and discount contracts
- Schedule recurring bulk service
- Monitor SLA and sustainability performance

## 14. Pricing and Monetization

- Per-order pricing by service type, weight, garment category, and turnaround
- Express surcharge
- Subscription tiers for individuals, families, and businesses
- Bulk discounts by volume and contract
- Optional lost-item insurance fee or inclusion in premium plans
- Corporate invoicing with contract pricing and monthly reconciliation

## 15. Notifications

- Push notifications for booking confirmation, pickup en route, order received, inspection complete, dispatch, and delivery
- SMS or WhatsApp fallback for critical operational updates in supported markets
- In-app inbox for timeline-linked messages and claim updates

## 16. Reporting and Success Metrics

### Customer Metrics

- Booking conversion rate
- Subscription conversion rate
- 30-day and 90-day retention
- On-time delivery rate
- Net Promoter Score
- Claims per 1,000 orders

### Operational Metrics

- Average turnaround time
- Rewash rate
- Lost-item rate
- RFID scan compliance
- Machine downtime
- Capacity utilization

### Sustainability Metrics

- Eco-detergent adoption rate
- Water consumption per processed kilogram
- Repeat route efficiency
- Sustainable plan adoption

## 17. Non-Functional Requirements

- App launch under 3 seconds on supported mid-range devices
- Smooth 60 fps interactions across core flows
- Offline-safe queueing for driver scans and POS activities
- Near real-time status propagation for order tracking
- Role-based access control across all surfaces
- Audit trails for garment events, claims, and admin actions
- Secure media storage for inspection photos and evidence
- Scalable backend that supports multi-location operations

## 18. Technical Architecture Recommendation

### 18.1 Frontend Architecture

Use Flutter with a feature-first, layered architecture.

- Presentation: screens, widgets, view models, route logic
- Application: use cases, orchestration, validation, workflow rules
- Domain: entities, value objects, business contracts
- Data: repositories, DTOs, APIs, local persistence, device services

### 18.2 Recommended Flutter Stack

- State management: `Riverpod`
- Routing: `go_router`
- Networking: `Dio`
- Immutable models: `freezed` and `json_serializable`
- Local database: `Drift`
- Secure storage: `flutter_secure_storage`
- Realtime updates: `WebSocket` or equivalent realtime channel
- Analytics and crash reporting: `Firebase Analytics` and `Crashlytics` or equivalent

### 18.3 Backend Recommendation

Start with a modular monolith or well-bounded service architecture backed by PostgreSQL. Do not over-split into microservices on day one.

Recommended bounded modules:

- Identity and access
- Customer and address management
- Orders and scheduling
- Pricing, plans, and promotions
- Tracking and inventory
- Media and inspection assets
- Claims and insurance
- Corporate accounts and billing
- Notifications
- Analytics and sustainability
- Machine telemetry and maintenance

Recommended infrastructure:

- `PostgreSQL` for transactional data
- `Redis` for caching, queues, and slot-availability performance
- `Object storage` for inspection photos and claim media
- `Event bus` for tracking updates, RFID events, QC events, and maintenance telemetry

### 18.4 AI and Device Integrations

- AI stain detection should be exposed as an internal service with versioned inference outputs
- RFID readers, POS terminals, and sorting systems should integrate through adapter services
- Machine telemetry ingestion should support delayed sync and device health alerts

## 19. Suggested Flutter Project Structure

```text
lib/
  app/
    app.dart
    router/
    theme/
  core/
    config/
    constants/
    errors/
    networking/
    storage/
    utils/
    widgets/
  features/
    auth/
    home/
    scheduling/
    orders/
    tracking/
    plans/
    account/
    claims/
    corporate/
    operations/
    analytics/
  shared/
    domain/
    application/
    data/
```

## 20. Security and Compliance

- Role-based access with least-privilege defaults
- Encrypted tokens and secure credential storage
- Signed URLs or equivalent protection for inspection media
- Audit logs for all garment-state changes and financial actions
- Clear customer consent for photo capture, analytics, and sustainability reporting

## 21. Risks

- RFID rollout complexity may delay broad operational adoption
- AI stain detection can create false confidence if positioned as fully automated
- Express service economics can break if capacity logic is weak
- Sustainability metrics may be challenged if data collection is inconsistent
- Corporate workflows can add heavy edge cases if introduced too early without a clean account model

## 22. Open Decisions

- Whether the customer, driver, and operator experiences live in one Flutter app with role gating or in separate deployable apps
- Which payment providers and insurance partners to support first
- Whether sustainability reporting is customer-facing in MVP or internal only
- Whether AI stain detection is processed on-device, edge, or cloud in early releases

## 23. Implementation Recommendation

Build this product in three tracks:

- Track 1: consumer booking, tracking, and monetization
- Track 2: operational visibility with RFID and QC workflow support
- Track 3: analytics, sustainability, and enterprise expansion

The first engineering milestone should prioritize the customer app and the operational events needed to make tracking truthful. Advanced intelligence features should only ship after the operational data model is reliable.
