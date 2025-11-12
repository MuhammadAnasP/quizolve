<script setup>
import { ref, onMounted } from 'vue';
import { useRoute } from 'vue-router';

import Loader from '../../components/Loader.vue';

const route = useRoute();
const answerId = Number(route.params.id);

const quizDetails = ref({});
const questionDetails = ref([]);
const answerDetails = ref([]);
const userDetails = ref({});

const isLoading = ref(true);

onMounted(async () => {
    try {
        const response = await axios.get(`/contributions/quizzes/plays/${answerId}`);
        quizDetails.value = response.data.quiz;
        questionDetails.value = response.data.questions;
        answerDetails.value = response.data.answer;
        userDetails.value = response.data.user;
    } catch (error) {
        console.error('Error fetching contributed quiz play data: ', error);
    }
    isLoading.value = false;
});
</script>

<template>
    <Loader v-if="isLoading" />
    <section v-else class="lg:flex">
        <div class="lg:w-3/4 border-black mb-5 sm:pr-5">
            <h2 class="text-4xl font-semibold">{{ quizDetails.title }}</h2>
            <div class="mt-2 mb-5">
                <p>
                    Submitted by -
                    <router-link v-if="userDetails"
                        :to="'/profile/' + userDetails.display_id + '/' + $createSlug(userDetails.username)"
                        class="text-blue-700 font-semibold hover:underline">
                        {{ userDetails.username }}
                    </router-link>
                    <span v-else>Guest</span>
                </p>
            </div>
            <div class="flex flex-wrap justify-between items-center py-5 border-t-4 border-blue-800">
                <div class="flex flex-wrap gap-5 items-center">
                    <p v-if="Number(answerDetails.points_credited) !== 0"
                        class="flex items-center justify-center text-green-500 text-center text-3xl font-bold">
                        +{{ Number(answerDetails.points_credited) % 1 === 0
                            ? Number(answerDetails.points_credited)
                            : Number(answerDetails.points_credited).toFixed(2) }}
                        <span class="ml-2 text-sm self-center">POINTS</span>
                    </p>
                    <p v-else class="text-sm font-semibold text-red-500">
                        NO POINTS
                    </p>
                    <p class="text-lg text-gray-500">|</p>
                    <p class="text-sm font-semibold">
                        {{ $getDifficultyLevels(answerDetails.level).toUpperCase() }}
                    </p>
                    <p class="text-lg text-gray-500">|</p>
                    <p class="text-sm font-semibold">
                        {{ $formatDate(answerDetails.created_at) }}
                    </p>
                </div>
                <div class="lg:flex flex-wrap gap-5 items-center hidden lg:block">
                    <h1
                        :class="`text-3xl font-bold min-w-[100px] ${answerDetails.content_summary.time_increased ? 'text-orange-500' : 'text-black'}`">
                        {{
                            $formatTime(answerDetails.content_summary.user_time) + '/' +
                            $formatTime(answerDetails.content_summary.total_time) }}</h1>
                    <h1 class="text-3xl font-bold">{{ answerDetails.content_summary.user_score + '/' +
                        answerDetails.content_summary.total_score }}</h1>
                </div>
            </div>
            <div class="py-5 border-t-2 border-blue-100">
                <div v-if="'multiple_options' === quizDetails.type">
                    <div v-for="(questionDetail, key) in questionDetails" :key="key"
                        class="p-3 bg-blue-50 mb-6 rounded-md border-2 border-blue-800">
                        <label v-if="quizDetails.rich_question" v-html="questionDetail.title" class="text-lg"></label>
                        <label v-else class="text-lg font-bold">
                            {{ key + 1 + '. ' + questionDetail.title }}
                        </label>

                        <div class="border-t-2 border-blue-800 pt-3 mt-3">
                            <div v-for="(questionItem, itemKey) in questionDetail.content" :key="itemKey" :class="[
                                'mb-2 flex gap-3 p-2 rounded',
                                questionDetail.answer
                                    ? questionItem.value === questionDetail.answer && questionDetail.is_correct
                                        ? 'bg-green-500 text-white'
                                        : !questionDetail.is_correct && questionItem.is_correct
                                            ? 'bg-green-500 text-white'
                                            : !questionDetail.is_correct && questionItem.value === questionDetail.answer
                                                ? 'bg-red-500 text-white'
                                                : ''
                                    : questionItem.is_correct
                                        ? 'bg-red-500 text-white'
                                        : ''
                            ]">
                                <svg viewBox="0 0 24 24" width="24" height="24">
                                    <polygon points="8,5 8,19 19,12" fill="black" />
                                </svg>
                                <p>{{ questionItem.label }}</p>
                            </div>
                        </div>
                    </div>
                </div>
                <div v-else-if="'guess_and_type' === quizDetails.type">
                    <div class="grid gap-4 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4">
                        <div v-for="(questionDetail, key) in questionDetails" :key="key"
                            class="p-4 bg-blue-50 border-2 font-semibold rounded-md"
                            :class="questionDetail.is_correct ? 'text-green-500 border-green-500' : 'text-red-500 border-red-500'">
                            {{ questionDetail.title }}
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <aside class="lg:w-1/4">
            <div class="bg-blue-50 border border-blue-300 p-3 mt-5 lg:hidden" id="quiz-mobile-details">
                <h1 class="text-xl font-semibold">Quiz details</h1>
                <div class="mt-3 border-t-2 border-blue-300 py-2">
                    <p class="font-bold">Time</p>
                    <dl class="font-normal">
                        <dd :class="answerDetails.content_summary.time_increased ? 'text-orange-500' : 'text-black'">-
                            {{ $formatTime(answerDetails.content_summary.user_time) + '/' +
                                $formatTime(answerDetails.content_summary.total_time) }}</dd>
                    </dl>
                    <p class="font-bold">Score</p>
                    <dl class="font-normal">
                        <dd>- {{ answerDetails.content_summary.user_score + '/' +
                            answerDetails.content_summary.total_score }}</dd>
                    </dl>
                </div>
            </div>
            <div class="lg:hidden">
                <!-- <x-quiz-quick-list heading="Subcategory quizzes" :quizzes="$subcategory_quizzes" />
                <x-quiz-quick-list heading="Category quizzes" :quizzes="$category_quizzes" />
                <x-quiz-quick-list heading="Featured quizzes" :quizzes="$featured_quizzes" /> -->
            </div>
            <!-- <x-quiz-quick-list heading="Latest quizzes" :quizzes="$latest_quizzes" /> -->
        </aside>
    </section>
</template>