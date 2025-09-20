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
        const response = await axios.get('/participations/quizzes', {
            params: { page }
        });
        participatedQuizzes.value = response.data;
    } catch (error) {
        console.error('Error fetching participated quizzes: ', error);
    } finally {
        isLoading.value = false;
    }
}

const handlePageChange = (page) => {
    router.push({ path: '/participations/quiz', query: { page } });
};

const createSlug = (text) => {
    return text.toString().toLowerCase().trim().replace(/[^a-z0-9\s-]/g, '').replace(/\s+/g, '-').replace(/-+/g, '-');
}

const formatDate = (date_val) => {
    const date = new Date(date_val);
    return date.toLocaleString();
}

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
        return getFormattedTime(parsedData.user_time) + '/' + getFormattedTime(parsedData.total_time);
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
            <h1 class="text-3xl mb-5">Participated quizzes</h1>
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
                    <tr v-for="(userQuiz, key) in participatedQuizzes.data" :key="key"
                        class="odd:bg-white even:bg-gray-100">
                        <td class="p-3">
                            <router-link :to="`/participations/quiz/${userQuiz.id}`">
                                {{ userQuiz.quiz.title }}
                            </router-link>
                        </td>
                        <td class="p-3">{{ userQuiz.level.toUpperCase() }}</td>
                        <td class="p-3">{{ getParticipationData(userQuiz.content) }}</td>
                        <td class="p-3 font-bold">{{ getParticipationData(userQuiz.content, 'score') }}</td>
                        <td class="p-3">{{ formatDate(userQuiz.created_at) }}</td>
                        <td class="p-3 flex justify-end gap-3">
                            <router-link :to="`/participations/quiz/${userQuiz.id}`">
                                <Eye class="w-6 h-6" />
                            </router-link>
                            <router-link
                                :to="`/quiz/play/${userQuiz.quiz.display_id}/${createSlug(userQuiz.quiz.title)}`">
                                <Play />
                            </router-link>
                        </td>
                    </tr>
                    <tr v-if="!isLoading && !participatedQuizzes.data.length">
                        <td class="p-3 text-center" colspan="4">You haven't played any quizzes yet</td>
                    </tr>
                </tbody>
            </table>
        </div>
        <Pagination v-if="!isLoading" :currentPage="participatedQuizzes.current_page"
            :lastPage="participatedQuizzes.last_page" @page-change="handlePageChange" />
    </div>
</template>
