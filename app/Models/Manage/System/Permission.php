<?php

/* -------------------
   Permission model mapped to su_permissions. Lists the granular
   permissions that roles can be granted through su_role_permissions.
------------------- */

namespace App\Models\Manage\System;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Permission extends Model
{
    use HasFactory;

    protected $table = 'su_permissions';

    protected $guarded = [];
}
