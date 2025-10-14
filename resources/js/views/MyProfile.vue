<script setup>
import { ref, onMounted } from 'vue';
import 'cropperjs/dist/cropper.css';

import Loader from '../components/Loader.vue';
import Pencil from '../components/icons/Pencil.vue';
import FileUpload from '../components/FileUpload.vue';
import StatCard from '../components/StatCard.vue';

const userDetails = ref([]);
const contributionsStats = ref([]);
const participationsStats = ref([]);
const isLoading = ref(true);

onMounted(async () => {
    try {
        const response = await axios.get('/my_profile');
        userDetails.value = response.data.details;
        contributionsStats.value = response.data.contributions_stats;
        participationsStats.value = response.data.participations_stats;
        isLoading.value = false;
    } catch (error) {
        console.error('Error fetching profile details: ', error);
    }
});
</script>

<template>
    <Loader v-if="isLoading" />
    <div v-else>
        <div class="bg-white rounded-lg shadow-lg flex flex-col lg:flex-row p-3">
            <div class="w-full lg:w-1/3 mb-6 lg:mb-0">
                <FileUpload type="profile" :imageName="userDetails.user_detail.image" />
            </div>
            <div class="w-full lg:w-2/3">
                <div class="flex justify-between items-center">
                    <h2 class="text-2xl lg:text-3xl font-semibold mb-2">{{ userDetails.username }}</h2>
                    <router-link to="/my-profile/edit/basic">
                        <Pencil class="w-6 h-6" />
                    </router-link>
                </div>
                <p class="text-gray-600 mb-4">{{ userDetails.email }}</p>
                <div v-if="userDetails.user_detail"
                    class="bg-gradient-to-b from-blue-100 to-blue-50 shadow-md rounded-sm p-3 flex justify-between items-center my-3">
                    <h1 class="text-lg font-bold">LEVEL {{ userDetails.user_detail.level }}</h1>
                </div>
                <p v-if="userDetails.user_detail" class="text-gray-600">
                    {{ userDetails.user_detail.description ? userDetails.user_detail.description : '---' }}
                </p>
            </div>
        </div>

        <div class="mt-5">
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
    </div>
</template>