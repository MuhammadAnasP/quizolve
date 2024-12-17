<script setup>
import { ref, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import Pagination from '../../components/Pagination.vue';
import Loader from '../../components/Loader.vue';

const route = useRoute();
const router = useRouter();

const contributedQuizzes = ref({
    data: [],
    current_page: 1,
    last_page: 1
});
const isLoading = ref(true)

const fetchQuizzes = async (page = 1) => {
    isLoading.value = true
    try {
        const response = await axios.get('/contributions/quizzes', {
            params: { page }
        });
        contributedQuizzes.value = response.data;
        router.push({ path: '/contributions/quiz', query: { page } });
        isLoading.value = false
    } catch (error) {
        console.error('Error fetching contributed quizzes: ', error);
    }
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
            <table v-else class="w-full text-left text-md border border-black my-5">
                <thead class="text-gray-700 bg-gray-200">
                    <tr>
                        <th class="p-3">Title</th>
                        <th class="p-3" colspan="2">Status</th>
                    </tr>
                </thead>
                <tbody class="p-3">
                    <tr v-for="(userQuiz, key) in contributedQuizzes.data" :key="key" class="odd:bg-white even:bg-gray-100">
                        <td class="p-3">
                            <router-link v-if="'published' === userQuiz.status"
                                :to="`/contributions/quiz/${userQuiz.id}`">{{
                                    userQuiz.title }}</router-link>
                            <p v-else>{{ userQuiz.title }}</p>
                            <p class="text-xs text-gray-500">
                                {{ userQuiz.type.toUpperCase().replace(/_/g, ' ') }}
                            </p>
                        </td>
                        <td class="p-3">
                            <p class="p-2 border border-gray-500 rounded-md text-center text-sm font-semibold">
                                {{ userQuiz.status.toUpperCase() }}
                            </p>
                        </td>
                        <td class="p-3 flex justify-end gap-3">
                            <router-link v-if="'published' === userQuiz.status" :to="`/contributions/quiz/${userQuiz.id}`">
                                <svg class="w-6" viewBox="0 0 20 20">
                                    <path d="M10 12a2 2 0 100-4 2 2 0 000 4z"></path>
                                    <path fill-rule="evenodd"
                                        d="M.458 10C1.732 5.943 5.522 3 10 3s8.268 2.943 9.542 7c-1.274 4.057-5.064 7-9.542 7S1.732 14.057.458 10zM14 10a4 4 0 11-8 0 4 4 0 018 0z"
                                        clip-rule="evenodd"></path>
                                </svg>
                            </router-link>
                            <router-link :to="`/quiz/edit/${userQuiz.id}`">
                                <svg class="w-6" viewBox="0 0 20 20">
                                    <path d="M17.414 2.586a2 2 0 00-2.828 0L7 10.172V13h2.828l7.586-7.586a2 2 0 000-2.828z">
                                    </path>
                                    <path fill-rule="evenodd"
                                        d="M2 6a2 2 0 012-2h4a1 1 0 010 2H4v10h10v-4a1 1 0 112 0v4a2 2 0 01-2 2H4a2 2 0 01-2-2V6z"
                                        clip-rule="evenodd"></path>
                                </svg>
                            </router-link>
                        </td>
                    </tr>
                    <tr v-if="!isLoading && !contributedQuizzes.data.length">
                        <td class="p-3 text-center" colspan="4">You haven't created any quizzes yet</td>
                    </tr>
                </tbody>
            </table>
        </div>
        <Pagination v-if="!isLoading" :currentPage="contributedQuizzes.current_page"
            :lastPage="contributedQuizzes.last_page" @page-change="fetchQuizzes" />
    </div>
</template>