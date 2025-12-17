<script setup>
import { ref, onMounted } from 'vue';
import QuizCard from '../components/QuizCard.vue';
import Legend from '../components/Legend.vue';
import Loader from '../components/Loader.vue';
import ButtonPrimary from '../components/ButtonPrimary.vue';

const featuredQuizzes = ref([]);
const latestQuizzes = ref([]);
const isLoading = ref(true);

onMounted(async () => {
    try {
        const [featuredResponse, latestResponse] = await Promise.all([
            axios.get('/quizzes/featured'),
            axios.get('/quizzes/latest')
        ]);
        featuredQuizzes.value = featuredResponse.data.data;
        latestQuizzes.value = latestResponse.data;
        isLoading.value = false;
    } catch (error) {
        console.error('Error fetching quizzes: ', error);
    }
});
</script>

<template>
    <Loader v-if="isLoading" />
    <div v-else class="mx-auto">
        <div class="mb-5">
            <div class="hidden lg:flex gap-2 items-center mb-5">
                <h1 class="flex-1 text-3xl">Featured quizzes</h1>
                <router-link to="/featured">
                    <ButtonPrimary>View all</ButtonPrimary>
                </router-link>
            </div>
            <h1 class="lg:hidden text-3xl mb-5">Featured quizzes</h1>
            <div class="grid gap-4 sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-3">
                <div v-for="(featuredQuiz, quizId) in featuredQuizzes" :key="quizId">
                    <QuizCard :details="featuredQuiz" />
                </div>
            </div>
        </div>
        <div class="lg:hidden">
            <router-link to="/featured">
                <ButtonPrimary>Load more</ButtonPrimary>
            </router-link>
        </div>
        <hr class="my-6 border-t-4 border-blue-800">
        <div class="mb-5">
            <div class="hidden lg:flex gap-2 items-center mb-5">
                <h1 class="flex-1 text-3xl">Latest quizzes</h1>
                <router-link to="/explore">
                    <ButtonPrimary>View all</ButtonPrimary>
                </router-link>
            </div>
            <h1 class="lg:hidden text-3xl mb-5">Latest quizzes</h1>
            <div class="grid gap-4 sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-3">
                <div v-for="(latestQuiz, quizId) in latestQuizzes" :key="quizId">
                    <QuizCard :details="latestQuiz" />
                </div>
            </div>
        </div>
        <div class="lg:hidden">
            <router-link to="/explore">
                <ButtonPrimary>Load more</ButtonPrimary>
            </router-link>
        </div>
        <Legend />
    </div>
</template>