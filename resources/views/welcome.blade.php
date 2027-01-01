<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#111827">
    <title>{{ config('app.name', 'Booksknot') }} — Practice with purpose</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
</head>
<body>
    <main class="page-shell">
        <nav class="topbar" aria-label="Main navigation">
            <a class="brand" href="{{ route('home') }}"><span class="brand-mark">b</span> booksknot</a>
            <span class="topbar-note">Your next step starts here</span>
        </nav>
        <section class="hero">
            <p class="eyebrow">PREPARE WITH CONFIDENCE</p>
            <h1>Make every practice<br><span>count.</span></h1>
            <p class="hero-copy">Build confidence with focused practice, realistic mock tests and clear explanations.</p>
            <div class="hero-actions">
                <a class="primary-button" href="#coming-soon">Explore practice <span aria-hidden="true">↗</span></a>
                <span class="quiet-note">A smarter way to prepare.</span>
            </div>
        </section>
        <section class="feature-grid" id="coming-soon" aria-label="Platform features">
            <article class="feature-card"><span class="feature-number">01</span><h2>Practice by topic</h2><p>Focus on the skills and concepts that need your attention.</p></article>
            <article class="feature-card"><span class="feature-number">02</span><h2>Mock test mode</h2><p>Get comfortable with timed practice and exam-style sessions.</p></article>
            <article class="feature-card"><span class="feature-number">03</span><h2>Understand progress</h2><p>Learn from explanations and track where you can improve.</p></article>
        </section>
        <footer class="footer"><span>© {{ date('Y') }} Booksknot</span><span>Independent exam preparation</span></footer>
    </main>
</body>
</html>
