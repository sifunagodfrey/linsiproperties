<?php

/* -------------------
   Role model mapped to su_roles. Defines the system roles (super
   admin, admin, agent) and their permissions through su_role_permissions.
------------------- */

namespace App\Models\Users;

use App\Models\Manage\System\Permission;
use Illuminate\Database\Eloquent\Model;

class UserRole extends Model
{
    protected $table = 'su_roles';

    protected $fillable = ['name', 'slug', 'description'];

    // ---------------
    // Relationship: Permissions (many to many via su_role_permissions)
    // ---------------
    public function permissions()
    {
        return $this->belongsToMany(
            Permission::class,
            'su_role_permissions',
            'role_id',
            'permission_id'
        );
    }
}
