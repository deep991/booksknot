# Booksknot MVP Specification

**Project:** Booksknot  
**Domain:** https://booksknot.com  
**Initial market:** United States, with a country-aware architecture for later international expansion  
**Product:** A multi-exam online practice and mock-test platform  
**Status:** Product and technical planning baseline

## 1. Product vision

Booksknot helps learners prepare for academic, professional, government and military exams through structured practice questions, realistic mock tests, explanations and performance analytics.

The product will launch in the United States and expand to additional countries using one codebase and country-specific exam catalogs, currencies, languages and rules.

Booksknot is an independent preparation platform. Do not imply official affiliation with exam owners or awarding bodies unless a formal relationship exists.

## 2. MVP scope

### Initial exam families

- SAT
- GED
- NCLEX-RN
- CompTIA A+
- ASVAB

### Initial content targets

- 1 launch country
- 5 exam families
- 1,000 reviewed questions
- 30 published mock tests
- Three access models: free, subscription and individual exam pass

These are launch targets, not claims about existing content.

### User roles

- Visitor
- Registered student
- Premium student
- Content editor
- Subject-matter reviewer
- Administrator

Permissions must be enforced server-side.

## 3. Business model

- Free practice and selected tests supported by advertising.
- Paid monthly, quarterly and annual subscriptions.
- Individual exam passes for learners who do not want a recurring subscription.
- No advertisements in an active examination interface or for premium users.

Illustrative pricing hypotheses for validation:

| Access | Initial hypothesis |
|---|---:|
| Free | $0 |
| Monthly | $9.99 |
| Quarterly | $24.99 |
| Annual | $79.99 |
| Individual exam pass | Around $19.99 |

Pricing must be tested with users before being treated as final. Use Stripe for the initial US payment implementation.

## 4. Core student experience

1. Browse countries, exam categories and exams.
2. View exam details, subjects, topics and available tests.
3. Register or log in.
4. Start a practice session or timed mock exam.
5. Answer questions with autosave and question navigation.
6. Flag questions and return to them before submission.
7. Submit manually or be submitted automatically when server time expires.
8. View score, percentage, correct/incorrect/unanswered counts, time used and explanations.
9. Review performance by subject and topic.
10. Bookmark questions and view attempt history.
11. Purchase a subscription or exam pass when required.

Practice scores must be clearly distinguished from official exam scores.

## 5. Examination engine requirements

Support:
- Practice mode and exam mode.
- Timed and untimed sessions.
- Full mock tests and section-based tests.
- Single-choice, multi-select, true/false, fill-in-the-blank, matching, ordering, passage-based, numeric, case-study and image-based questions.
- Configurable marks, negative marking, partial credit and section weighting where applicable.
- Randomised question and option order where configured.

Reliability and security:
- Create an immutable attempt snapshot containing question order, question versions and scoring configuration.
- Keep answer keys out of active-test responses.
- Score on the server, never trust client-submitted scores.
- Use server-authoritative expiry timestamps; browser countdowns are display-only.
- Autosave answers and navigation state.
- Handle refreshes, disconnects, duplicate tabs and expiry safely.
- Automatically submit expired attempts according to test rules.

Writing and speaking assessments may need separate response and evaluation models; do not force them into an MCQ-only structure.

## 6. Content management and quality

### Content hierarchy

Country → Exam category → Exam → Subject → Topic → Question

### Question data

Store question type, structured content, difficulty, marks, negative marks, explanation, status, review status, creator, approver and timestamps. Use relational tables for options and media, with JSONB for flexible question payloads where appropriate.

### Content workflow

1. Create manually, import, or prepare an AI-assisted draft.
2. Run automatic validation.
3. Detect likely duplicates.
4. Send draft for subject-matter review.
5. Approve and publish.
6. Retain source and revision history.

Track source references, rights/licence status, creator, reviewer and approval. Use only original, licensed or otherwise legally usable material. AI-generated questions are drafts and must not be auto-published for high-stakes exams.

### Import

Support CSV, XLSX and JSON with:
- Column mapping.
- Preview of sample rows.
- Required-field and answer-key validation.
- Duplicate detection.
- Background import jobs.
- Error report and draft status.
- Review before publication.

Suggested CSV columns:
`exam_slug, subject, topic, question_type, question_text, option_a, option_b, option_c, option_d, correct_answer, explanation, difficulty, marks, negative_marks, source_reference`

## 7. Admin platform

Admin modules:
- Dashboard and KPIs.
- Countries, categories, exams, subjects and topics.
- Question editor, media, imports and review queue.
- Test builder, sections and question mapping.
- Users, roles and permissions.
- Plans, subscriptions, exam passes, payments and refunds.
- Ad placements.
- Blog and SEO content.
- Reports and settings.
- Audit logs.

Question publication requires a review/approval workflow. Apply granular permissions such as `exam.create`, `question.approve`, `test.publish`, `subscription.manage` and `seo.manage`.

## 8. Technical architecture

### MVP stack

Use a single Laravel monolith to reduce operational complexity for a solo developer.

- Laravel on a currently supported release and compatible PHP version.
- Blade, Livewire and Alpine.js.
- Tailwind CSS.
- PostgreSQL.
- Redis for cache and queues.
- Laravel authentication and authorization facilities (Fortify/Breeze/Sanctum as appropriate).
- Stripe Checkout and verified webhooks.
- S3-compatible object storage.
- Postmark or Amazon SES for transactional email.
- Chart.js for analytics.
- Nginx on Ubuntu.
- GitHub for source control.
- PHPUnit or Pest; Playwright for browser tests.

A separate React/Next.js frontend can be considered later if product needs justify the additional deployment and maintenance complexity.

### Application modules

- Public SEO website.
- Student dashboard.
- Admin dashboard.
- Exam, question and test management.
- Examination engine.
- Subscription, payment and entitlement management.
- Advertising management.
- Blog and SEO CMS.

### Suggested Laravel structure

```text
app/
  Models/
  Services/
    Exam/
    Subscription/
    Import/
  Http/
    Controllers/
      Public/
      Student/
      Admin/
      Webhooks/
    Middleware/
    Requests/
  Livewire/
    Student/
    Admin/
  Policies/
database/
  migrations/
  seeders/
  factories/
resources/
  views/
    layouts/
    components/
    public/
    exams/
    student/
    admin/
  css/
  js/
routes/
  web.php
  admin.php
  api.php
tests/
  Feature/
  Unit/
  Browser/
```

## 9. Database entities

Core tables:
- users
- countries
- exam_categories
- exams
- subjects
- topics
- questions
- question_options
- question_media
- question_revisions
- question_sources
- question_reviews
- tests
- test_sections
- test_questions
- attempts
- attempt_answers
- bookmarks
- plans
- subscriptions
- exam_passes
- payments
- coupons
- ad_placements
- blog_posts
- seo_pages
- import_jobs
- import_errors
- audit_logs

Useful extensions:
- exam_versions
- test_blueprints
- attempt_events
- subscription_entitlements
- webhook_events
- notifications

Use UUIDs for major entities, foreign keys and indexes, UTC timestamps, and soft deletes where appropriate. Store monetary amounts in integer minor units with explicit currency. Keep payment events and audit history traceable.

## 10. API outline

Version APIs under `/api/v1/` where an API is needed.

### Authentication
- POST `/auth/register`
- POST `/auth/login`
- POST `/auth/logout`
- POST `/auth/forgot-password`
- POST `/auth/reset-password`
- GET `/auth/me`

### Discovery
- GET `/countries`
- GET `/categories`
- GET `/exams`
- GET `/exams/{slug}`
- GET `/exams/{id}/subjects`
- GET `/subjects/{id}/topics`
- GET `/exams/{id}/tests`

### Questions and bookmarks
- GET `/questions`
- GET `/topics/{id}/questions`
- POST `/questions/bookmark`
- DELETE `/questions/{id}/bookmark`
- GET `/questions/bookmarks`

### Tests and attempts
- GET `/tests`
- GET `/tests/{id}`
- POST `/attempts`
- GET `/attempts/{id}`
- GET `/attempts/{id}/questions`
- PUT `/attempts/{id}/answers`
- POST `/attempts/{id}/flag`
- POST `/attempts/{id}/submit`
- GET `/attempts/{id}/result`
- GET `/attempts/{id}/review`

### Monetisation
- GET `/plans`
- POST `/checkout`
- GET `/subscriptions`
- POST `/subscriptions/cancel`
- POST `/webhooks/stripe`
- GET `/payments/history`

Admin endpoints should be grouped under `/api/v1/admin/` and protected by policies and permissions.

## 11. Payments, entitlements and advertising

- Use Stripe Checkout for initial US launch.
- Verify webhook signatures and process events idempotently.
- Handle checkout completion, subscription create/update/cancel, invoice paid/failed and refunds.
- Activate access from verified server-side payment/webhook state, not from a frontend success redirect.
- Centralise access decisions in an EntitlementService.
- Keep subscriptions, exam passes, promotional grants and payment records distinct.
- Do not store sensitive card data.
- Make ad placements configurable by page type and position.
- Suppress ads on active exam screens and for premium users.
- Apply consent and privacy requirements appropriate to each geography.

## 12. Public website and SEO

Suggested routes:
- `/`
- `/exams/`
- `/categories/`
- `/usa/academic/sat/`
- `/usa/academic/ged/`
- `/usa/professional/nclex-rn/`
- `/usa/professional/comptia-a-plus/`
- `/usa/government/asvab/`
- `/practice-tests/`
- `/pricing/`
- `/blog/`
- `/about/`
- `/contact/`
- `/register`, `/login`
- Student dashboard routes under `/dashboard/`
- Test, attempt and result routes.
- `/admin/`

Render public pages server-side. Provide unique title/description, canonical URL, Open Graph metadata, robots directives, XML sitemaps and appropriate structured data (for example Organization, BreadcrumbList, Article and WebPage). Do not fabricate review markup or index thin pages for every question. Link exam pages to subjects, topics, practice tests and relevant articles.

Use one domain with country subfolders and one codebase. Country configuration should support currency, language, timezone, payment options and local exam rules.

## 13. Security, privacy and compliance

- HTTPS, secure cookies, CSRF protection, output escaping and safe database access.
- Validate all inputs and rate-limit sensitive endpoints.
- Enforce permissions on the server.
- Keep secrets in environment/secret management, not source control.
- Maintain audit logs for sensitive admin actions.
- Back up databases and files; test restoration.
- Respect question-content copyright and licensing.
- Review privacy, cookie/advertising consent, CCPA and other applicable regional requirements.
- Assess COPPA and age-related requirements if the service is likely to be used by children.
- Provide clear terms, privacy policy, refund and subscription-cancellation information.
- Avoid browser proctoring in the MVP because of privacy and support complexity.

## 14. Testing and launch targets

Test:
- Scoring, timers, partial credit and entitlement logic.
- Authentication, authorisation, attempts, results and payment webhooks.
- Refresh, network loss, expiry, duplicate tabs and mobile layouts.
- Import validation and duplicate detection.
- Security and concurrent-attempt performance.

Launch criteria:
- No lost answers in tested recovery scenarios.
- Answer keys are not exposed before submission.
- Server controls scoring and expiry.
- Verified payment events control entitlements.
- Backups and restoration have been tested.
- Public SEO pages are indexable and technically sound.
- Content has documented rights and review status.
- Staging acceptance is complete.

## 15. Initial delivery estimate and operating assumptions

A 16-week solo-developer schedule is a planning estimate, not a guarantee. Content licensing, expert review, design refinement and integrations can extend it.

Indicative lean technical setup budget previously considered: ₹15,000–30,000 initial, excluding developer time and substantial content licensing/creation. Indicative monthly technical operating estimate: ₹11,500–32,500. Revalidate all costs and provider pricing before committing.

## 16. Product principles

1. Accuracy and content rights before content volume.
2. Reliable exam attempts before advanced gamification.
3. Server-side security and scoring.
4. One central entitlement service.
5. Server-rendered public pages for SEO.
6. Build a maintainable monolith first; split services only when justified.
7. Label estimates and practice outcomes honestly.
