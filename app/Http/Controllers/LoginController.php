<?php

namespace App\Http\Controllers;

use App\Models\Admin;
use App\Models\GlobalFunction;
use App\Models\GlobalSettings;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\Session;


class LoginController extends Controller
{
    public function login()
    {
        $setting = GlobalSettings::first();
        if ($setting) {
            Session::put('app_name', $setting->app_name);
        }
        Artisan::call('storage:link');

        if (Session::get('username')) {
            return redirect('index');
        }

        return view('login');
    }

    public function checkLogin(Request $request)
    {
        $data = Admin::where('username', $request->username)->first();

        if ($data) {
            try {
                $decryptedPassword = Crypt::decrypt($data->password);

                if ($request->password === $decryptedPassword) {
                    $request->session()->put('username', $data->username);
                    $request->session()->put('user_type', $data->user_type);

                    return GlobalFunction::sendDataResponse(true, 'Login Successfully.', $data);
                }
            } catch (\Exception $e) {
                return GlobalFunction::sendSimpleResponse(false, 'Password decryption failed.');
            }
        }

        return GlobalFunction::sendSimpleResponse(false, 'Wrong credentials.');
    }

    public function logout()
    {
        session()->pull('username');
        session()->pull('user_type');
        return  redirect(url('/'));
    }

    public function forgotPasswordForm(Request $request)
    {
        $databaseUsername = env('DB_USERNAME');
        $databasePassword = env('DB_PASSWORD');

        if ($request->database_username == $databaseUsername && $request->database_password == $databasePassword) {

            $encryptedPassword = Crypt::encrypt($request->new_password);

            $admin = Admin::where('username', 'admin')->first();

            if (!$admin) {
                return GlobalFunction::sendSimpleResponse(false, 'Admin user not found.');
            }

            $admin->password = $encryptedPassword;
            $admin->save();

            return GlobalFunction::sendSimpleResponse(true, 'Password updated successfully.');
        } else {
            return GlobalFunction::sendSimpleResponse(false, 'Wrong credentials.');
        }
    }
}
