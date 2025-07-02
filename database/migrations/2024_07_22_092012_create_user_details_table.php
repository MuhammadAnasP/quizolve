<?php

use App\Models\User;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('user_details', function (Blueprint $table) {
            $table->id();
            $table->foreignIdFor(User::class);
            $table->string('description', 400)->nullable();
            $table->string('gender', 10);
            $table->string('dob_year', 5);
            $table->string('city', 50);
            $table->string('country', 50);
            $table->string('preference', 1000);
            $table->float('points');
            $table->smallInteger('level');
            $table->smallInteger('activity_points');
            $table->smallInteger('grade');
            $table->string('image');
            $table->string('status', 20);
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('user_details');
    }
};
