<script setup>
import { ref, onMounted } from 'vue'
import QuizCard from '../components/QuizCard.vue'
import Legend from '../components/Legend.vue'

const featuredQuizzes = ref([])
const latestQuizzes = ref([])

onMounted(async () => {
    try {
        const [featuredResponse, latestResponse] = await Promise.all([
            axios.get('/quizzes/featured'),
            axios.get('/quizzes/latest')
        ]);
        featuredQuizzes.value = featuredResponse.data.data;
        latestQuizzes.value = latestResponse.data;
    } catch (error) {
        console.error('Error fetching quizzes: ', error);
    }
});
</script>
<template>
    <div class="mx-auto">
        <div v-if="featuredQuizzes" class="mb-5">
            <h1 class="text-3xl mb-5">Featured quizzes</h1>
            <div class="grid gap-4 sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3">
                <div v-for="(featuredQuiz, quizId) in featuredQuizzes" :key="quizId">
                    <QuizCard :details="featuredQuiz" />
                </div>
            </div>
        </div>
        <hr class="my-6 border-t-4 border-blue-800">
        <div v-if="latestQuizzes" class="mb-5">
            <h1 class="text-3xl mb-5">Latest quizzes</h1>
            <div class="grid gap-4 sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3">
                <div v-for="(latestQuiz, quizId) in latestQuizzes" :key="quizId">
                    <QuizCard :details="latestQuiz" />
                </div>
            </div>
        </div>
        <Legend />
    </div>
</template>