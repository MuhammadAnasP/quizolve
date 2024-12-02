<script setup>
import { ref, reactive, onMounted, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router';
import { getQuizTypes, getTimes } from '../utils/utils'

import ButtonSecondary from '../components/ButtonSecondary.vue';
import InputField from '../components/InputField.vue';
import Legend from '../components/Legend.vue';
import Loader from '../components/Loader.vue';
import QuizCard from '../components/QuizCard.vue';
import FlashMessage from '../components/FlashMessage.vue';
import Pagination from '../components/Pagination.vue';

const route = useRoute();
const router = useRouter();

const categories = ref([])
const isLoading = ref(true)
const isResultLoading = ref(true)
const quizTypes = getQuizTypes();
const quizDurations = getTimes();
const subCategoryKeyword = ref('')
const subCategoryList = ref([])
const subCategoryAddedList = ref([])
const searchData = reactive({
    keyword: '',
    subCategories: [],
    category: '',
    type: '',
    duration: '',
    time: '',
    variant: ''
})

const searchResults = ref({})
const totalCount = ref(0)
const subcategoryData = ref('')

const searchSubCategory = async () => {
    try {
        if (subCategoryKeyword.value.length >= 3) {
            const subCategoryResponse = await axios.get('/subcategories', {
                params: { keyword: subCategoryKeyword.value }
            })
            subCategoryList.value = subCategoryResponse.data
        } else {
            subCategoryList.value = []
        }
    } catch (error) {
        console.error('Error fetching data: ', error);
    }
}

const manageSubCategory = (title, id) => {
    const existingIndex = subCategoryAddedList.value.findIndex(item => item.id === id);
    if (existingIndex !== -1) {
        subCategoryAddedList.value.splice(existingIndex, 1);
    } else {
        subCategoryAddedList.value.push({ id, title });
    }
}

const doSearch = async (page = 1) => {
    const { data } = await axios.get('/quiz/search', {
        params: { page, request: searchData }
    });
    const { search_results, subcategory_data, total_count } = data;
    searchResults.value = search_results
    subcategoryData.value = subcategory_data
    totalCount.value = total_count
    router.push({ path: '/search', query: { page } });
    isResultLoading.value = false
}

onMounted(async () => {
    try {
        const [categoryResponse] = await Promise.all([
            axios.get('/categories'),
        ]);
        categories.value = categoryResponse.data;
        isLoading.value = false
        const page = parseInt(route.query.page) || 1;
        doSearch(page)
    } catch (error) {
        console.error('Error fetching data: ', error);
    }
});

watch(() => route.query.page, (newPage) => {
    doSearch(parseInt(newPage) || 1);
});
</script>

<template>
    <div class="mb-5">
        <Loader v-if="isLoading" />
        <div v-else>
            <div class="flex flex-col md:flex-row gap-3 py-5 justify-end">
                <InputField v-model="searchData.keyword" class="flex-1" divClass="mb-0" placeholder="Search by keyword" />
                <InputField @input="searchSubCategory" v-model="subCategoryKeyword" class="flex-1" divClass="mb-0"
                    placeholder="Search by subcategory" />
                <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                    v-model="searchData.category">
                    <option value="">All categories</option>
                    <option v-for="(category, key) in categories" :key="key" :value="category.id">{{ category.title }}
                    </option>
                </select>
                <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer" v-model="searchData.type">
                    <option value="">All types</option>
                    <option v-for="(type, key) in quizTypes" :key="key" :value="key">{{ type }}</option>
                </select>
                <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                    v-model="searchData.duration">
                    <option value="">All durations</option>
                    <option v-for="(duration, key) in quizDurations" :key="key" :value="key">{{ duration }}</option>
                </select>
                <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer" v-model="searchData.time">
                    <option value="">All times</option>
                    <option value="day">Last 24 hours</option>
                    <option value="week">Last 7 days</option>
                    <option value="month">Last 30 days</option>
                    <option value="year">Last 12 months</option>
                </select>
                <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                    v-model="searchData.variant">
                    <option value="">All variants</option>
                    <option value="yes">With points</option>
                    <option value="no">Without points</option>
                </select>
                <ButtonSecondary @click="doSearch">FILTER</ButtonSecondary>
            </div>
            <div v-if="subCategoryList.length"
                class="bg-white border border-gray-300 rounded-sm w-full max-h-60 overflow-y-auto mb-5">
                <div v-for="(subCategory, key) in subCategoryList"
                    @click="manageSubCategory(subCategory.title, subCategory.id)" :key="key"
                    class="p-2 hover:bg-gray-100 cursor-pointer w-full flex items-center">
                    {{ subCategory.title }}
                </div>
            </div>

            <div v-if="subCategoryAddedList.length" class="flex flex-wrap gap-4 mb-5">
                <div v-for="(subCategoryAdded, key) in subCategoryAddedList" :key="key"
                    @click="manageSubCategory(subCategoryAdded.title, subCategoryAdded.id)"
                    class="p-2 border-2 border-blue-800 rounded-sm bg-blue-100 cursor-pointer">
                    {{ subCategoryAdded.title }}
                </div>
            </div>

            <hr class="mb-5 border-t-4 border-blue-800">
            <Loader v-if="isResultLoading" />
            <div v-else>
                <div v-if="totalCount">
                    <h1 class="text-lg text-green-600 font-semibold mb-4">{{ 1 === totalCount ? totalCount + ' quiz' :
                        totalCount + ' quizzes' }} found</h1>
                    <div class="grid gap-4 sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3 mt-4">
                        <QuizCard v-for="(searchResult, key) in searchResults.data" :key="key" :details="searchResult" />
                    </div>
                </div>
                <FlashMessage v-else type="error" content="No quizzes found"></FlashMessage>
            </div>
        </div>
    </div>
    <Pagination :currentPage="searchResults.current_page" :lastPage="searchResults.last_page" @page-change="doSearch" />
    <Legend />
</template>