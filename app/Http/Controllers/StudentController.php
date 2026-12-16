<?php

namespace App\Http\Controllers;

use App\Models\Student;

use Dompdf\Dompdf;

class StudentController extends Controller
{
    public function index()
    {
        $students = Student::all();
        foreach ($students as $s) {
            $s->avg = $s->results()->avg('score');
        }
        return view('students', compact('students'));
    }

    public function exportPdf()
    {
        $students = Student::all();
        foreach ($students as $s) {
            $s->avg = $s->results()->avg('score');
        }

        $dompdf = new Dompdf();
        $dompdf->loadHtml(view('students-pdf', compact('students'))->render());
        $dompdf->setPaper('A4', 'portrait');
        $dompdf->render();

        return response($dompdf->output(), 200, [
            'Content-Type' => 'application/pdf',
            'Content-Disposition' => 'attachment; filename="student-results.pdf"',
        ]);
    }
}
