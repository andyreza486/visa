<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\DB;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use App\Models\User;

class AuthController extends Controller
{
    public function index()
    {
        //return "login";
        return view('login');
    }

    public function login(Request $request)
    {
        $request->validate([
            'username'=>'required',
            'password'=>'required'
        ]);

        $user = DB::select("SELECT * FROM fn_login(?, ?)",
            [
                $request->username,
                $request->password
            ]
        );

        if($user[0]->is_ok=="true"){
            session([
                'karyawan_id'=>$user[0]->karyawan_id,
                'username'=>$request->username,
                'nama'=>$user[0]->nama,
                'menus'=>$user[0]->menus
            ]);
            return response()->json([
                'status'=>true,
                'message'=>'Login berhasil'
            ]);
        }
        else{
            return response()->json([
                'status'=>false,
                'message'=>'Username atau Password salah'
            ]);
        }
    }

    public function logout()
    {
        session()->flush();
        return redirect()->route('login');
    }
}