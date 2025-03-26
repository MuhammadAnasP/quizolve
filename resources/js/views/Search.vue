<script setup>
import { ref, reactive, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { getQuizTypes, getTimes } from '../utils/utils'

import InputField from '../components/InputField.vue';
import ButtonSecondary from '../components/ButtonSecondary.vue';
import QuizCard from '../components/QuizCard.vue';
import FlashMessage from '../components/FlashMessage.vue';
import Pagination from '../components/Pagination.vue';
import Legend from '../components/Legend.vue';
import Loader from '../components/Loader.vue';

const route = useRoute();
const router = useRouter();

const filteredQuizzes = ref({
    data: [],
    current_page: 1,
    last_page: 1
});
const totalCount = ref(0);
const categories = ref([]);

const searchData = reactive({
    keyword: '',
    subCategories: [],
    category: '',
    type: '',
    time: '',
    period: '',
    points: ''
});

const isLoading = ref(true);
const isResultLoading = ref(false);

const fetchQuizzes = async (page = 1, filter = false) => {
    if (filter) {
        page = 1;
    }
    isResultLoading.value = true;
    try {
        const params = new URLSearchParams({
            page,
            ...searchData
        });
        const response = await axios.get(`/quizzes/search?${params.toString()}`);
        filteredQuizzes.value = response.data.search_results;
        totalCount.value = response.data.total_count;
        router.push({ path: '/search', query: { ...searchData, page } });
        isResultLoading.value = false;
    } catch (error) {
        console.error('Error fetching quizzes: ', error);
    }
};

onMounted(() => {
    axios.get('/categories')
        .then(categoryResponse => {
            categories.value = categoryResponse.data;
            isLoading.value = false;
        })
        .catch(error => {
            console.error('Error fetching categories:', error);
        });

    const { page = 1, keyword, category, type, time, period, points } = route.query;
    searchData.keyword = keyword || '';
    searchData.category = category || '';
    searchData.type = type || '';
    searchData.time = time || '';
    searchData.period = period || '';
    searchData.points = points || '';

    fetchQuizzes(Number(page));
});

watch(route, () => {
    const { page = 1, keyword, category, type, time, period, points } = route.query;
    searchData.keyword = keyword || '';
    searchData.category = category || '';
    searchData.type = type || '';
    searchData.time = time || '';
    searchData.period = period || '';
    searchData.points = points || '';

    fetchQuizzes(Number(page));
});
</script>

<template>
    <div class="mx-auto">
        <div class="mb-5">
            <Loader v-if="isLoading" />
            <div v-else>
                <h1 class="text-3xl mb-5">Quizzes</h1>
                <div class="flex flex-col lg:flex-row gap-3 py-5 justify-end">
                    <InputField v-model="searchData.keyword" class="flex-1" divClass="mb-0" :inline="true"
                        placeholder="Search by keyword" />
                    <!-- <InputField @input="searchSubCategory" v-model="subCategoryKeyword" class="flex-1" divClass="mb-0"
                        placeholder="Search by subcategory" /> -->
                    <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                        v-model="searchData.category">
                        <option value="">All categories</option>
                        <option v-for="(category, key) in categories" :key="key" :value="category.id">{{ category.title }}
                        </option>
                    </select>
                    <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                        v-model="searchData.type">
                        <option value="">All types</option>
                        <option v-for="(type, key) in getQuizTypes()" :key="key" :value="key">{{ type }}</option>
                    </select>
                    <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                        v-model="searchData.time">
                        <option value="">All durations</option>
                        <option v-for="(time, key) in getTimes()" :key="key" :value="key">{{ time }}</option>
                    </select>
                    <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                        v-model="searchData.period">
                        <option value="">All times</option>
                        <option value="day">Last 24 hours</option>
                        <option value="week">Last 7 days</option>
                        <option value="month">Last 30 days</option>
                        <option value="year">Last 12 months</option>
                    </select>
                    <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                        v-model="searchData.points">
                        <option value="">All variants</option>
                        <option value="yes">With points</option>
                        <option value="no">Without points</option>
                    </select>
                    <ButtonSecondary @click="fetchQuizzes(1, true)">FILTER</ButtonSecondary>
                </div>
                <hr class="mb-5 border-t-4 border-blue-800">
                <Loader v-if="isResultLoading" />
                <div v-else>
                    <div v-if="filteredQuizzes.data.length">
                        <h1 class="text-lg text-green-600 font-semibold mb-4">
                            {{ totalCount + (1 === totalCount ? ' quiz' : ' quizzes') }} found
                        </h1>
                        <div class="grid gap-4 sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-3">
                            <div v-for="(featuredQuiz, quizId) in filteredQuizzes.data" :key="quizId">
                                <QuizCard :details="featuredQuiz" />
                            </div>
                        </div>
                    </div>
                    <div v-else>
                        <FlashMessage type="error" content="No quizzes found" />
                    </div>
                </div>
            </div>
            <Pagination v-if="!isResultLoading" :currentPage="filteredQuizzes.current_page"
                :lastPage="filteredQuizzes.last_page" @page-change="fetchQuizzes" />
            <Legend />
        </div>
    </div>
</template>