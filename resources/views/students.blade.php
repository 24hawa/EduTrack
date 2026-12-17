@extends('layouts.app')
@section('title', 'Students')

@section('content')
    <nav class="navbar navbar-dark bg-edu mb-4">
        <div class="container">
            <span class="navbar-brand d-flex align-items-center">
                <img src="{{ asset('logo.svg') }}" alt="" width="32" height="32" class="me-2">
                EduTrack
            </span>
            <div class="d-flex align-items-center text-white">
                <span class="me-3 small">{{ auth()->user()->name }}</span>
                <form method="POST" action="/logout" class="m-0">
                    @csrf
                    <button class="btn btn-outline-light btn-sm">Logout</button>
                </form>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h4 class="text-edu fw-bold mb-0">Student Results</h4>
            <span class="badge bg-secondary">{{ $students->count() }} students</span>
        </div>

        <a href="/students/export" class="btn btn-edu btn-sm me-2">Export PDF</a>

        <div class="card shadow-sm border-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Matric</th>
                            <th>Name</th>
                            <th>Programme</th>
                            <th class="text-end">Average Score</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($students as $s)
                            @php
                                $avg = round($s->results_avg_score ?? 0, 1);
                                $color = $avg >= 80 ? 'success' : ($avg >= 60 ? 'warning' : 'danger');
                            @endphp
                            <tr>
                                <td>{{ $s->matric }}</td>
                                <td>{{ $s->name }}</td>
                                <td>{{ $s->programme }}</td>
                                <td class="text-end"><span class="badge bg-{{ $color }}">{{ $avg }}</span>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        </div>
    </div>
@endsection
