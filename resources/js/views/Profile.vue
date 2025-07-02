<script setup>
import { ref, onMounted } from 'vue';
import { useRoute } from 'vue-router';
import { getGrade } from '../utils/utils';

import StatCard from '../components/StatCard.vue';
import ButtonPrimary from '../components/ButtonPrimary.vue';
import Loader from '../components/Loader.vue';

const route = useRoute();

const profileId = Number(route.params.id);
const userDetails = ref([]);
const showStats = ref(false);
const quizStats = ref([]);
const userQuizzes = ref([]);
const userBlogs = ref([]);
const isLoading = ref(true);

const createSlug = (text) => {
    return text.toString().toLowerCase().trim().replace(/[^a-z0-9\s-]/g, '').replace(/\s+/g, '-').replace(/-+/g, '-');
}

const formatDate = (date_val) => {
    const date = new Date(date_val);
    return date.toLocaleString();
}

onMounted(async () => {
    try {
        const { data } = await axios.get(`/profile/${profileId}`);
        const { user_details, show_stats, quiz_stats, user_quizzes, user_blogs } = data;

        userDetails.value = user_details;
        showStats.value = show_stats;
        quizStats.value = quiz_stats;
        userQuizzes.value = user_quizzes;
        userBlogs.value = user_blogs;
        isLoading.value = false;
    } catch (error) {
        console.error('Error fetching user details: ', error);
    }
});
</script>

<template>
    <Loader v-if="isLoading" />
    <div v-else>
        <div class="bg-white rounded-lg shadow-lg flex flex-col lg:flex-row p-3">
            <div class="w-full lg:w-1/3 mb-6 lg:mb-0">
                <img class="w-40 rounded-full mx-auto" :src="userDetails.user_detail.image" alt="Profile picture">
            </div>
            <div class="w-full lg:w-2/3 lg:pl-6">
                <h1 class="text-3xl font-semibold mb-2">{{ userDetails.username }}</h1>
                <div v-if="userDetails.user_detail"
                    class="bg-gradient-to-b from-blue-100 to-blue-50 shadow-md rounded-sm p-3 flex justify-between items-center my-3">
                    <h1 class="text-lg font-bold">LEVEL {{ userDetails.user_detail.level }}</h1>
                    <!-- <h1 class="text-lg font-semibold">{{ getGrade(userDetails.user_detail.grade) }}</h1> -->
                </div>
                <p v-if="userDetails.user_detail" class="text-gray-600">
                    {{ userDetails.user_detail.description ? userDetails.user_detail.description : '---' }}
                </p>
            </div>
        </div>
        <div class="mt-5">
            <div class="flex gap-2 items-center my-5">
                <h1 class="text-3xl flex-1">Contributions</h1>
            </div>
            <div v-if="showStats" class="mb-5">
                <div class="grid gap-4 grid-cols-2 sm:grid-cols-2 lg:grid-cols-3 lg:grid-cols-6">
                    <StatCard label="quizzes" :value="quizStats.quizzes" />
                    <StatCard label="plays" :value="quizStats.plays" />
                    <StatCard label="likes" :value="quizStats.likes" />
                    <StatCard label="dislikes" :value="quizStats.dislikes" />
                    <StatCard label="comments" :value="quizStats.comments" />
                    <StatCard :label="'stars out of ' + quizStats.ratings + (1 === quizStats.ratings ? ' rating' : ' ratings')"
                        :value="quizStats.avg_rating" />
                </div>
            </div>

            <div class="flex gap-2 items-center border-t-4 border-blue-800 pt-5">
                <h1 class="text-2xl font-semibold flex-1">Quizzes</h1>
                <router-link v-if="userQuizzes.length" :to="'/search?user=' + userDetails.id">
                    <ButtonPrimary>View all</ButtonPrimary>
                </router-link>
            </div>
            <div class="overflow-x-auto">
                <table class="w-full text-left text-md border border-black my-5">
                    <thead class="text-gray-700 bg-gray-200">
                        <tr>
                            <th class="p-3">Title</th>
                            <th class="p-3">Type</th>
                            <th class="p-3">Date</th>
                        </tr>
                    </thead>
                    <tbody class="p-3">
                        <tr v-for="(userQuiz, key) in userQuizzes" :key="key" class="odd:bg-white even:bg-gray-100">
                            <td class="p-3">
                                <router-link :to="'/quiz/play/' + userQuiz.display_id + '/' + createSlug(userQuiz.title)">
                                    {{ userQuiz.title }}
                                </router-link>
                            </td>
                            <td class="p-3">{{ userQuiz.type.toUpperCase().replace(/_/g, ' ') }}</td>
                            <td class="p-3">{{ formatDate(userQuiz.created_at) }}</td>
                        </tr>
                        <tr v-if="!userQuizzes.length">
                            <td class="p-3 text-center" colspan="3">This user didn't created any quizzes yet
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
            <div class="flex gap-2 items-center border-t-4 border-blue-800 pt-5">
                <h1 class="text-2xl font-semibold flex-1">Blogs</h1>
                <router-link v-if="userBlogs.length" :to="'/blog?user=' + userDetails.id">
                    <ButtonPrimary>View all</ButtonPrimary>
                </router-link>
            </div>
            <div class="overflow-x-auto">
                <table class="w-full text-left text-md border border-black my-5">
                    <thead class="text-gray-700 bg-gray-200">
                        <tr>
                            <th class="p-3">Title</th>
                            <th class="p-3">Date</th>
                        </tr>
                    </thead>
                    <tbody class="p-3">
                        <tr v-for="(userBlog, key) in userBlogs" :key="key" class="odd:bg-white even:bg-gray-100">
                            <td class="p-3">
                                <router-link :to="'/blog/' + userBlog.id + '/' + createSlug(userBlog.title)">
                                    {{ userBlog.title }}
                                </router-link>
                            </td>
                            <td class="p-3">{{ formatDate(userBlog.created_at) }}</td>
                        </tr>
                        <tr v-if="!userBlogs.length">
                            <td class="p-3 text-center" colspan="3">This user didn't created any blogs yet</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</template>