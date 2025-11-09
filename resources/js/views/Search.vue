<script setup>
import { ref, reactive, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { getQuizTypes, getTimes } from '../utils/utils';

import InputField from '../components/InputField.vue';
import InputSearchField from '../components/InputSearchField.vue';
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
const filterUser = ref({});

const searchData = reactive({
    keyword: '',
    category: '',
    subCategories: [],
    type: '',
    time: '',
    period: '',
    points: '',
    user: ''
});

const selectedSubcategories = ref([]);
const selectedSubcategoryObjects = ref([]);
const prefilledSubcategoryOptions = ref([]);

const isLoading = ref(true);
const isResultLoading = ref(true);
const isSubcategoryReady = ref(false);

const fetchSubcategoriesByIds = async (ids = []) => {
    if (!ids.length) return [];
    try {
        const response = await axios.get('/subcategories', {
            params: { ids: ids.join(',') }
        });
        return response.data.map(sub => ({
            id: String(sub.id),
            title: sub.title
        }));
    } catch (error) {
        console.error('Failed to fetch subcategory details:', error);
        return ids.map(id => ({ id, title: `Subcategory ${id}` }));
    }
};

const updateSelectedSubcategories = async (ids) => {
    selectedSubcategories.value = ids;
    selectedSubcategoryObjects.value = await fetchSubcategoriesByIds(ids);
    prefilledSubcategoryOptions.value = [...selectedSubcategoryObjects.value];
};

const fetchQuizzes = async (page = 1) => {
    isResultLoading.value = true;
    try {
        const params = new URLSearchParams({
            page,
            keyword: searchData.keyword,
            category: searchData.category,
            type: searchData.type,
            time: searchData.time,
            period: searchData.period,
            points: searchData.points,
            user: searchData.user
        });

        if (selectedSubcategories.value.length) {
            params.set('subCategories', selectedSubcategories.value.join(','));
        }

        const response = await axios.get(`/quizzes/search?${params.toString()}`);
        filteredQuizzes.value = response.data.search_results;
        totalCount.value = response.data.total_count;
        filterUser.value = response.data.filter_user;
    } catch (error) {
        console.error('Error fetching quizzes:', error);
    } finally {
        isResultLoading.value = false;
    }
};

const applyFilters = async () => {
    searchData.subCategories = [...selectedSubcategories.value];

    await router.push({
        path: '/search',
        query: {
            ...searchData,
            subCategories: selectedSubcategories.value.join(','),
            page: 1
        }
    });
};

const handlePageChange = async (page) => {
    await router.push({
        path: '/search',
        query: {
            ...route.query,
            page
        }
    });
};

const updateSearchDataFromRoute = async () => {
    const {
        keyword,
        category,
        subCategories,
        type,
        time,
        period,
        points,
        user
    } = route.query;

    searchData.keyword = keyword || '';
    searchData.category = category || '';
    searchData.type = type || '';
    searchData.time = time || '';
    searchData.period = period || '';
    searchData.points = points || '';
    searchData.user = user || '';

    let subCatIds = [];
    if (Array.isArray(subCategories)) {
        subCatIds = subCategories;
    } else if (typeof subCategories === 'string' && subCategories.length) {
        subCatIds = subCategories.split(',');
    }

    isSubcategoryReady.value = false;
    await updateSelectedSubcategories(subCatIds);
    isSubcategoryReady.value = true;
};

const removeUserFilter = async () => {
    searchData.user = '';
    const newQuery = { ...route.query };
    delete newQuery.user;

    await router.push({
        path: '/search',
        query: {
            ...newQuery,
            page: 1
        }
    });
};

watch(route, async () => {
    await updateSearchDataFromRoute();
    await fetchQuizzes(Number(route.query.page) || 1);
});

watch(selectedSubcategories, (newVal) => {
    searchData.subCategories = [...newVal];
}, { deep: true });

onMounted(async () => {
    try {
        const categoryResponse = await axios.get('/categories');
        categories.value = categoryResponse.data;
    } catch (error) {
        console.error('Error fetching categories:', error);
    } finally {
        isLoading.value = false;
    }

    await updateSearchDataFromRoute();
    await fetchQuizzes(Number(route.query.page) || 1);
});
</script>

<template>
    <div class="mx-auto">
        <Loader v-if="isLoading || !isSubcategoryReady" />

        <div v-else>
            <h1 class="text-3xl">Quizzes</h1>
            <p v-if="filterUser && !isResultLoading" class="my-2 text-green-600 font-semibold">
                Displaying the quizzes created by
                <router-link :to="'/profile/' + filterUser.display_id + '/' + $createSlug(filterUser.username)"
                    class="text-blue-700 font-semibold hover:underline">
                    {{ filterUser.username }}
                </router-link>.
                To remove the user filter,
                <span class="font-bold hover:underline cursor-pointer text-red-500" @click="removeUserFilter">click
                    here</span>.
            </p>
            <div class="flex flex-col lg:flex-row gap-3 py-5 justify-end">
                <InputField v-model="searchData.keyword" class="flex-1" divClass="mb-0" :inline="true"
                    placeholder="Search by keyword" />

                <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                    v-model="searchData.category">
                    <option value="">All categories</option>
                    <option v-for="(category, key) in categories" :key="key" :value="category.id">
                        {{ category.title }}
                    </option>
                </select>

                <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                    v-model="searchData.type">
                    <option value="">All types</option>
                    <option v-for="(type, key) in getQuizTypes()" :key="key" :value="key">
                        {{ type }}
                    </option>
                </select>

                <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                    v-model="searchData.time">
                    <option value="">All durations</option>
                    <option v-for="(time, key) in getTimes()" :key="key" :value="key">
                        {{ time }}
                    </option>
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

                <ButtonSecondary @click="applyFilters">
                    <!-- <svg xmlns="http://www.w3.org/2000/svg" class="w-4 h-4  inline" fill="none" viewBox="0 0 24 24"
                        stroke="currentColor" stroke-width="2">
                        <path stroke-linecap="round" stroke-linejoin="round"
                            d="M3 4a1 1 0 011-1h16a1 1 0 011 1v2a1 1 0 01-.293.707L15 13.414V19a1 1 0 01-.553.894l-4 2A1 1 0 019 21v-7.586L3.293 6.707A1 1 0 013 6V4z" />
                    </svg> -->
                    FILTER
                </ButtonSecondary>
            </div>

            <InputSearchField v-model="selectedSubcategories" :prefill-options="prefilledSubcategoryOptions"
                :selected-options="selectedSubcategoryObjects" api-endpoint="/api/subcategories"
                placeholder="Search subcategories" inputClass="subcategory-search-input"
                @update:selected-options="selectedSubcategoryObjects = $event" />

            <hr class="mb-5 border-t-4 border-blue-800" />

            <Loader v-if="isResultLoading" />
            <div v-else>
                <div v-if="filteredQuizzes.data.length">
                    <h1 class="text-lg text-green-600 font-semibold mb-4">
                        {{ $formatNumber(totalCount) }} {{ totalCount === 1 ? 'quiz' : 'quizzes' }} found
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
            :lastPage="filteredQuizzes.last_page" @page-change="handlePageChange" />

        <Legend />
    </div>
</template>