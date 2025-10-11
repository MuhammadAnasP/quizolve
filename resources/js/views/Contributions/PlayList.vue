<script setup>
import { ref, reactive, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import Pagination from '../../components/Pagination.vue';
import Loader from '../../components/Loader.vue';
import Eye from '../../components/icons/Eye.vue';
import ButtonSecondary from '../../components/ButtonSecondary.vue';

const route = useRoute();
const router = useRouter();

const displayId = Number(route.params.id);

const quizDetails = ref({});
const quizPlays = ref({
    data: [],
    current_page: 1,
    last_page: 1
});

const filterData = reactive({
    difficultyLevel: '',
    userType: '',
    sortBy: '',
    startDate: '',
    endDate: ''
});

const isLoading = ref(true);

const updateFiltersFromRoute = () => {
    filterData.difficultyLevel = route.query.difficulty || '';
    filterData.userType = route.query.user_type || '';
    filterData.startDate = route.query.start_date || '';
    filterData.endDate = route.query.end_date || '';

    const routeSort = route.query.sort_by;

    if (routeSort) {
        filterData.sortBy = routeSort;
    } else if (quizDetails.value.private) {
        filterData.sortBy = 'score_desc';
    } else {
        filterData.sortBy = 'time_desc';
    }
};

const fetchPlays = async (page = 1) => {
    isLoading.value = true;
    try {
        const response = await axios.get(`/contributions/quizzes/${displayId}/plays`, {
            params: {
                page,
                difficulty: route.query.difficulty || '',
                user_type: route.query.user_type || '',
                sort_by: route.query.sort_by || '',
                start_date: route.query.start_date || '',
                end_date: route.query.end_date || ''
            }
        });

        const { quiz_details, user_plays } = response.data;
        quizDetails.value = quiz_details;
        quizPlays.value = user_plays;

        if (!route.query.sort_by) {
            filterData.sortBy = quizDetails.value.private ? 'score_desc' : 'time_desc';
        }
    } catch (error) {
        console.error('Error fetching contributed quiz plays:', error);
    } finally {
        isLoading.value = false;
    }
};

const filterPlays = async () => {
    await router.push({
        path: `/contributions/quiz/${displayId}/plays`,
        query: {
            difficulty: filterData.difficultyLevel,
            user_type: filterData.userType,
            sort_by: filterData.sortBy,
            start_date: filterData.startDate,
            end_date: filterData.endDate,
            page: 1
        }
    });
};

const clearFilters = async () => {
    filterData.difficultyLevel = '';
    filterData.userType = '';
    filterData.startDate = '';
    filterData.endDate = '';
    filterData.sortBy = quizDetails.value.private ? 'score_desc' : 'time_desc';

    await router.push({
        path: `/contributions/quiz/${displayId}/plays`
    });

    await fetchPlays(1);
};

const handlePageChange = async (page) => {
    await router.push({
        path: `/contributions/quiz/${displayId}/plays`,
        query: {
            ...route.query,
            page
        }
    });
};

const getFormattedTime = (seconds) => {
    const minutes = Math.floor(seconds / 60);
    seconds = seconds % 60;
    return `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
};

const getParticipationData = (data, type = 'time') => {
    const parsedData = JSON.parse(data);
    if (type === 'score') {
        return parsedData.user_score + '/' + parsedData.total_score;
    } else {
        return '<span class="text-' + (parsedData.time_increased ? 'orange-500' : 'black') + '">' +
            getFormattedTime(parsedData.user_time) + '/' + getFormattedTime(parsedData.total_time) + '</span>';
    }
};

onMounted(async () => {
    await fetchPlays(parseInt(route.query.page) || 1);
    updateFiltersFromRoute();
});

watch(() => route.query, async () => {
    await fetchPlays(parseInt(route.query.page) || 1);
    updateFiltersFromRoute();
});
</script>

<template>
    <div class="mx-auto">
        <div class="mb-5">
            <h1 class="text-3xl mb-5">{{ quizDetails.title }}</h1>

            <div class="flex flex-col sm:flex-row gap-3 pt-5 justify-end border-t-4 border-blue-800">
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

                <input type="date" v-model="filterData.endDate"
                    class="rounded-md border border-gray-500 p-2 cursor-pointer" placeholder="End date" />

                <ButtonSecondary class="w-full sm:w-auto" @click="filterPlays">FILTER</ButtonSecondary>
                <ButtonSecondary class="w-full sm:w-auto text-red-500" @click="clearFilters">RESET</ButtonSecondary>
            </div>

            <Loader v-if="isLoading" />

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
                        <tr v-for="(quizPlay, key) in quizPlays.data" :key="key" class="odd:bg-white even:bg-gray-100">
                            <td class="p-3">{{ key + 1 }}</td>
                            <td class="p-3">
                                <p v-if="'Guest' === quizPlay.username">-</p>
                                <router-link v-else
                                    :to="'/profile/' + quizPlay.display_id + '/' + $createSlug(quizPlay.username)"
                                    class="text-blue-700 font-semibold hover:underline">
                                    {{ quizPlay.username }}
                                </router-link>
                            </td>
                            <td class="p-3">{{ $getDifficultyLevels(quizPlay.level).toUpperCase() }}</td>
                            <td class="p-3 font-bold" v-html="getParticipationData(quizPlay.content)"></td>
                            <td class="p-3 font-bold">{{ getParticipationData(quizPlay.content, 'score') }}</td>
                            <td class="p-3">{{ $formatDate(quizPlay.created_at) }}</td>
                            <td class="p-3 align-middle">
                                <div class="flex justify-end items-center gap-3">
                                    <router-link :to="`/contributions/quiz/plays/${quizPlay.id}`">
                                        <Eye class="w-6 h-6" />
                                    </router-link>
                                </div>
                            </td>
                        </tr>
                        <tr v-if="!isLoading && !quizPlays.data.length">
                            <td class="p-3 text-center" colspan="6">No records found</td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <Pagination v-if="!isLoading" :currentPage="quizPlays.current_page" :lastPage="quizPlays.last_page"
                @page-change="handlePageChange" />
        </div>
    </div>
</template>
