<script setup>
import { ref, onMounted } from 'vue';
import { useRoute } from 'vue-router';

import StatCard from '../components/StatCard.vue';
import ButtonPrimary from '../components/ButtonPrimary.vue';
import Loader from '../components/Loader.vue';

const route = useRoute();

const displayId = Number(route.params.id);
const userDetails = ref([]);
const showContributionsStats = ref(false);
const showParticipationsStats = ref(false);
const contributionsStats = ref([]);
const participationsStats = ref([]);
const userQuizzes = ref([]);
const userBlogs = ref([]);
const isLoading = ref(true);

onMounted(async () => {
    try {
        const { data } = await axios.get(`/profile/${displayId}`);
        const { user_details, show_contributions, show_participations, contributions_stats, participations_stats, user_quizzes, user_blogs } = data;

        userDetails.value = user_details;
        showContributionsStats.value = show_contributions;
        showParticipationsStats.value = show_participations;
        contributionsStats.value = contributions_stats;
        participationsStats.value = participations_stats;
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
        <div class="bg-white shadow-md flex flex-col lg:flex-row p-3 rounded-md border-2 border-gray-300">
            <div class="w-full lg:w-1/4 mb-6 lg:mb-0">
                <img class="w-40 rounded-full mx-auto border-4 border-blue-800" :src="userDetails.user_detail.image"
                    alt="Profile picture">
            </div>
            <div class="w-full lg:w-3/4 lg:pl-6">
                <h1 class="text-3xl font-semibold mb-2">{{ userDetails.username }}</h1>
                <div v-if="userDetails.user_detail"
                    class="bg-gradient-to-b from-blue-100 to-blue-50 shadow-md rounded-md p-3 flex justify-between items-center my-3 border-2 border-blue-800">
                    <h1 class="text-lg font-bold">LEVEL {{ userDetails.user_detail.level }}</h1>
                </div>
                <p v-if="userDetails.user_detail" class="text-gray-600">
                    {{ userDetails.user_detail.description ? userDetails.user_detail.description : '---' }}
                </p>
            </div>
        </div>
        <div class="mt-5">
            <div v-if="showContributionsStats">
                <div class="flex gap-2 items-center my-5 border-t-4 border-blue-800 pt-5">
                    <h1 class="text-2xl font-semibold flex-1">Contributions</h1>
                </div>
                <div class="mb-5">
                    <div class="grid gap-4 grid-cols-2 sm:grid-cols-2 lg:grid-cols-3 lg:grid-cols-6">
                        <StatCard label="quizzes" :value="contributionsStats.quizzes" />
                        <StatCard label="plays" :value="contributionsStats.plays" />
                        <StatCard label="likes" :value="contributionsStats.likes" />
                        <StatCard label="dislikes" :value="contributionsStats.dislikes" />
                        <StatCard label="comments" :value="contributionsStats.comments" />
                        <StatCard
                            :label="'stars out of ' + $formatNumber(contributionsStats.ratings) + (1 === contributionsStats.ratings ? ' rating' : ' ratings')"
                            :value="contributionsStats.avg_rating" />
                    </div>
                </div>
            </div>

            <div v-if="showParticipationsStats">
                <div class="flex gap-2 items-center my-5 border-t-4 border-blue-800 pt-5">
                    <h1 class="text-2xl font-semibold flex-1">Participations</h1>
                </div>
                <div class="mb-5">
                    <div class="grid gap-4 grid-cols-2 sm:grid-cols-2 lg:grid-cols-3 lg:grid-cols-6">
                        <StatCard label="plays" :value="participationsStats.plays" />
                        <StatCard label="points (approx.)" :value="Math.round(participationsStats.points)" />
                        <StatCard label="activity points" :value="participationsStats.act_points" />
                        <StatCard label="reactions" :value="participationsStats.reactions" />
                        <StatCard label="comments" :value="participationsStats.comments" />
                        <StatCard label="ratings" :value="participationsStats.ratings" />
                    </div>
                </div>
            </div>

            <div class="flex gap-2 items-center border-t-4 border-blue-800 pt-5">
                <h1 class="text-2xl font-semibold flex-1">Quizzes</h1>
                <router-link v-if="userQuizzes.length" :to="'/search?user=' + userDetails.display_id">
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
                                <router-link
                                    :to="'/quiz/play/' + userQuiz.display_id + '/' + $createSlug(userQuiz.title)">
                                    {{ userQuiz.title }}
                                </router-link>
                            </td>
                            <td class="p-3">{{ userQuiz.type.toUpperCase().replace(/_/g, ' ') }}</td>
                            <td class="p-3">{{ $formatDate(userQuiz.created_at) }}</td>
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
                <router-link v-if="userBlogs.length" :to="'/blog?user=' + userDetails.display_id">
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
                                <router-link :to="'/blog/' + userBlog.display_id + '/' + $createSlug(userBlog.title)">
                                    {{ userBlog.title }}
                                </router-link>
                            </td>
                            <td class="p-3">{{ $formatDate(userBlog.created_at) }}</td>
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