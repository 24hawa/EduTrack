<h2>EduTrack: Student Results</h2>
<table width="100%" border="1" cellspacing="0" cellpadding="6">
    <tr><th>Matric</th><th>Name</th><th>Programme</th><th>Average Score</th></tr>
    @foreach($students as $s)
    <tr>
        <td>{{ $s->matric }}</td>
        <td>{{ $s->name }}</td>
        <td>{{ $s->programme }}</td>
        <td>{{ round($s->avg ?? 0, 1) }}</td>
    </tr>
    @endforeach
</table>