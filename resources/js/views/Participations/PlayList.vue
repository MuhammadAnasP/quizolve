<script setup>
import { ref, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import Pagination from '../../components/Pagination.vue';
import Loader from '../../components/Loader.vue';
import Eye from '../../components/icons/Eye.vue';
import Play from '../../components/icons/Play.vue';

const route = useRoute();
const router = useRouter();

const participatedQuizzes = ref({
    data: [],
    current_page: 1,
    last_page: 1
});
const isLoading = ref(true);

const fetchQuizzes = async (page = 1) => {
    isLoading.value = true;
    try {
        const response = await axios.get('/participations/plays', {
            params: { page }
        });
        participatedQuizzes.value = response.data;
    } catch (error) {
        console.error('Error fetching participated plays: ', error);
    } finally {
        isLoading.value = false;
    }
}

const handlePageChange = (page) => {
    router.push({ path: '/participations/plays', query: { page } });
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
    fetchQuizzes(page);
});

watch(() => route.query.page, (newPage) => {
    fetchQuizzes(parseInt(newPage) || 1);
});
</script>

<template>
    <div class="mx-auto">
        <div class="mb-5">
            <h1 class="text-3xl mb-2">Participated quizzes</h1>
            <p class="text-sm font-semibold text-slate-400">
                NOTE: If you have played a private quiz that isn’t concluded yet, that attempt will be hidden for now.
                It
                will appear once the quiz ends.
            </p>
            <Loader v-if="isLoading" />
            <div v-else class="overflow-x-auto">
                <table class="w-full text-left text-md border border-black my-5">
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
                        <tr v-for="(userQuiz, key) in participatedQuizzes.data" :key="key"
                            class="odd:bg-white even:bg-gray-100">
                            <td class="p-3">
                                <router-link :to="`/participations/plays/${userQuiz.id}`"
                                    class="font-semibold hover:underline">
                                    {{ userQuiz.quiz.title }}
                                </router-link>
                                <p v-if="userQuiz.quiz.private" class="text-xs text-red-500 font-semibold">
                                    PRIVATE
                                </p>
                            </td>
                            <td class="p-3">{{ $getDifficultyLevels(userQuiz.level).toUpperCase() }}</td>
                            <td class="p-3 font-bold" v-html="getParticipationData(userQuiz.content)"></td>
                            <td class="p-3 font-bold">{{ getParticipationData(userQuiz.content, 'score') }}</td>
                            <td class="p-3">{{ $formatDate(userQuiz.created_at) }}</td>
                            <td class="p-3 align-middle">
                                <div class="flex justify-end items-center gap-3">
                                    <router-link :to="`/participations/plays/${userQuiz.id}`">
                                        <Eye class="w-6 h-6" />
                                    </router-link>
                                    <router-link
                                        :to="`/quiz/play/${userQuiz.quiz.display_id}/${$createSlug(userQuiz.quiz.title)}`">
                                        <Play />
                                    </router-link>
                                </div>
                            </td>
                        </tr>
                        <tr v-if="!isLoading && !participatedQuizzes.data.length">
                            <td class="p-3 text-center" colspan="4">You haven't played any quizzes yet</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
        <Pagination v-if="!isLoading" :currentPage="participatedQuizzes.current_page"
            :lastPage="participatedQuizzes.last_page" @page-change="handlePageChange" />
    </div>
</template>
