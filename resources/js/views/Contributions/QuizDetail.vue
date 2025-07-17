<script setup>
import { ref, reactive, onMounted } from 'vue';
import { useRoute } from 'vue-router';

import StatCard from '../../components/StatCard.vue';
import PercentageReport from './../Report/Percentage.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import ButtonSecondary from '../../components/ButtonSecondary.vue';
import Loader from '../../components/Loader.vue';

const route = useRoute();
const quizId = Number(route.params.id);
const quizStats = ref([]);
const quizDetails = ref([]);
const statsData = ref({});
const isLoading = ref(true);
const statsLoading = ref(false);
const filterData = reactive({
    difficultyLevel: '',
    userType: ''
});

const viewStats = async () => {
    statsLoading.value = true;
    try {
        const statsResponse = await axios.get(`/quizzes/${quizId}/stats`, {
            params: {
                difficulty_level: filterData.difficultyLevel,
                user_type: filterData.userType
            }
        });
        statsData.value = statsResponse.data;
        statsLoading.value = false;
    } catch (error) {
        console.error('Error fetching report: ', error);
    }
}

onMounted(async () => {
    try {
        const { data } = await axios.get(`/contributions/quizzes/${quizId}`);
        const { quiz_stats, quiz_details } = data;

        quizStats.value = quiz_stats;
        quizDetails.value = quiz_details;
        isLoading.value = false;
        viewStats();
    } catch (error) {
        console.error('Error fetching contributions quiz data: ', error);
    }
});
</script>

<template>
    <Loader v-if="isLoading" />
    <div v-else>
        <div>
            <div class="flex gap-2 items-center">
                <h1 class="text-3xl flex-1">{{ quizDetails.title }}</h1>
                <router-link :to="`/quiz/edit/${quizId}`">
                    <ButtonPrimary>Edit</ButtonPrimary>
                </router-link>
            </div>
            <div class="my-5">
                <div class="grid gap-4 grid-cols-2 sm:grid-cols-2 lg:grid-cols-3 lg:grid-cols-6">
                    <StatCard label="Seconds" :value="Number(quizDetails.time)" />
                    <StatCard label="plays" :value="quizStats.plays" />
                    <StatCard label="likes" :value="quizStats.likes" />
                    <StatCard label="dislikes" :value="quizStats.dislikes" />
                    <StatCard label="comments" :value="quizStats.comments" />
                    <StatCard :label="'stars out of ' + quizStats.ratings + (1 === quizStats.ratings ? ' rating' : ' ratings')"
                        :value="quizStats.avg_rating" />
                </div>
            </div>
        </div>
        <div class="flex gap-3 py-5 justify-end">
            <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                v-model="filterData.difficultyLevel">
                <option value="">All levels</option>
                <option v-if="quizDetails.easy" value="easy">Easy</option>
                <option v-if="quizDetails.medium" value="medium">Medium</option>
                <option v-if="quizDetails.hard" value="hard">Hard</option>
                <option v-if="quizDetails.expert" value="expert">Expert</option>
            </select>
            <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer" v-model="filterData.userType">
                <option value="">All users</option>
                <option value="guests">Guests</option>
                <option value="members">Members</option>
            </select>
            <ButtonSecondary @click="viewStats">FILTER</ButtonSecondary>
        </div>
        <Loader v-if="statsLoading" />
        <PercentageReport v-else :data="statsData" />
    </div>
</template>