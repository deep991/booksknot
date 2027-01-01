<?php

use Illuminate\\Support\\Facades\\Artisan;

Artisan::command('booksknot:about', function () {
    $this->comment('Booksknot — exam preparation and mock tests.');
})->purpose('Display Booksknot application information');
