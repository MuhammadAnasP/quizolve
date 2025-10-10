<script setup>
import { ref, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import Pagination from '../../components/Pagination.vue';
import Loader from '../../components/Loader.vue';
import Eye from '../../components/icons/Eye.vue';

const route = useRoute();
const router = useRouter();

const displayId = Number(route.params.id);

const quizDetails = ref({});
const quizPlays = ref({
    data: [],
    current_page: 1,
    last_page: 1
});

const isLoading = ref(true);

const fetchPlays = async (page = 1) => {
    isLoading.value = true;
    try {
        const response = await axios.get(`/contributions/quizzes/${displayId}/plays`, {
            params: { page }
        });
        const { quiz_details, user_plays } = response.data;

        quizDetails.value = quiz_details;
        quizPlays.value = user_plays;
    } catch (error) {
        console.error('Error fetching contributed quiz plays: ', error);
    } finally {
        isLoading.value = false;
    }
}

const handlePageChange = (page) => {
    router.push({ path: `/contributions/quiz/${displayId}/plays`, query: { page } });
};

const getFormattedTime = (seconds) => {
    const minutes = Math.floor(seconds / 60);
    seconds = seconds % 60;
    return `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
}

const getParticipationData = (data, type = 'time') => {
    const parsedData = JSON.parse(data);
    if (type === 'score') {
        return parsedData.user_score + '/' + parsedData.total_score;
    } else {
        return '<span class="text-' + (parsedData.time_increased ? 'orange-500' : 'black') + '">' + getFormattedTime(parsedData.user_time) + '/' + getFormattedTime(parsedData.total_time) + '</span>';
    }
}

onMounted(() => {
    const page = parseInt(route.query.page) || 1;
    fetchPlays(page);
});

watch(() => route.query.page, (newPage) => {
    fetchPlays(parseInt(newPage) || 1);
});
</script>

<template>
    <div class="mx-auto">
        <div class="mb-5">
            <h1 class="text-3xl mb-5">{{ quizDetails.title }}</h1>
            <Loader v-if="isLoading" />
            <table v-else class="w-full text-left text-md border border-black my-5">
                <thead class="text-gray-700 bg-gray-200">
                    <tr>
                        <th class="p-3">Title</th>
                        <th class="p-3">Level</th>
                        <th class="p-3">Time</th>
                        <th class="p-3">Score</th>
                        <th class="p-3" colspan="2">Date</th>
                    </tr>
                </thead>
                <tbody class="p-3">
                    <tr v-for="(quizPlay, key) in quizPlays.data" :key="key" class="odd:bg-white even:bg-gray-100">
                        <td class="p-3">
                            <p v-if="'Guest' === quizPlay.username">-</p>
                            <router-link v-else
                                :to="'/profile/' + quizPlay.display_id + '/' + $createSlug(quizPlay.username)"
                                class="text-blue-700 font-semibold hover:underline">
                                {{ quizPlay.username }}
                            </router-link>
                        </td>
                        <td class="p-3">{{ $getDifficultyLevels(quizPlay.level).toUpperCase() }}</td>
                        <td class="p-3 font-bold" v-html="getParticipationData(quizPlay.content)"></td>
                        <td class="p-3 font-bold">{{ getParticipationData(quizPlay.content, 'score') }}</td>
                        <td class="p-3">{{ $formatDate(quizPlay.created_at) }}</td>
                        <td class="p-3 align-middle">
                            <div class="flex justify-end items-center gap-3">
                                <router-link :to="`/contributions/quiz/plays/${quizPlay.id}`">
                                    <Eye class="w-6 h-6" />
                                </router-link>
                            </div>
                        </td>
                    </tr>
                    <tr v-if="!isLoading && !quizPlays.data.length">
                        <td class="p-3 text-center" colspan="4">YThis quiz hasn’t been played yet</td>
                    </tr>
                </tbody>
            </table>
        </div>
        <Pagination v-if="!isLoading" :currentPage="quizPlays.current_page" :lastPage="quizPlays.last_page"
            @page-change="handlePageChange" />
    </div>
</template>
