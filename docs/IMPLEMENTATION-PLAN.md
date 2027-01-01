# Booksknot MVP Implementation Plan

**Companion specification:** [README.md](../README.md)  
**Target delivery window:** 16 weeks (solo-developer planning estimate)  
**Initial release:** US-first, five exam families

## 1. Priority definitions

- **P0 — Critical:** Required for a safe, usable MVP.
- **P1 — High:** Required for launch quality or monetisation.
- **P2 — Medium:** Valuable, but can follow the first release.
- **P3 — Later:** Defer until product usage validates the need.

## 2. Dependency map

```mermaid
flowchart TD
  A[Project foundation] --> B[Database and authentication]
  B --> C[Country and exam structure]
  C --> D[Question bank]
  D --> E[Import and review workflow]
  D --> F[Test builder]
  E --> F
  F --> G[Attempt and examination engine]
  G --> H[Scoring and results]
  H --> I[Student dashboard and analytics]
  B --> J[Plans and payments]
  J --> K[Entitlement service]
  K --> G
  C --> L[Public SEO pages]
  B --> M[Admin roles and permissions]
  M --> D
  M --> F
  J --> N[Ads and monetisation controls]
  I --> O[QA and production launch]
  L --> O
  N --> O
```

## 3. Prioritised implementation checklist

Check items off as they are completed. Acceptance criteria define the evidence needed to mark a task done.

### Phase 1 — Project foundation (Week 1)

- [ ] **P0 — Create repository and Laravel application.**  
  Depends on: none.  
  Acceptance: app boots locally; environment configuration is documented; Git repository and initial commit exist.

- [ ] **P0 — Configure PostgreSQL and migrations.**  
  Depends on: project skeleton.  
  Acceptance: clean database can be created and migrated from scratch; migrations run in CI or documented local workflow.

- [ ] **P0 — Establish application layout and design tokens.**  
  Depends on: project skeleton.  
  Acceptance: responsive public, student and admin layout shells render on mobile and desktop.

- [ ] **P0 — Implement registration, login, logout and password reset.**  
  Depends on: database and layout.  
  Acceptance: user can register, verify as configured, log in/out and reset a password; validation and throttling are tested.

- [ ] **P0 — Add roles, permissions and policies.**  
  Depends on: authentication.  
  Acceptance: student cannot access admin routes; admin and content roles see only authorised actions; server-side tests cover denied access.

- [ ] **P1 — Add development standards and CI.**  
  Depends on: repository.  
  Acceptance: formatter/static checks and automated test suite can run consistently; setup steps are documented.

### Phase 2 — Database and content foundation (Weeks 2–3)

- [ ] **P0 — Build country, category and exam models.**  
  Depends on: migrations and permissions.  
  Acceptance: admin can create, edit, publish and archive records; slugs are unique; relationships validate.

- [ ] **P0 — Build subject and topic management.**  
  Depends on: exam structure.  
  Acceptance: subjects belong to exams and topics belong to subjects; invalid parent relationships are rejected.

- [ ] **P1 — Seed initial US exam catalog.**  
  Depends on: country and exam models.  
  Acceptance: USA and the five initial exam families are available as draft/seed records with correct category relationships.

- [ ] **P1 — Add audit logging for content changes.**  
  Depends on: admin authentication and core models.  
  Acceptance: sensitive create/update/publish/archive actions record actor, action and timestamp.

### Phase 3 — Question bank and quality workflow (Weeks 3–5)

- [ ] **P0 — Implement question schema and relationships.**  
  Depends on: subject/topic structure.  
  Acceptance: question types, difficulty, marks, negative marks, explanation, status and review metadata persist correctly.

- [ ] **P0 — Build question editor and validation.**  
  Depends on: question schema and permissions.  
  Acceptance: authorised editor can create and edit supported question types; invalid correct-answer configuration is rejected.

- [ ] **P1 — Add options, media and question revisions.**  
  Depends on: question editor.  
  Acceptance: options/media are associated correctly; revisions preserve previous content and authorship.

- [ ] **P0 — Build question listing, search and filters.**  
  Depends on: question schema.  
  Acceptance: admin can filter by exam, subject, topic, type, difficulty and status; pagination works.

- [ ] **P1 — Implement CSV/XLSX/JSON import.**  
  Depends on: question schema and editor validation.  
  Acceptance: user can map columns, preview rows, import in background and download row-level errors; imports create drafts.

- [ ] **P1 — Add duplicate detection.**  
  Depends on: import pipeline.  
  Acceptance: normalised question text is fingerprinted; likely duplicates are flagged for review rather than silently discarded.

- [ ] **P0 — Add expert review and publication workflow.**  
  Depends on: editor, permissions and source metadata.  
  Acceptance: drafts can be submitted, reviewed, approved/rejected and published; only approved content is served to students.

- [ ] **P0 — Track source and content rights.**  
  Depends on: question schema.  
  Acceptance: source reference and rights/licence status are captured; publication is blocked or flagged when required rights evidence is missing.

### Phase 4 — Test builder and examination engine (Weeks 5–9)

- [ ] **P0 — Build test and section management.**  
  Depends on: exam and question bank.  
  Acceptance: admin can configure exam, title, duration, access type, scoring, sections and publication state.

- [ ] **P0 — Map questions to tests and sections.**  
  Depends on: test management and approved questions.  
  Acceptance: test has a deterministic question set/order or configured randomisation; invalid mappings are blocked.

- [ ] **P1 — Add test blueprints and coverage rules.**  
  Depends on: test builder.  
  Acceptance: configured topic/section counts can generate a valid test; generated composition is inspectable before publication.

- [ ] **P0 — Create attempt service and immutable snapshot.**  
  Depends on: published test and authentication.  
  Acceptance: starting an attempt records question order, question versions and scoring settings; later admin edits do not change an in-progress attempt.

- [ ] **P0 — Secure question delivery.**  
  Depends on: attempt service.  
  Acceptance: active attempt response contains no correct answer or hidden scoring key; access is limited to the attempt owner.

- [ ] **P0 — Implement answer save/autosave.**  
  Depends on: attempt and question delivery.  
  Acceptance: answers persist server-side; refresh/reconnect restores saved state; duplicate requests are handled safely.

- [ ] **P0 — Implement timer and expiry.**  
  Depends on: attempt service.  
  Acceptance: server timestamps determine expiry; browser countdown is informational; expired attempt is submitted according to test rules.

- [ ] **P1 — Add question navigation and flagging.**  
  Depends on: question delivery and answer storage.  
  Acceptance: previous/next, question palette, unanswered and flagged states remain consistent across refresh.

- [ ] **P0 — Implement server-side scoring.**  
  Depends on: answer storage and scoring configuration.  
  Acceptance: unit tests cover each supported question type, partial credit, negative marks and rounding; client cannot set score.

- [ ] **P0 — Build result and answer-review screens.**  
  Depends on: scoring.  
  Acceptance: result displays score, percentage, counts, time and permitted explanations; official-score claims are not made.

### Phase 5 — Student platform (Weeks 9–10)

- [ ] **P1 — Build public homepage and exam discovery.**  
  Depends on: published exam catalog.  
  Acceptance: visitor can browse categories and exams and reach relevant exam detail pages.

- [ ] **P1 — Build exam detail and test listing.**  
  Depends on: published tests.  
  Acceptance: page displays accurate exam description, subjects and available tests with access requirements.

- [ ] **P1 — Build student dashboard.**  
  Depends on: auth and attempt/result services.  
  Acceptance: student sees recent attempts, progress and available tests without seeing another user's data.

- [ ] **P1 — Add attempt history and bookmarks.**  
  Depends on: attempts and question bank.  
  Acceptance: user can revisit their own results and bookmark/unbookmark questions.

- [ ] **P2 — Add profile and account settings.**  
  Depends on: authentication.  
  Acceptance: user can update permitted profile fields and manage account settings safely.

### Phase 6 — Monetisation and ads (Weeks 10–12)

- [ ] **P1 — Configure plans and exam passes.**  
  Depends on: user and exam models.  
  Acceptance: admin can configure active plans, prices, currency, duration and exam-pass scope.

- [ ] **P0 — Implement Stripe Checkout.**  
  Depends on: plan model and checkout configuration.  
  Acceptance: user can initiate a valid checkout; no entitlement is granted solely by the browser redirect.

- [ ] **P0 — Implement verified, idempotent webhooks.**  
  Depends on: Stripe configuration and payment records.  
  Acceptance: signatures are verified; duplicate events do not duplicate grants or payments; failed events are observable/retryable.

- [ ] **P0 — Build central entitlement service.**  
  Depends on: plans, subscriptions and exam passes.  
  Acceptance: free, subscription, pass, expired and cancelled states are tested; all protected test access uses this service.

- [ ] **P1 — Add subscription management and payment history.**  
  Depends on: webhook and entitlement handling.  
  Acceptance: student can view current access and payment history and follow supported cancellation flow.

- [ ] **P1 — Build ad placement management.**  
  Depends on: admin permissions and page layouts.  
  Acceptance: ads can be configured by page/placement; active exam interface and premium-user views suppress ads.

### Phase 7 — SEO, publishing and analytics (Weeks 12–14)

- [ ] **P1 — Implement SEO metadata and canonical URLs.**  
  Depends on: public exam pages.  
  Acceptance: published pages have unique title/description, canonical, social metadata and appropriate robots directives.

- [ ] **P1 — Generate XML sitemaps.**  
  Depends on: published page data.  
  Acceptance: sitemap includes canonical published pages and excludes drafts, private pages and thin/noindex pages.

- [ ] **P2 — Add appropriate structured data.**  
  Depends on: public content templates.  
  Acceptance: valid Organization, BreadcrumbList, Article or WebPage markup is emitted only where applicable; no fabricated review data.

- [ ] **P1 — Build blog CMS.**  
  Depends on: admin permissions and public layout.  
  Acceptance: editor can draft, preview, publish and unpublish posts with metadata and author details.

- [ ] **P2 — Add product analytics and Search Console.**  
  Depends on: public and student flows.  
  Acceptance: key events and conversion funnel can be measured with privacy controls; Search Console ownership is verified.

### Phase 8 — QA, security and production launch (Weeks 14–16)

- [ ] **P0 — Unit tests for scoring, timers and entitlements.**  
  Depends on: core services.  
  Acceptance: critical rules have deterministic tests, including boundary and failure cases.

- [ ] **P0 — Feature tests for auth, attempts and payments.**  
  Depends on: completed backend flows.  
  Acceptance: authorised/unauthorised paths, webhook replay and payment state transitions pass.

- [ ] **P0 — Browser tests for student journeys.**  
  Depends on: student UI.  
  Acceptance: registration, start test, answer, refresh, submit and review work in supported desktop/mobile viewports.

- [ ] **P0 — Security review.**  
  Depends on: feature-complete staging build.  
  Acceptance: permissions, rate limits, input validation, secrets, answer-key exposure and webhook signature handling are checked; no known critical issue remains.

- [ ] **P1 — Performance and concurrency test.**  
  Depends on: staging environment.  
  Acceptance: agreed concurrent-attempt target is tested; slow queries and queue bottlenecks are documented and addressed.

- [ ] **P0 — Backups and restore drill.**  
  Depends on: production-like infrastructure.  
  Acceptance: database and uploaded content backups run; restoration to a clean environment is demonstrated.

- [ ] **P0 — Production deployment and monitoring.**  
  Depends on: security, backup and release checks.  
  Acceptance: HTTPS, queue workers, scheduler, logs, uptime/error monitoring and rollback procedure are configured.

- [ ] **P0 — Launch content and release verification.**  
  Depends on: reviewed questions and published tests.  
  Acceptance: initial content target is met or explicitly revised; payment, email, SEO, legal pages and core student journey are verified on production.

## 4. Dependency register

| Work item | Must be completed first |
|---|---|
| Authentication | Project foundation and database |
| Roles and policies | Authentication |
| Exam catalog | Database and permissions |
| Subjects | Exam catalog |
| Topics | Subjects |
| Question editor | Topic model and question schema |
| Import | Question schema and validation |
| Review workflow | Question editor, source metadata and permissions |
| Test builder | Test schema and approved question bank |
| Attempt creation | Published test and authentication |
| Autosave | Attempt creation and secure question delivery |
| Scoring | Answer storage and scoring rules |
| Results | Scoring |
| Premium access | Payment records and entitlement service |
| Checkout | Plan management and Stripe configuration |
| Ads | Ad placements and user entitlement checks |
| SEO | Published exam and content data |
| Production launch | P0/P1 launch blockers and release gates |

Parallel work that can be started without blocking the exam engine: blog CMS, public SEO templates, seed data, ad placement configuration and deployment automation, provided their data dependencies are respected.

## 5. Release gates

### Gate A — Foundation
- App boots and deploys to staging.
- Authentication and role enforcement work.
- Database migrations are repeatable.

### Gate B — Content
- Admin can manage exam hierarchy and questions.
- Import and validation work.
- Content review and source/rights tracking are enforced.

### Gate C — Examination
- Admin can publish a test.
- Student can start, answer, refresh, submit and review.
- Server controls timer, answer storage and scoring.

### Gate D — Monetisation
- Checkout and webhook lifecycle are tested.
- Entitlements are centrally enforced.
- Ads are suppressed in active exams and for premium users.

### Gate E — Launch
- QA/security checks pass.
- Backups restore successfully.
- Initial content and legal/public pages are ready.
- Monitoring and rollback are in place.

## 6. First 7-day sprint

Keep the first sprint focused on the foundation. Do not begin the full question bank or exam engine before the project and access model are stable.

1. Create Laravel repository and local environment.
2. Configure PostgreSQL and baseline migrations.
3. Add public, student and admin layout shells.
4. Implement registration, login, logout and password reset.
5. Add roles, permissions and protected admin route.
6. Add initial country/category/exam migrations and seed USA plus the five exam families.
7. Add basic CI, README setup instructions and initial feature tests.

**Sprint exit criteria:** a student can register and log in; an admin can access a protected admin area; the database can be rebuilt from migrations; the initial USA exam structure is seeded.

## 7. GitHub project management

Suggested labels:
- Priority: `P0`, `P1`, `P2`, `P3`
- Type: `backend`, `frontend`, `database`, `testing`, `seo`, `security`
- State: `blocked`

Suggested milestones:
1. Foundation
2. Content Management
3. Examination Engine
4. Student Platform
5. Monetisation
6. SEO and Launch

Each issue should include:
- Goal and user value.
- Priority and milestone.
- Dependencies/blockers.
- Acceptance criteria.
- Relevant tables, routes and permissions.
- Automated tests required.

## 8. Definition of done

A task is done only when:
- Database changes are migrated and reversible where practical.
- Backend validation and server-side authorisation exist.
- Success and error states are handled.
- UI works at supported mobile and desktop sizes.
- Automated tests cover critical behaviour.
- No known critical security issue remains.
- Relevant setup or operational documentation is updated.
- Staging behaviour has been verified.

## 9. Decisions to preserve

- Use UUIDs for major entities.
- Use relational structures for core relationships and options; use JSONB for flexible question payloads.
- Snapshot attempts so content edits cannot mutate an active exam.
- Never expose answer keys during an active attempt.
- Score and enforce timers on the server.
- Centralise access checks in EntitlementService.
- Keep public SEO pages server-rendered.
- Start with a Laravel monolith; split frontend/services only when justified by real scale or product needs.

## 10. Immediate next milestone

**Milestone:** Laravel foundation, database, authentication and permissions.

Expected deliverables:
- Laravel project and repository.
- PostgreSQL configuration and initial migrations.
- Public/student/admin layouts.
- Registration and login.
- Role and permission model.
- Protected admin route.
- Seeded USA country and initial exam categories/families.
- Basic automated tests and setup documentation.

**Exit:** student registration/login works, admin access is protected, migrations rebuild the schema, and the initial exam catalog is available.
