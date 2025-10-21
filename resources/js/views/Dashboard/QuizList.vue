<script setup>
import { ref, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import Pagination from '../../components/Pagination.vue';
import Loader from '../../components/Loader.vue';
import Eye from '../../components/icons/Eye.vue';
import Pencil from '../../components/icons/Pencil.vue';
import Star from '../../components/icons/Star.vue';
import Play from '../../components/icons/Play.vue';

const route = useRoute();
const router = useRouter();

const appQuizzes = ref({
    data: [],
    current_page: 1,
    last_page: 1
});
const isLoading = ref(true);

const fetchQuizzes = async (page = 1) => {
    isLoading.value = true;
    try {
        const response = await axios.get('/dashboard/quizzes', {
            params: { page }
        });
        appQuizzes.value = response.data;
    } catch (error) {
        console.error('Error fetching quizzes: ', error);
    } finally {
        isLoading.value = false;
    }
}

const handlePageChange = (page) => {
    router.push({ path: '/dashboard/quiz', query: { page } });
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
            <h1 class="text-3xl mb-5">Quizzes</h1>
            <Loader v-if="isLoading" />
            <div v-else class="overflow-x-auto">
                <table class="w-full text-left text-md border border-black my-5">
                    <thead class="text-gray-700 bg-gray-200">
                        <tr>
                            <th class="p-3">Title</th>
                            <th class="p-3">Details</th>
                            <th class="p-3">
                                <Star class="w-5 h-5" />
                            </th>
                            <th class="p-3">Date</th>
                            <th class="p-3" colspan="2">Status</th>
                        </tr>
                    </thead>
                    <tbody class="p-3">
                        <tr v-for="(appQuiz, key) in appQuizzes.data" :key="key" class="odd:bg-white even:bg-gray-100">
                            <td class="p-3">
                                <router-link v-if="'draft' !== appQuiz.status"
                                    :to="`/dashboard/quiz/${appQuiz.display_id}`">
                                    {{ appQuiz.title }}
                                </router-link>
                                <p v-else>{{ appQuiz.title }}</p>
                                <p v-if="appQuiz.user" class="text-md font-semibold text-blue-800 hover:underline">
                                    [ <router-link
                                        :to="'/profile/' + appQuiz.user.display_id + '/' + $createSlug(appQuiz.user.username)">
                                        {{ appQuiz.user.username }}
                                    </router-link> ]
                                </p>
                            </td>
                            <td class="p-3">
                                <p class="text-sm text-gray-500 font-semibold">
                                    {{ appQuiz.type.toUpperCase().replace(/_/g, ' ') }}
                                    [ {{ $formatTime(appQuiz.time) }} ]
                                </p>
                                <p v-if="appQuiz.private" class="text-sm text-red-500 font-semibold">
                                    PRIVATE
                                </p>
                                <p v-else class="text-sm text-green-500 font-semibold">
                                    PUBLIC
                                </p>
                                <p class="text-sm text-gray-500 font-semibold">[ {{ appQuiz.plays }} ]</p>
                            </td>
                            <td class="p-3">
                                <Star v-if="appQuiz.featured" class="w-5 h-5" />
                                <p v-else>---</p>
                            </td>
                            <td class="p-3">
                                {{ $formatDate(appQuiz.created_at) }}
                            </td>
                            <td class="p-3">
                                <p :class="$getStatusClass(appQuiz.status)">
                                    {{ appQuiz.status.toUpperCase() }}
                                </p>
                            </td>
                            <td class="p-3 align-middle">
                                <div class="flex justify-end items-center gap-3">
                                    <router-link v-if="'draft' !== appQuiz.status"
                                        :to="`/dashboard/quiz/${appQuiz.display_id}`">
                                        <Eye class="w-6 h-6" />
                                    </router-link>
                                    <router-link :to="`/quiz/edit/${appQuiz.display_id}`">
                                        <Pencil class="w-6 h-6" />
                                    </router-link>
                                    <router-link :to="`/quiz/play/${appQuiz.display_id}/${$createSlug(appQuiz.title)}`">
                                        <Play />
                                    </router-link>
                                </div>
                            </td>
                        </tr>
                        <tr v-if="!isLoading && !appQuizzes.data.length">
                            <td class="p-3 text-center" colspan="4">No quizzes created yet</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
        <Pagination v-if="!isLoading" :currentPage="appQuizzes.current_page" :lastPage="appQuizzes.last_page"
            @page-change="handlePageChange" />
    </div>
</template>
