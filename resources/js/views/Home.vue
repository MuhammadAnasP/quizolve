<script setup>
import { ref, onMounted } from 'vue';
import QuizCard from '../components/QuizCard.vue'
import Legend from '../components/Legend.vue'

const featured_quizzes = ref({});
const latest_quizzes = ref({});

onMounted(async () => {
    try {
        const featured_res = await axios.get('/quizzes/featured');
        featured_quizzes.value = featured_res.data;
        const latest_res = await axios.get('/quizzes/latest');
        latest_quizzes.value = latest_res.data;
    } catch (error) {
        console.error('Error fetching quizzes: ', error);
    }
});
</script>
<template>
    <div class="mx-auto">
        <div v-if="featured_quizzes" class="mb-5">
            <h1 class="text-3xl mb-5">Featured quizzes</h1>
            <div class="grid gap-4 sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3">
                <div v-for="(featured_quiz, f_quiz_id) in featured_quizzes">
                    <QuizCard :details="featured_quiz" />
                </div>
            </div>
        </div>
        <hr class="my-6 border-t-4 border-blue-800">
        <div v-if="latest_quizzes" class="mb-5">
            <h1 class="text-3xl mb-5">Latest quizzes</h1>
            <div class="grid gap-4 sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3">
                <div v-for="(latest_quiz, l_quiz_id) in latest_quizzes">
                    <QuizCard :details="latest_quiz" />
                </div>
            </div>
        </div>
        <Legend />
    </div>
</template>