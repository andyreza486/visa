<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\DB;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
//use App\Models\User;

class GroupsController extends Controller
{
    public function index()
    {
        return view('groups');
    }
}