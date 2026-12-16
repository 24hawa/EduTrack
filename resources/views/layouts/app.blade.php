<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>@yield('title', 'EduTrack') | EduTrack</title>
    <link rel="icon" type="image/svg+xml" href="{{ asset('logo.svg') }}">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root { --edu-navy: #1e3a5f; --edu-teal: #2bb3a3; }
        body { background: #f4f7fb; }
        .bg-edu { background: var(--edu-navy); }
        .btn-edu { background: var(--edu-teal); border-color: var(--edu-teal); color: #fff; }
        .btn-edu:hover { background: #239a8c; border-color: #239a8c; color: #fff; }
        .text-edu { color: var(--edu-navy); }
    </style>
</head>
<body>
    @yield('content')
</body>
</html>
