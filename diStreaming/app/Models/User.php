<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;

class User extends Authenticatable
{
    use HasFactory, Notifiable;

    protected $table = 'users';
    protected $primaryKey = 'id_user';
    public $timestamps = false;

    protected $fillable = [
        'username',
        'pass'
    ];

    protected $hidden = [
        'pass'
    ];

    //Relasi many to many dengan Movie melalui tabel watch
    public function movies()
    {
        return $this->belongsToMany(
            Movie::class,
            'watch',
            'id_user',
            'id_movie',
            'id_user',
            'id_movie'
        );
    }
}