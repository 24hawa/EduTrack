<?php
namespace App\Http\Controllers;

use App\Models\Student;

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
}
