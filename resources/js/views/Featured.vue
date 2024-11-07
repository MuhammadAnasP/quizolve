<script setup>
import { ref, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import QuizCard from '../components/QuizCard.vue';
import Pagination from '../components/Pagination.vue';
import Legend from '../components/Legend.vue';

const route = useRoute();
const router = useRouter();

const featuredQuizzes = ref({
    data: [],
    current_page: 1,
    last_page: 1
});

const fetchQuizzes = async (page = 1) => {
    try {
        const response = await axios.get('/quizzes/featured', {
            params: { page }
        });
        featuredQuizzes.value = response.data;
        router.push({ path: '/featured', query: { page } });
    } catch (error) {
        console.error('Error fetching featured quizzes: ', error);
    }
};

onMounted(() => {
    const page = parseInt(route.query.page) || 1;
    fetchQuizzes(page);
});

watch(() => route.query.page, (newPage) => {
    fetchQuizzes(parseInt(newPage) || 1);
});
</script>

<template>
    <div class="mx-auto">
        <div v-if="featuredQuizzes" class="mb-5">
            <h1 class="text-3xl mb-5">Featured quizzes</h1>
            <div class="grid gap-4 sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3">
                <div v-for="(featuredQuiz, quizId) in featuredQuizzes.data" :key="quizId">
                    <QuizCard :details="featuredQuiz" />
                </div>
            </div>
        </div>
        <Pagination :currentPage="featuredQuizzes.current_page" :lastPage="featuredQuizzes.last_page"
            @page-change="fetchQuizzes" />
        <Legend />
    </div>
</template>