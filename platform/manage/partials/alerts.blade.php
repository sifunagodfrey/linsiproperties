{{-- -------------------
     Admin flash alerts - success, error and validation messages
------------------- --}}
@if (session('success'))
    <div class="mb-6 rounded-[11px] border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-900">
        <i class="fa-solid fa-circle-check mr-1"></i> {{ session('success') }}
    </div>
@endif

@if (session('error'))
    <div class="mb-6 rounded-[11px] border border-rose-200 bg-rose-50 px-4 py-3 text-sm text-rose-800">
        <i class="fa-solid fa-circle-exclamation mr-1"></i> {{ session('error') }}
    </div>
@endif

@if ($errors->any())
    <div class="mb-6 rounded-[11px] border border-rose-200 bg-rose-50 px-4 py-3 text-sm text-rose-800">
        <p class="font-semibold mb-1">Please fix the following:</p>
        <ul class="list-disc pl-5 space-y-0.5">
            @foreach ($errors->all() as $error)
                <li>{{ $error }}</li>
            @endforeach
        </ul>
    </div>
@endif
