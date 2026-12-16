<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Student extends Model
{
    protected $guarded = ['name','matric','programme'];

    public function results(){ 
        return $this->hasMany(Result::class);
        }
}
