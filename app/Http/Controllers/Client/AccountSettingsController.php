<?php

/* -------------------
   Client account settings controller. Lets a logged in visitor
   update their own name, phone and password directly on su_users.
------------------- */

namespace App\Http\Controllers\Client;

use App\Http\Controllers\Controller;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;
use Illuminate\View\View;

class AccountSettingsController extends Controller
{
    public function edit(): View
    {
        $user = auth()->user();

        return view('client.account-settings.index', compact('user'));
    }

    public function update(Request $request): RedirectResponse
    {
        $user = auth()->user();

        $rules = [
            'first_name' => 'required|string|max:100',
            'last_name'  => 'nullable|string|max:100',
            'phone'      => ['nullable', 'string', 'max:20', Rule::unique('su_users', 'phone')->ignore($user->id)],
        ];

        if ($request->filled('password')) {
            $rules['password'] = ['required', 'confirmed', 'min:8'];
        }

        $validated = $request->validate($rules);

        $user->update([
            'first_name' => $validated['first_name'],
            'last_name'  => $validated['last_name'] ?? null,
            'phone'      => $validated['phone'] ?? null,
        ]);

        if ($request->filled('password')) {
            $user->password = Hash::make($request->password);
            $user->save();
        }

        return redirect()->route('client.settings.account')
            ->with('success', 'Your account details have been updated.');
    }
}
