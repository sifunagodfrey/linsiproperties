<?php

/* -------------------
   Admin agent controller. Manages the public agent profiles that
   sit on top of staff user accounts, including photo, bio and public
   contact details.
------------------- */

namespace App\Http\Controllers\Manage;

use App\Http\Controllers\Controller;
use App\Models\Core\AgentProfile;
use App\Models\User;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Illuminate\View\View;

class AgentsController extends Controller
{
    public function index(): View
    {
        $agents = AgentProfile::with('user')
            ->withCount('properties')
            ->orderBy('display_name')
            ->paginate(20);

        // ---------------
        // Staff accounts that do not yet have a public profile, offered
        // in the create form.
        // ---------------
        $usersWithoutProfile = User::whereHas('roles', fn ($q) => $q->whereIn('slug', ['agent', 'admin', 'super_admin']))
            ->whereDoesntHave('agentProfile')
            ->orderBy('first_name')
            ->get();

        return view('manage.agents.index', compact('agents', 'usersWithoutProfile'));
    }

    public function edit(int $id): View
    {
        $agent = AgentProfile::with('user')->findOrFail($id);

        return view('manage.agents.edit', compact('agent'));
    }

    public function store(Request $request): RedirectResponse
    {
        $data = $request->validate([
            'user_id'      => 'required|exists:su_users,id|unique:su_agent_profiles,user_id',
            'display_name' => 'required|string|max:150',
        ]);

        AgentProfile::create([
            'user_id'      => $data['user_id'],
            'display_name' => $data['display_name'],
            'slug'         => $this->uniqueSlug($data['display_name']),
            'is_active'    => true,
        ]);

        return redirect()->route('manage.agents.index')
            ->with('success', 'Agent profile created. You can now add their photo and details.');
    }

    public function update(Request $request, int $id): RedirectResponse
    {
        $agent = AgentProfile::findOrFail($id);

        $data = $request->validate([
            'display_name'     => 'required|string|max:150',
            'bio'              => 'nullable|string',
            'license_number'   => 'nullable|string|max:80',
            'years_experience' => 'nullable|integer|min:0|max:80',
            'phone_public'     => 'nullable|string|max:30',
            'email_public'     => 'nullable|email|max:200',
            'whatsapp'         => 'nullable|string|max:30',
            'website'          => 'nullable|url|max:300',
            'facebook'         => 'nullable|url|max:300',
            'instagram'        => 'nullable|url|max:300',
            'is_active'        => 'nullable|boolean',
            'profile_photo'    => 'nullable|image|mimes:jpg,jpeg,png,webp|max:3072',
        ]);

        $payload = collect($data)->except('profile_photo')->toArray();
        $payload['is_active'] = $request->boolean('is_active');

        if ($data['display_name'] !== $agent->display_name) {
            $payload['slug'] = $this->uniqueSlug($data['display_name'], $agent->id);
        }

        if ($request->hasFile('profile_photo')) {
            $destination = public_path('uploads/agents');
            if (! is_dir($destination)) {
                mkdir($destination, 0755, true);
            }

            $file = $request->file('profile_photo');
            $filename = time() . '_' . Str::random(8) . '.' . $file->getClientOriginalExtension();
            $file->move($destination, $filename);

            if ($agent->profile_photo && file_exists(public_path($agent->profile_photo))) {
                @unlink(public_path($agent->profile_photo));
            }

            $payload['profile_photo'] = 'uploads/agents/' . $filename;
        }

        $agent->update($payload);

        return redirect()->route('manage.agents.index')
            ->with('success', 'Agent profile updated.');
    }

    public function destroy(int $id): RedirectResponse
    {
        $agent = AgentProfile::withCount('properties')->findOrFail($id);

        if ($agent->properties_count > 0) {
            return back()->with('error', 'Reassign this agent\'s listings before deleting the profile.');
        }

        if ($agent->profile_photo && file_exists(public_path($agent->profile_photo))) {
            @unlink(public_path($agent->profile_photo));
        }

        $agent->delete();

        return back()->with('success', 'Agent profile deleted.');
    }

    private function uniqueSlug(string $name, ?int $ignoreId = null): string
    {
        $base = Str::slug($name);
        $slug = $base;
        $i = 2;
        while (AgentProfile::where('slug', $slug)->when($ignoreId, fn ($q) => $q->where('id', '!=', $ignoreId))->exists()) {
            $slug = $base . '-' . $i++;
        }
        return $slug;
    }
}
