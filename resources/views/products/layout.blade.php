<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="theme-color" content="#193a32">
    <title>@yield('title', 'Dashboard') | Field & Found</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        :root {
            color-scheme: light;
            --canvas: #f3f2eb;
            --forest: #193a32;
            --forest-deep: #102b25;
            --leaf: #d7e779;
            --ink: #20352e;
            --muted: #74847c;
            --line: #e2e6dc;
        }

        body {
            background: var(--canvas);
            color: var(--ink);
            font-family: Inter, ui-sans-serif, system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
        }

        .app-header {
            background: var(--forest);
            color: #fff;
            box-shadow: 0 8px 24px rgb(16 43 37 / 12%);
        }

        .brand-mark {
            display: grid;
            width: 42px;
            height: 42px;
            place-items: center;
            border-radius: 14px;
            background: var(--leaf);
            color: var(--forest-deep);
            font-size: 19px;
            font-weight: 900;
            letter-spacing: -1px;
        }

        .nav-link {
            color: #d2ded7;
            transition: background .18s ease, color .18s ease;
        }

        .nav-link:hover,
        .nav-link-active {
            background: rgb(255 255 255 / 12%);
            color: #fff;
        }

        .primary-action {
            background: var(--leaf);
            color: var(--forest-deep);
            transition: transform .18s ease, background .18s ease;
        }

        .primary-action:hover {
            background: #e4f29a;
            transform: translateY(-1px);
        }

        .page-heading {
            color: var(--forest);
            letter-spacing: -.035em;
        }

        .eyebrow {
            color: #718177;
            font-size: .72rem;
            font-weight: 800;
            letter-spacing: .14em;
            text-transform: uppercase;
        }

        .surface-card {
            border-color: var(--line);
            border-radius: 18px;
            box-shadow: 0 8px 24px rgb(32 53 46 / 4%);
        }

        .filter-panel {
            border-color: var(--line);
            border-radius: 16px;
            box-shadow: 0 4px 16px rgb(32 53 46 / 3%);
        }

        .field-control {
            border-color: #d7ded4;
            border-radius: 11px;
            background-color: #fff;
            color: var(--ink);
        }

        .field-control:focus {
            border-color: #567b60;
            outline: 2px solid rgb(86 123 96 / 18%);
            outline-offset: 1px;
        }

        .product-card {
            border-color: var(--line);
            border-radius: 18px;
            box-shadow: 0 8px 20px rgb(32 53 46 / 4%);
            transition: transform .2s ease, box-shadow .2s ease;
        }

        .product-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 14px 28px rgb(32 53 46 / 10%);
        }

        .product-image {
            background: #e9eee5;
            border-radius: 13px;
        }

        .text-brand { color: var(--forest); }
        .text-brand-muted { color: var(--muted); }
        .text-brand-link { color: #476d52; }
        .text-brand-danger { color: #b34e43; }

        .table-heading {
            background: #f5f6f0;
            color: #708078;
        }

        .table-row:hover { background: #fafbf7; }

        #product-results[aria-busy="true"] {
            opacity: .55;
            pointer-events: none;
            transition: opacity .15s ease;
        }

        @media (prefers-reduced-motion: reduce) {
            *, *::before, *::after { scroll-behavior: auto !important; transition-duration: .01ms !important; }
        }
    </style>
</head>
<body class="min-h-screen">
    <header class="app-header">
        <div class="max-w-6xl mx-auto px-5 py-4 flex flex-wrap justify-between items-center gap-4">
            <a href="{{ route('products.index') }}" class="flex items-center gap-3">
                <span class="brand-mark">F</span>
                <span>
                    <span class="block text-lg font-extrabold leading-tight">Field &amp; Found</span>
                    <span class="block text-[10px] font-semibold tracking-[.18em] text-emerald-100/70 uppercase">Store inventory</span>
                </span>
            </a>
            <nav class="flex flex-wrap items-center gap-1.5 text-sm font-bold">
                <a href="{{ route('products.index') }}" class="nav-link px-3 py-2 rounded-xl {{ request()->routeIs('products.*') ? 'nav-link-active' : '' }}">Products</a>
                <a href="{{ route('categories.index') }}" class="nav-link px-3 py-2 rounded-xl {{ request()->routeIs('categories.*') ? 'nav-link-active' : '' }}">Categories</a>
                <a href="{{ route('products.create') }}" class="primary-action ml-1 px-4 py-2.5 rounded-xl font-extrabold">+ Add Product</a>
            </nav>
        </div>
    </header>

    <main class="max-w-6xl mx-auto px-5 py-8 sm:py-10 space-y-7">
        @if(session('success'))
            <div class="p-4 rounded-xl border border-emerald-200 bg-emerald-50 text-emerald-900 text-sm font-bold">{{ session('success') }}</div>
        @endif
        @if($errors->any())
            <div class="p-4 rounded-xl border border-red-200 bg-red-50 text-red-900 text-sm">
                @foreach($errors->all() as $error) <p>{{ $error }}</p> @endforeach
            </div>
        @endif
        @yield('content')
    </main>
    @stack('scripts')
</body>
</html>
