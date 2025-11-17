<script setup>
import { ref, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import QuizCard from '../components/QuizCard.vue';
import ButtonSecondary from '../components/ButtonSecondary.vue';
import FlashMessage from '../components/FlashMessage.vue';
import Pagination from '../components/Pagination.vue';
import Legend from '../components/Legend.vue';
import Loader from '../components/Loader.vue';

const route = useRoute();
const router = useRouter();

const handpickedQuizzes = ref({
    data: [],
    current_page: 1,
    last_page: 1
});
const noSubCategotyMatch = ref(false);

const filter = ref('subcategory');
const isLoading = ref(true);

const fetchQuizzes = async (page = 1) => {
    isLoading.value = true;
    try {
        const response = await axios.get('/quizzes/handpicked', {
            params: { page, filter: filter.value }
        });
        handpickedQuizzes.value = response.data.handpicked_quizzes;
        noSubCategotyMatch.value = response.data.no_subcategory_matches;
    } catch (error) {
        console.error('Error fetching handpicked quizzes: ', error);
    } finally {
        isLoading.value = false;
    }
};

const handlePageChange = (page) => {
    router.push({ path: '/handpicked', query: { page } });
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
    <div class="lg:flex items-center justify-between">
        <h1 class="text-3xl mb-5 hidden lg:block">Quizzes for you</h1>
        <div class="flex gap-3 py-5 justify-end">
            <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer" v-model="filter">
                <option value="subcategory">Based on subcategory</option>
                <option value="category">Based on category</option>
            </select>
            <ButtonSecondary @click="fetchQuizzes">FILTER</ButtonSecondary>
        </div>
    </div>
    <div class="mx-auto">
        <div class="mb-5">
            <Loader v-if="isLoading" />
            <div v-else>
                <p v-if="noSubCategotyMatch" class="mb-2 text-orange-600 font-semibold">
                    <span class="font-bold">NOTE:</span>
                    We could not find quizzes matching your subcategory preferences. You can set it from
                    <router-link to="/my-profile/edit/preferences"
                        class="text-blue-700 hover:underline">here</router-link>.
                </p>
                <div v-if="handpickedQuizzes.data.length"
                    class="grid gap-4 sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-3">
                    <div v-for="(handpickedQuiz, quizId) in handpickedQuizzes.data" :key="quizId">
                        <QuizCard :details="handpickedQuiz" />
                    </div>
                </div>
                <div v-else>
                    <FlashMessage type="error" content="No quizzes found" />
                </div>
            </div>
        </div>
        <Pagination v-if="!isLoading" :currentPage="handpickedQuizzes.current_page"
            :lastPage="handpickedQuizzes.last_page" @page-change="handlePageChange" />
        <Legend />
    </div>
</template>
