<script setup>
import { ref, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import Pagination from '../../components/Pagination.vue';
import Loader from '../../components/Loader.vue';
import Eye from '../../components/icons/Eye.vue';
import Pencil from '../../components/icons/Pencil.vue';

const route = useRoute();
const router = useRouter();

const contributedQuizzes = ref({
    data: [],
    current_page: 1,
    last_page: 1
});
const isLoading = ref(true);

const fetchQuizzes = async (page = 1) => {
    isLoading.value = true;
    try {
        const response = await axios.get('/contributions/quizzes', {
            params: { page }
        });
        contributedQuizzes.value = response.data;
    } catch (error) {
        console.error('Error fetching contributed quizzes: ', error);
    } finally {
        isLoading.value = false;
    }
}

const handlePageChange = (page) => {
    router.push({ path: '/contributions/quiz', query: { page } });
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
            <h1 class="text-3xl mb-5">Contributed quizzes</h1>
            <Loader v-if="isLoading" />
            <div v-else class="overflow-x-auto">
                <table class="w-full text-left text-md border border-black my-5">
                    <thead class="text-gray-700 bg-gray-200">
                        <tr>
                            <th class="p-3">Title</th>
                            <th class="p-3" colspan="2">Status</th>
                        </tr>
                    </thead>
                    <tbody class="p-3">
                        <tr v-for="(userQuiz, key) in contributedQuizzes.data" :key="key"
                            class="odd:bg-white even:bg-gray-100">
                            <td class="p-3">
                                <router-link v-if="'draft' !== userQuiz.status"
                                    :to="`/contributions/quiz/${userQuiz.display_id}`"
                                    class="font-semibold hover:underline">{{
                                        userQuiz.title }}</router-link>
                                <p v-else>{{ userQuiz.title }}</p>
                                <p class="text-xs text-gray-500">
                                    {{ userQuiz.type.toUpperCase().replace(/_/g, ' ') }}
                                </p>
                            </td>
                            <td class="p-3">
                                <p :class="$getStatusClass(userQuiz.status)">
                                    {{ userQuiz.status.toUpperCase() }}
                                </p>
                            </td>
                            <td class="p-3 align-middle">
                                <div class="flex justify-end items-center gap-3">
                                    <router-link v-if="'draft' !== userQuiz.status"
                                        :to="`/contributions/quiz/${userQuiz.display_id}`">
                                        <Eye class="w-6 h-6" />
                                    </router-link>
                                    <router-link :to="`/quiz/edit/${userQuiz.display_id}`">
                                        <Pencil class="w-6 h-6" />
                                    </router-link>
                                </div>
                            </td>
                        </tr>
                        <tr v-if="!isLoading && !contributedQuizzes.data.length">
                            <td class="p-3 text-center" colspan="4">You haven't created any quizzes yet</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
        <Pagination v-if="!isLoading" :currentPage="contributedQuizzes.current_page"
            :lastPage="contributedQuizzes.last_page" @page-change="handlePageChange" />
    </div>
</template>
