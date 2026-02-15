<?php

namespace App\Enums;

enum LoginType : string {
    case APPLE = 'APPLE';
    case GOOGLE = 'GOOGLE';
    case EMAIL = 'EMAIL';
}