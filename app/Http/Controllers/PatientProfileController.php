<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\PatientProfile;

class PatientProfileController extends Controller
{
    public function edit()
    {
        $profile = Auth::user()->patientProfile;

        return inertia('patient/profile', [
            'profile' => $profile
        ]);
    }

    public function update(Request $request)
    {
        $user = Auth::user();

        $profile = $user->patientProfile;

        $profile->update([
            'first_name' => $request->first_name,
            'middle_name' => $request->middle_name,
            'last_name' => $request->last_name,
            'sex' => $request->sex,
            'birthdate' => $request->birthdate,
            'mobile_number' => $request->mobile_number,
            'address_line' => $request->address_line,
            'city' => $request->city,
            'province' => $request->province,
            'emergency_contact_name' => $request->emergency_contact_name,
            'emergency_contact_number' => $request->emergency_contact_number,
            'updated_at' => now(),
        ]);

        return redirect()->back()->with('success', 'Profile updated');
    }
}
