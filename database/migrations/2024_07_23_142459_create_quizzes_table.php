<?php

use App\Models\Category;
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
        Schema::create('quizzes', function (Blueprint $table) {
            $table->id();
            $table->unsignedInteger('display_id')->unique();
            $table->foreignIdFor(User::class);
            $table->foreignIdFor(Category::class);
            $table->string('title');
            $table->string('description', 1000);
            $table->string('type', 30);
            $table->tinyInteger('options_count');
            $table->tinyInteger('max_attempts');
            $table->string('time', 10);
            $table->boolean('rich_question');
            $table->boolean('shuffle_question');
            $table->boolean('level_one');
            $table->boolean('level_two');
            $table->boolean('level_three');
            $table->boolean('level_four');
            $table->boolean('points_eligibility');
            $table->tinyInteger('points_level_one');
            $table->tinyInteger('points_level_two');
            $table->tinyInteger('points_level_three');
            $table->tinyInteger('points_level_four');
            $table->tinyInteger('points_drop_percentage');
            $table->boolean('featured');
            $table->boolean('private');
            $table->boolean('hide_results');
            $table->boolean('locked');
            $table->integer('plays');
            $table->string('status', 10);
            $table->text('configuration')->nullable();
            $table->string('tags', 400);
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('quizzes');
    }
};
