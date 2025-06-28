<script setup>
import { ref, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import QuizCard from '../components/QuizCard.vue';
import FlashMessage from '../components/FlashMessage.vue';
import Pagination from '../components/Pagination.vue';
import Legend from '../components/Legend.vue';
import Loader from '../components/Loader.vue';

const route = useRoute();
const router = useRouter();

const featuredQuizzes = ref({
    data: [],
    current_page: 1,
    last_page: 1
});
const isLoading = ref(true);

const fetchQuizzes = async (page = 1) => {
    isLoading.value = true;
    try {
        const response = await axios.get('/quizzes/featured', {
            params: { page }
        });
        featuredQuizzes.value = response.data;
    } catch (error) {
        console.error('Error fetching featured quizzes: ', error);
    } finally {
        isLoading.value = false;
    }
};

const handlePageChange = (page) => {
    router.push({ path: '/featured', query: { page } });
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
        <div class="mb-5">
            <h1 class="text-3xl mb-5">Featured quizzes</h1>
            <Loader v-if="isLoading" />
            <div v-else>
                <div v-if="featuredQuizzes.data.length"
                    class="grid gap-4 sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-3">
                    <div v-for="(featuredQuiz, quizId) in featuredQuizzes.data" :key="quizId">
                        <QuizCard :details="featuredQuiz" />
                    </div>
                </div>
                <div v-else>
                    <FlashMessage type="error" content="No quizzes found" />
                </div>
            </div>
        </div>
        <Pagination v-if="!isLoading" :currentPage="featuredQuizzes.current_page" :lastPage="featuredQuizzes.last_page"
            @page-change="handlePageChange" />
        <Legend />
    </div>
</template>
