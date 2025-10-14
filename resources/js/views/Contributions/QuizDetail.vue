<script setup>
import { ref, reactive, onMounted } from 'vue';
import { useRoute } from 'vue-router';

import StatCard from '../../components/StatCard.vue';
import PercentageReport from './../Report/Percentage.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import ButtonSecondary from '../../components/ButtonSecondary.vue';
import Loader from '../../components/Loader.vue';
import Eye from '../../components/icons/Eye.vue';
import Tick from '../../components/icons/Tick.vue';
import Copy from '../../components/icons/Copy.vue';
import Play from '../../components/icons/Play.vue';

const route = useRoute();
const displayId = Number(route.params.id);

const quizStats = ref([]);
const quizDetails = ref([]);
const userPlays = ref([]);
const statsData = ref({});
const statsHeader = ref({});

const linkCopied = ref(false);
const isLoading = ref(true);
const playsLoading = ref(false);
const statsLoading = ref(false);

const filterData = reactive({
    difficultyLevel: '',
    userType: '',
    sortBy: 'time_desc',
    startDate: '',
    endDate: ''
});

const filterStatsData = reactive({
    difficultyLevel: '',
});

const viewStats = async () => {
    statsLoading.value = true;
    try {
        const statsResponse = await axios.get(`/quizzes/${displayId}/stats`, {
            params: {
                difficulty_level: filterStatsData.difficultyLevel
            }
        });
        statsData.value = statsResponse.data.content;
        statsHeader.value = statsResponse.data.header;
        statsLoading.value = false;
    } catch (error) {
        console.error('Error fetching report: ', error);
    }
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
        return '<span class="text-' + (parsedData.time_increased ? 'orange-500' : 'black') + '">' + getFormattedTime(parsedData.user_time) + '/' + getFormattedTime(parsedData.total_time) + '</span>';
    }
}

const createSlug = (text) => {
    return text.toString().toLowerCase().trim().replace(/[^a-z0-9\s-]/g, '').replace(/\s+/g, '-').replace(/-+/g, '-');
}

const getLink = () => {
    return window.location.origin + '/quiz/play/' + quizDetails.value.display_id + '/' + createSlug(quizDetails.value.title);
}

const copyLink = async () => {
    try {
        await navigator.clipboard.writeText(getLink());
        linkCopied.value = true;

        setTimeout(() => linkCopied.value = false, 2000);
    } catch (err) {
        console.error('Failed to copy:', err);
    }
}

const viewPlays = async () => {
    playsLoading.value = true;
    try {
        const response = await axios.get(`/contributions/quizzes/${displayId}/plays`, {
            params: {
                difficulty: filterData.difficultyLevel,
                user_type: filterData.userType,
                sort_by: filterData.sortBy,
                start_date: filterData.startDate || '',
                end_date: filterData.endDate || '',
                type: 'top_list'
            }
        });
        userPlays.value = response.data.user_plays;
        playsLoading.value = false;
    } catch (error) {
        console.error('Error filtering plays:', error);
    }
}

const clearFilters = async () => {
    filterData.difficultyLevel = '';
    filterData.userType = '';
    filterData.startDate = '';
    filterData.endDate = '';
    filterData.sortBy = quizDetails.value.private ? 'score_desc' : 'time_desc';

    await viewPlays();
}

onMounted(async () => {
    try {
        const { data } = await axios.get(`/contributions/quizzes/${displayId}`);
        const { quiz_stats, quiz_details } = data;

        quizStats.value = quiz_stats;
        quizDetails.value = quiz_details;
        isLoading.value = false;

        if (quizDetails.value.private) {
            filterData.sortBy = 'score_desc';
        }

        viewPlays();
        viewStats();
    } catch (error) {
        console.error('Error fetching contributions quiz data: ', error);
    }
});
</script>

<template>
    <Loader v-if="isLoading" />
    <div v-else>
        <div>
            <div class="flex gap-2 items-center">
                <h1 class="text-3xl flex-1">{{ quizDetails.title }}</h1>
                <router-link :to="`/quiz/edit/${displayId}`">
                    <ButtonPrimary>Edit</ButtonPrimary>
                </router-link>
            </div>
            <div class="my-5">
                <div class="grid gap-4 grid-cols-2 sm:grid-cols-2 lg:grid-cols-3 lg:grid-cols-6">
                    <StatCard label="Seconds" :value="Number(quizDetails.time)" />
                    <StatCard label="plays" :value="quizStats.plays" />
                    <StatCard label="likes" :value="quizStats.likes" />
                    <StatCard label="dislikes" :value="quizStats.dislikes" />
                    <StatCard label="comments" :value="quizStats.comments" />
                    <StatCard
                        :label="'stars out of ' + $formatNumber(quizStats.ratings) + (1 === quizStats.ratings ? ' rating' : ' ratings')"
                        :value="quizStats.avg_rating" />
                </div>
            </div>
        </div>
        <div class="border-t-4 border-blue-800 pt-5">
            <h1 class="text-2xl font-semibold flex-1">Link</h1>
        </div>
        <div class="my-3 flex flex-col lg:flex-row lg:items-center border-2 border-blue-800 p-5 rounded-md">
            <p class="text-blue-700 font-bold text-xs lg:text-lg break-all w-full">
                {{ getLink() }}
            </p>
            <div class="flex gap-3 mt-3 lg:mt-0 lg:ml-auto">
                <Tick v-if="linkCopied" />
                <Copy v-else @click="copyLink" class="cursor-pointer" />
                <router-link :to="`/quiz/play/${quizDetails.display_id}/${$createSlug(quizDetails.title)}`">
                    <Play />
                </router-link>
            </div>
        </div>
        <div class="flex gap-2 items-center border-t-4 border-blue-800 pt-5">
            <h1 class="text-2xl font-semibold flex-1">Participations</h1>
            <router-link v-if="userPlays.length" :to="`/contributions/quiz/${displayId}/plays`">
                <ButtonPrimary>View all</ButtonPrimary>
            </router-link>
        </div>
        <div class="flex flex-col sm:flex-row gap-3 pt-5 justify-end">
            <select class="w-full sm:w-auto rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                v-model="filterData.difficultyLevel">
                <option value="">All levels</option>
                <option v-if="quizDetails.level_one" value="level_one">Level 1</option>
                <option v-if="quizDetails.level_two" value="level_two">Level 2</option>
                <option v-if="quizDetails.level_three" value="level_three">Level 3</option>
                <option v-if="quizDetails.level_four" value="level_four">Level 4</option>
            </select>

            <select class="w-full sm:w-auto rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                v-model="filterData.userType">
                <option value="">All users</option>
                <option value="guest">Guest</option>
                <option value="members">Members</option>
            </select>

            <select class="w-full sm:w-auto rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                v-model="filterData.sortBy">
                <option value="time_asc">Sort by time - ascending</option>
                <option value="time_desc">Sort by time - descending</option>
                <option value="score_asc">Sort by score - ascending</option>
                <option value="score_desc">Sort by score - descending</option>
            </select>

            <input type="date" v-model="filterData.startDate"
                class="rounded-md border border-gray-500 p-2 cursor-pointer" placeholder="Start date" />

            <input type="date" v-model="filterData.endDate" class="rounded-md border border-gray-500 p-2 cursor-pointer"
                placeholder="End date" />

            <ButtonSecondary class="w-full sm:w-auto" @click="viewPlays">FILTER</ButtonSecondary>
            <ButtonSecondary class="w-full sm:w-auto text-red-500" @click="clearFilters">RESET</ButtonSecondary>
        </div>
        <Loader v-if="playsLoading" />
        <div v-else class="overflow-x-auto">
            <table class="w-full text-left text-md border border-black my-5">
                <thead class="text-gray-700 bg-gray-200">
                    <tr>
                        <th class="p-3">#</th>
                        <th class="p-3">Name</th>
                        <th class="p-3">Level</th>
                        <th class="p-3">Time</th>
                        <th class="p-3">Score</th>
                        <th class="p-3" colspan="2">Date</th>
                    </tr>
                </thead>
                <tbody class="p-3">
                    <tr v-for="(userPlay, key) in userPlays" :key="key" class="odd:bg-white even:bg-gray-100">
                        <td class="p-3">{{ key + 1 }}</td>
                        <td class="p-3">
                            <p v-if="'Guest' === userPlay.username">-</p>
                            <router-link v-else
                                :to="'/profile/' + userPlay.display_id + '/' + $createSlug(userPlay.username)"
                                class="text-blue-700 font-semibold hover:underline">
                                {{ userPlay.username }}
                            </router-link>
                        </td>
                        <td class="p-3">{{ $getDifficultyLevels(userPlay.level).toUpperCase() }}</td>
                        <td class="p-3 font-bold" v-html="getParticipationData(userPlay.content)"></td>
                        <td class="p-3 font-bold">{{ getParticipationData(userPlay.content, 'score') }}</td>
                        <td class="p-3">{{ $formatDate(userPlay.created_at) }}</td>
                        <td class="p-3 flex justify-end gap-3">
                            <router-link :to="`/contributions/quiz/plays/${userPlay.id}`">
                                <Eye class="w-6 h-6" />
                            </router-link>
                        </td>
                    </tr>
                    <tr v-if="!userPlays.length">
                        <td class="p-3 text-center" colspan="5">No records found</td>
                    </tr>
                </tbody>
            </table>
        </div>
        <div class="flex gap-3 py-5 justify-end border-t-4 border-blue-800">
            <h1 class="text-2xl font-semibold flex-1">Stats</h1>
            <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer"
                v-model="filterStatsData.difficultyLevel">
                <option value="">All levels</option>
                <option v-if="quizDetails.level_one" value="level_one">Level 1</option>
                <option v-if="quizDetails.level_two" value="level_two">Level 2</option>
                <option v-if="quizDetails.level_three" value="level_three">Level 3</option>
                <option v-if="quizDetails.level_four" value="level_four">Level 4</option>
            </select>
            <ButtonSecondary @click="viewStats">FILTER</ButtonSecondary>
        </div>
        <Loader v-if="statsLoading" />
        <PercentageReport v-else :data="statsData" :header="statsHeader" />
    </div>
</template>