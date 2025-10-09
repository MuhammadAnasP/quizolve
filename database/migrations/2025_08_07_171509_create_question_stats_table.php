<?php

use App\Models\Question;
use App\Models\Quiz;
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
        Schema::create('question_stats', function (Blueprint $table) {
            $table->id();
            $table->foreignIdFor(Quiz::class);
            $table->foreignIdFor(Question::class)->nullable();
            $table->string('title', 800);
            $table->integer('total_attempts')->default(0);
            $table->integer('correct_attempts')->default(0);
            $table->integer('total_attempts_level_one')->default(0);
            $table->integer('correct_attempts_level_one')->default(0);
            $table->integer('total_attempts_level_two')->default(0);
            $table->integer('correct_attempts_level_two')->default(0);
            $table->integer('total_attempts_level_three')->default(0);
            $table->integer('correct_attempts_level_three')->default(0);
            $table->integer('total_attempts_level_four')->default(0);
            $table->integer('correct_attempts_level_four')->default(0);

            $table->unique(['quiz_id', 'title']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('question_stats');
    }
};
