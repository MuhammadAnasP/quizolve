<script setup>
import { ref, onMounted } from 'vue';

import StatCard from '../../components/StatCard.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import Loader from '../../components/Loader.vue';
import Eye from '../../components/icons/Eye.vue';
import Play from '../../components/icons/Play.vue';

const quizStats = ref([]);
const userPlays = ref([]);
const isLoading = ref(true);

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

onMounted(async () => {
    try {
        const { data } = await axios.get('/participations');
        const { quiz_stats, user_plays } = data;

        quizStats.value = quiz_stats;
        userPlays.value = user_plays;
        isLoading.value = false;
    } catch (error) {
        console.error('Error fetching participations data: ', error);
    }
});
</script>

<template>
    <h1 class="text-3xl">Participations</h1>
    <Loader v-if="isLoading" />
    <div v-else>
        <div class="my-5">
            <div class="grid gap-4 grid-cols-2 sm:grid-cols-2 lg:grid-cols-3 lg:grid-cols-6">
                <StatCard label="quizzes" :value="quizStats.quizzes" />
                <StatCard label="plays" :value="quizStats.plays" />
                <StatCard label="likes" :value="quizStats.likes" />
                <StatCard label="dislikes" :value="quizStats.dislikes" />
                <StatCard label="comments" :value="quizStats.comments" />
                <StatCard
                    :label="'stars out of ' + $formatNumber(quizStats.ratings) + (1 === quizStats.ratings ? ' rating' : ' ratings')"
                    :value="quizStats.avg_rating" />
            </div>
        </div>
        <div class="flex gap-2 items-center border-t-4 border-blue-800 pt-4">
            <h1 class="text-2xl font-semibold flex-1">Quizzes</h1>
            <router-link v-if="userPlays.length" to="/participations/plays">
                <ButtonPrimary>View all</ButtonPrimary>
            </router-link>
        </div>
        <p class="text-sm font-semibold text-slate-400">
            NOTE: If you have played a private quiz that isn’t concluded yet, that attempt will be hidden for now. It
            will appear once the quiz ends.
        </p>
        <div class="overflow-x-auto">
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
                    <tr v-for="(userPlay, key) in userPlays" :key="key" class="odd:bg-white even:bg-gray-100">
                        <td class="p-3">
                            <router-link :to="`/participations/plays/${userPlay.id}`"
                                class="font-semibold hover:underline">
                                {{ userPlay.quiz.title }}
                            </router-link>
                            <p v-if="userPlay.quiz.private" class="text-xs text-red-500 font-semibold">
                                PRIVATE
                            </p>
                        </td>
                        <td class="p-3">{{ $getDifficultyLevels(userPlay.level).toUpperCase() }}</td>
                        <td class="p-3 font-bold" v-html="getParticipationData(userPlay.content)"></td>
                        <td class="p-3 font-bold">{{ getParticipationData(userPlay.content, 'score') }}</td>
                        <td class="p-3">{{ $formatDate(userPlay.created_at) }}</td>
                        <td class="p-3 align-middle">
                            <div class="flex justify-end items-center gap-3">
                                <router-link :to="`/participations/plays/${userPlay.id}`">
                                    <Eye class="w-6 h-6" />
                                </router-link>
                                <router-link
                                    :to="`/quiz/play/${userPlay.quiz.display_id}/${$createSlug(userPlay.quiz.title)}`">
                                    <Play />
                                </router-link>
                            </div>
                        </td>
                    </tr>
                    <tr v-if="!userPlays.length">
                        <td class="p-3 text-center" colspan="5">You haven't played any quizzes yet</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</template>