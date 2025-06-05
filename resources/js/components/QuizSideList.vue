<script setup>
const props = defineProps({
    heading: String,
    quizzes: Object
});

const createSlug = (text) => {
    return text.toString().toLowerCase().trim().replace(/[^a-z0-9\s-]/g, '').replace(/\s+/g, '-').replace(/-+/g, '-');
}
</script>

<template>
    <div class="bg-blue-50 border border-blue-300 p-3 mt-5">
        <h1 class="text-xl font-semibold">{{ heading }}</h1>
        <div class="mt-3">
            <router-link v-for="(quiz, key) in quizzes" :key="key"
                :to="'/quiz/play/' + quiz.display_id + '/' + createSlug(quiz.title)">
                <p class="border-t-2 border-blue-300 py-2">{{ quiz.title }}</p>
            </router-link>
        </div>
    </div>
</template>