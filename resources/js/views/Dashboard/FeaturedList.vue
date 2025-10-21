<script setup>
import { ref, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import Pagination from '../../components/Pagination.vue';
import Loader from '../../components/Loader.vue';
import Eye from '../../components/icons/Eye.vue';
import Pencil from '../../components/icons/Pencil.vue';
import Play from '../../components/icons/Play.vue';

const route = useRoute();
const router = useRouter();

const appFeaturedQuizzes = ref({
    data: [],
    current_page: 1,
    last_page: 1
});
const isLoading = ref(true);

const fetchFeaturedQuizzes = async (page = 1) => {
    isLoading.value = true;
    try {
        const response = await axios.get('/dashboard/featured', {
            params: { page }
        });
        appFeaturedQuizzes.value = response.data;
    } catch (error) {
        console.error('Error fetching featured quizzes: ', error);
    } finally {
        isLoading.value = false;
    }
}

const handlePageChange = (page) => {
    router.push({ path: '/dashboard/featured', query: { page } });
};

onMounted(() => {
    const page = parseInt(route.query.page) || 1;
    fetchFeaturedQuizzes(page);
});

watch(() => route.query.page, (newPage) => {
    fetchFeaturedQuizzes(parseInt(newPage) || 1);
});
</script>

<template>
    <div class="mx-auto">
        <div class="mb-5">
            <h1 class="text-3xl mb-5">Featured quizzes</h1>
            <Loader v-if="isLoading" />
            <div v-else class="overflow-x-auto">
                <table class="w-full text-left text-md border border-black my-5">
                    <thead class="text-gray-700 bg-gray-200">
                        <tr>
                            <th class="p-3">Title</th>
                            <th class="p-3">Details</th>
                            <th class="p-3">Date</th>
                            <th class="p-3" colspan="2">Status</th>
                        </tr>
                    </thead>
                    <tbody class="p-3">
                        <tr v-for="(appFeatured, key) in appFeaturedQuizzes.data" :key="key"
                            class="odd:bg-white even:bg-gray-100">
                            <td class="p-3">
                                <router-link v-if="'draft' !== appFeatured.status"
                                    :to="`/dashboard/quiz/${appFeatured.display_id}`">
                                    {{ appFeatured.title }}
                                </router-link>
                                <p v-else>{{ appFeatured.title }}</p>
                                <p v-if="appFeatured.user" class="text-md font-semibold text-blue-800 hover:underline">
                                    [ <router-link
                                        :to="'/profile/' + appFeatured.user.display_id + '/' + $createSlug(appFeatured.user.username)">
                                        {{ appFeatured.user.username }}
                                    </router-link> ]
                                </p>
                            </td>
                            <td class="p-3">
                                <p class="text-sm text-gray-500 font-semibold">
                                    {{ appFeatured.type.toUpperCase().replace(/_/g, ' ') }}
                                    [ {{ $formatTime(appFeatured.time) }} ]
                                </p>
                                <p v-if="appFeatured.private" class="text-sm text-red-500 font-semibold">
                                    PRIVATE
                                </p>
                                <p v-else class="text-sm text-green-500 font-semibold">
                                    PUBLIC
                                </p>
                                <p class="text-sm text-gray-500 font-semibold">[ {{ appFeatured.plays }} ]</p>
                            </td>
                            <td class="p-3">
                                {{ $formatDate(appFeatured.created_at) }}
                            </td>
                            <td class="p-3">
                                <p :class="$getStatusClass(appFeatured.status)">
                                    {{ appFeatured.status.toUpperCase() }}
                                </p>
                            </td>
                            <td class="p-3 align-middle">
                                <div class="flex justify-end items-center gap-3">
                                    <router-link v-if="'draft' !== appFeatured.status"
                                        :to="`/dashboard/quiz/${appFeatured.display_id}`">
                                        <Eye class="w-6 h-6" />
                                    </router-link>
                                    <router-link :to="`/quiz/edit/${appFeatured.display_id}`">
                                        <Pencil class="w-6 h-6" />
                                    </router-link>
                                    <router-link
                                        :to="`/quiz/play/${appFeatured.display_id}/${$createSlug(appFeatured.title)}`">
                                        <Play />
                                    </router-link>
                                </div>
                            </td>
                        </tr>
                        <tr v-if="!isLoading && !appFeaturedQuizzes.data.length">
                            <td class="p-3 text-center" colspan="4">No quizzes marked as featured</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
        <Pagination v-if="!isLoading" :currentPage="appFeaturedQuizzes.current_page"
            :lastPage="appFeaturedQuizzes.last_page" @page-change="handlePageChange" />
    </div>
</template>
