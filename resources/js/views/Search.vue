<script setup>
import { ref, reactive, onMounted } from 'vue'
import { getQuizTypes, getTimes } from '../utils/utils'

import ButtonSecondary from '../components/ButtonSecondary.vue';
import InputField from '../components/InputField.vue';
import Legend from '../components/Legend.vue';
import Loader from '../components/Loader.vue';
import FlashMessage from '../components/FlashMessage.vue';

const categories = ref([])
const isLoading = ref(true)
const quizTypes = getQuizTypes();
const quizDurations = getTimes();
const searchData = reactive({
    keyword: '',
    subCategory: [],
    category: '',
    type: '',
    duration: '',
    time: '',
    variant: ''
})

onMounted(async () => {
    try {
        const [categoryResponse] = await Promise.all([
            axios.get('/categories'),
        ]);
        categories.value = categoryResponse.data;
        isLoading.value = false
    } catch (error) {
        console.error('Error fetching data: ', error);
    }
});
</script>

<template>
    <div class="mb-5">
        <Loader v-if="isLoading" />
        <div v-else>
            <div class="flex flex-col md:flex-row gap-3 py-5 justify-end">
                <InputField v-model="searchData.keyword" class="flex-1" placeholder="Search by keyword" />
                <InputField v-model="searchData.subCategory" placeholder="Search by subcategory" />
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
                <ButtonSecondary>FILTER</ButtonSecondary>
            </div>
            <hr class="mb-5 border-t-4 border-blue-800">
            <FlashMessage type="error" content="No quizzes found"></FlashMessage>
        </div>
    </div>
    <Legend />
</template>