<script setup>
import { ref, nextTick, markRaw, watch, onMounted } from 'vue';
import { useRoute } from 'vue-router';
import { useAuthStore } from '../store/authStore';

import GuessAndType from './Play/GuessAndType.vue';
import ItemsPick from './Play/ItemsPick.vue';
import MultipleOptions from './Play/MultipleOptions.vue';
import PercentageReport from './Report/Percentage.vue';
import Loader from '../components/Loader.vue';
import Comments from '../components/Comments.vue';
import LoginModal from '../components/LoginModal.vue';
import Star from '../components/icons/Star.vue';
import QuizSideList from '../components/QuizSideList.vue';

const authStore = useAuthStore();

const route = useRoute();

let displayId = Number(route.params.id);

let currentComponent = markRaw('');

const quizNotStarted = ref(true);

const data = ref({});
const quizDetails = ref({});
const reaction = ref([]);
const ratingDetails = ref([]);
const remainingStars = ref(1);
const playsCount = ref(0);

const pointsLevelOne = ref(0);
const pointsLevelTwo = ref(0);
const pointsLevelThree = ref(0);
const pointsLevelFour = ref(0);

const statsData = ref({});
const statsHeader = ref({});
const showStats = ref(false);
const statsLoading = ref(false);
const statsDifficultyLevel = ref('');
const statsSection = ref(null);

const relatedQuizzes = ref([]);
const categoryQuizzes = ref([]);

const isLoading = ref(true);
const showLoginModal = ref(false);

const doReact = async (reactionType) => {
    if (authStore.isLoggedIn) {
        const reactionData = {
            reaction_type: reactionType
        };
        const response = await axios.post(`/quizzes/${quizDetails.value.display_id}/react`, reactionData);
        reaction.value = response.data;
    } else {
        showLoginModal.value = true;
    }
}

const doRate = async (rating) => {
    if (authStore.isLoggedIn) {
        const ratingData = {
            rating: rating
        };
        const response = await axios.post(`/quizzes/${quizDetails.value.display_id}/rate`, ratingData);
        ratingDetails.value = response.data;
        remainingStars.value = Math.floor(ratingDetails.value.average_rating);
        if (remainingStars.value === ratingDetails.value.average_rating) {
            remainingStars.value -= 1;
        }
    } else {
        showLoginModal.value = true;
    }
}

const averageRatingPercentage = (averageRating) => {
    const decimalPart = averageRating - Math.floor(averageRating);
    const roundedDecimal = Math.round(decimalPart * 100) / 100;
    return roundedDecimal * 100;
}

const viewStats = async (difficultyLevel = '', scroll = true) => {
    if (difficultyLevel === '') {
        difficultyLevel = statsDifficultyLevel.value;
    } else {
        statsDifficultyLevel.value = difficultyLevel;
    }
    statsLoading.value = true;
    try {
        const statsResponse = await axios.get(`/quizzes/${quizDetails.value.display_id}/stats`, {
            params: { difficulty_level: difficultyLevel }
        });
        statsData.value = statsResponse.data.content;
        statsHeader.value = statsResponse.data.header;
        showStats.value = true;
        statsLoading.value = false;
        nextTick(() => {
            if (statsSection.value && scroll) {
                statsSection.value.scrollIntoView({ behavior: 'smooth' });
            }
        });
    } catch (error) {
        console.error('Error fetching stats: ', error);
    }
}

const getQuizData = async () => {
    try {
        const response = await axios.get(`/quizzes/${displayId}/play/`);

        data.value = response.data;

        quizDetails.value = response.data.quiz_details;
        reaction.value = response.data.reaction;
        ratingDetails.value = response.data.rating;

        playsCount.value = quizDetails.value.plays;

        isLoading.value = false;

        remainingStars.value = Math.floor(ratingDetails.value.average_rating);
        if (remainingStars.value === ratingDetails.value.average_rating) {
            remainingStars.value -= 1;
        }

        switch (quizDetails.value.type) {
            case 'guess_and_type':
                currentComponent = GuessAndType;
                break;
            case 'items_pick':
                currentComponent = ItemsPick;
                break;
            case 'multiple_options':
                currentComponent = MultipleOptions;
                break;
        }

        if (quizDetails.value.points_eligibility && quizDetails.value.points_level_one) {
            pointsLevelOne.value = quizDetails.value.points_level_one;
            if (data.value.pc_attempts_count) {
                pointsLevelOne.value = pointsLevelOne.value - (pointsLevelOne.value * quizDetails.value.points_drop_percentage * data.value.pc_attempts_count / 100);
                if (pointsLevelOne.value < 0) {
                    pointsLevelOne.value = 0;
                }
            }
        }

        if (quizDetails.value.points_eligibility && quizDetails.value.points_level_two) {
            pointsLevelTwo.value = quizDetails.value.points_level_two;
            if (data.value.pc_attempts_count) {
                pointsLevelTwo.value = pointsLevelTwo.value - (pointsLevelTwo.value * quizDetails.value.points_drop_percentage * data.value.pc_attempts_count / 100);
                if (pointsLevelTwo.value < 0) {
                    pointsLevelTwo.value = 0;
                }
            }
        }

        if (quizDetails.value.points_eligibility && quizDetails.value.points_level_three) {
            pointsLevelThree.value = quizDetails.value.points_level_three;
            if (data.value.pc_attempts_count) {
                pointsLevelThree.value = pointsLevelThree.value - (pointsLevelThree.value * quizDetails.value.points_drop_percentage * data.value.pc_attempts_count / 100);
                if (pointsLevelThree.value < 0) {
                    pointsLevelThree.value = 0;
                }
            }
        }

        if (quizDetails.value.points_eligibility && quizDetails.value.points_level_four) {
            pointsLevelFour.value = quizDetails.value.points_level_four;
            if (data.value.pc_attempts_count) {
                pointsLevelFour.value = pointsLevelFour.value - (pointsLevelFour.value * quizDetails.value.points_drop_percentage * data.value.pc_attempts_count / 100);
                if (pointsLevelFour.value < 0) {
                    pointsLevelFour.value = 0;
                }
            }
        }

        relatedQuizzes.value = response.data.related_quizzes;
        categoryQuizzes.value = response.data.category_quizzes;
    } catch (error) {
        console.error('Error fetching data: ', error);
    }
}

watch(() => route.params.id, (newQuizId) => {
    displayId = newQuizId;
    getQuizData();
});

onMounted(() => {
    getQuizData();
});
</script>

<template>
    <LoginModal v-model:display="showLoginModal" />
    <Loader v-if="isLoading" />
    <section v-else class="lg:flex">
        <div class="lg:w-3/4 border-black mb-5 sm:pr-5">
            <h2 class="text-4xl font-semibold">{{ quizDetails.title }}</h2>
            <div class="mt-2 mb-5">
                {{ quizDetails.description }}
                <p><a href="#quiz-mobile-details" class="lg:hidden text-blue-800">View details</a></p>
            </div>
            <div class="flex flex-wrap justify-between items-center py-5 border-t-4 border-blue-800">
                <div class="flex flex-wrap gap-5 items-center">
                    <p class="flex">
                        <svg :class="['w-6', 'cursor-pointer', 'like' === reaction.self_reaction ? 'fill-green-500' : '']"
                            @click="doReact('like')" viewBox="0 0 20 20" fill="currentColor">
                            <path
                                d="M2 10.5a1.5 1.5 0 113 0v6a1.5 1.5 0 01-3 0v-6zM6 10.333v5.43a2 2 0 001.106 1.79l.05.025A4 4 0 008.943 18h5.416a2 2 0 001.962-1.608l1.2-6A2 2 0 0015.56 8H12V4a2 2 0 00-2-2 1 1 0 00-1 1v.667a4 4 0 01-.8 2.4L6.8 7.933a4 4 0 00-.8 2.4z">
                            </path>
                        </svg>
                        <!-- &nbsp;<span class="quiz-like-count font-bold">{{ $formatNumber(reaction.like_count) }}</span> -->
                    </p>
                    <p class="text-lg text-gray-500">|</p>
                    <p class="flex">
                        <svg :class="['w-6', 'cursor-pointer', 'dislike' === reaction.self_reaction ? 'fill-red-500' : '']"
                            @click="doReact('dislike')" viewBox="0 0 20 20" fill="currentColor">
                            <path
                                d="M18 9.5a1.5 1.5 0 11-3 0v-6a1.5 1.5 0 013 0v6zM14 9.667v-5.43a2 2 0 00-1.105-1.79l-.05-.025A4 4 0 0011.055 2H5.64a2 2 0 00-1.962 1.608l-1.2 6A2 2 0 004.44 12H8v4a2 2 0 002 2 1 1 0 001-1v-.667a4 4 0 01.8-2.4l1.4-1.866a4 4 0 00.8-2.4z">
                            </path>
                        </svg>
                        <!-- &nbsp;<span class="quiz-dislike-count font-bold">{{ $formatNumber(reaction.dislike_count) }}</span> -->
                    </p>
                    <p class="text-lg text-gray-500">|</p>
                    <div class="quiz-rating-block">
                        <div class="flex space-x-1">
                            <svg v-for="key in 5" @click="doRate(key)"
                                :class="['w-6', 'cursor-pointer', key <= ratingDetails.self_rating ? 'text-yellow-400' : 'text-gray-300 hover:text-yellow-400']"
                                fill="currentColor" viewBox="0 0 25 25" stroke="none">
                                <path
                                    d="M12 2l3.09 6.26L22 9.27l-5 4.87L18.18 21 12 17.27 5.82 21 7 14.14 2 9.27l6.91-1.01L12 2z" />
                            </svg>
                        </div>
                        <input type="hidden" id="quiz-user-rating" value="0">
                    </div>
                    <!-- <p class="text-lg text-gray-500 hidden lg:block">|</p>
                    <p class="text-sm font-semibold hidden lg:block">
                        <span class="quiz-plays-count">{{ $formatNumber(playsCount) }}</span> {{ 1 === playsCount ?
                            'PLAY' : 'PLAYS' }}
                    </p> -->
                </div>
                <div v-if="quizDetails && quizDetails.category"
                    class="lg:flex flex-wrap gap-5 items-center hidden lg:block">
                    <p class="text-sm font-semibold text-blue-800 hover:bg-blue-100">
                        <router-link :to="'/search?category=' + quizDetails.category_id">
                            {{ quizDetails.category ? quizDetails.category.title.toUpperCase() : '---' }}
                        </router-link>
                    </p>
                    <p class="text-lg text-gray-500">|</p>
                    <p class="text-sm font-semibold text-blue-800 hover:bg-blue-100">
                        <router-link :to="'/search?type=' + quizDetails.type">
                            {{ quizDetails.type.toUpperCase().replace(/_/g, ' ') }}
                        </router-link>
                    </p>
                    <p class="text-lg text-gray-500">|</p>
                    <p class="text-md font-semibold text-blue-800 hover:underline">
                        <router-link
                            :to="'/profile/' + quizDetails.user.display_id + '/' + $createSlug(quizDetails.user.username)">
                            {{ quizDetails.user.username }}
                        </router-link>
                    </p>
                </div>
            </div>
            <component :is="currentComponent" :quizDetails="quizDetails" :userPreferences="data.user_preference"
                :maxAttempted="data.max_attempted" @quiz-started="quizNotStarted = false"
                @quiz-submitted="!authStore.isLoggedIn || (authStore.isLoggedIn && authStore.userData.user_id !== quizDetails.user.id) ? playsCount++ : playsCount"
                @view-stats="viewStats">
            </component>
            <div v-if="quizNotStarted"
                class="w-full flex items-center justify-center bg-gray-200 border-2 border-blue-800 h-[250px] p-8 rounded-md">
                <svg width="120" viewBox="0 0 24 24" fill="none" stroke="#000000" stroke-width="2"
                    stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="10"></circle>
                    <path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3"></path>
                    <line x1="12" y1="17" x2="12.01" y2="17"></line>
                </svg>
            </div>
            <div v-if="showStats" ref="statsSection" class="mt-5">
                <div class="flex items-center gap-3 py-5">
                    <h1 class="text-2xl font-semibold">Stats</h1>
                    <select @change="viewStats('', false)" v-model="statsDifficultyLevel"
                        class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer">
                        <option value="">All</option>
                        <option v-if="quizDetails.level_one" value="level_one">Level 1</option>
                        <option v-if="quizDetails.level_two" value="level_two">Level 2</option>
                        <option v-if="quizDetails.level_three" value="level_three">Level 3</option>
                        <option v-if="quizDetails.level_four" value="level_four">Level 4</option>
                    </select>
                </div>
                <Loader v-if="statsLoading" />
                <PercentageReport v-else :data="statsData" :header="statsHeader" />
            </div>
            <div class="border-t-4 border-blue-800 mt-5">
                <Comments module="quizzes" :id="quizDetails.display_id" />
            </div>
            <div class="border-t-4 border-blue-800 mt-5 hidden lg:block">
                <div class="flex justify-between gap-5">

                </div>
            </div>
        </div>
        <aside class="lg:w-1/4">
            <div
                class="bg-blue-50 border-2 border-blue-800 p-3 mt-5 flex justify-between quiz-overall-rating-block rounded-md">
                <div class="flex space-x-1 items-center">
                    <Star v-for="key in Math.floor(ratingDetails.average_rating)" :key="key"
                        class="w-6 h-6 text-yellow-400" />
                    <svg v-if="averageRatingPercentage(ratingDetails.average_rating)" class="w-6" fill="none"
                        viewBox="0 0 25 25" stroke="none">
                        <defs>
                            <linearGradient id="half-color" x1="0%" y1="0%" x2="100%" y2="0%">
                                <stop :offset="`${averageRatingPercentage(ratingDetails.average_rating)}%`"
                                    style="stop-color: rgb(250 204 21); stop-opacity: 1" />
                                <stop :offset="`${100 - averageRatingPercentage(ratingDetails.average_rating)}%`"
                                    style="stop-color: rgb(209 213 219); stop-opacity: 1" />
                            </linearGradient>
                        </defs>
                        <path
                            d="M12 2l3.09 6.26L22 9.27l-5 4.87L18.18 21 12 17.27 5.82 21 7 14.14 2 9.27l6.91-1.01L12 2z"
                            fill="url(#half-color)" />
                    </svg>
                    <Star v-for="key in (4 - remainingStars)" :key="key" class="w-6 h-6 text-gray-300" />
                </div>
                <p>{{ ratingDetails.average_rating }} out of {{ 1 === ratingDetails.rating_count ? '1 rating' :
                    $formatNumber(ratingDetails.rating_count) + ' ratings' }}</p>
            </div>
            <div class="bg-blue-50 border-2 border-blue-800 p-3 mt-5 lg:hidden rounded-md" id="quiz-mobile-details">
                <h1 class="text-xl font-semibold">Quiz details</h1>
                <div class="mt-3 border-t-2 border-blue-800 py-2">
                    <p class="font-bold">Creator</p>
                    <dl class="font-normal">
                        <dd>
                            - <router-link
                                :to="'/profile/' + quizDetails.user.display_id + '/' + $createSlug(quizDetails.user.username)"
                                class="hover:underline">
                                {{ quizDetails.user.username }}
                            </router-link></dd>
                    </dl>
                </div>
                <div class="mt-3 border-t-2 border-blue-800 py-2">
                    <p class="font-bold">Category</p>
                    <dl class="font-normal">
                        <dd>
                            - <router-link :to="'/search?category=' + quizDetails.category_id"
                                class="hover:underline">{{
                                    quizDetails.category ?
                                        quizDetails.category.title : '---' }}</router-link>
                        </dd>
                    </dl>
                </div>
                <div class="mt-3 border-t-2 border-blue-800 py-2">
                    <p class="font-bold">Type</p>
                    <dl class="font-normal">
                        <dd>
                            - <router-link :to="'/search?type=' + quizDetails.type" class="hover:underline">
                                {{ quizDetails.type.toUpperCase().replace(/_/g, ' ') }}
                            </router-link></dd>
                    </dl>
                </div>
                <!-- <div class="mt-3 border-t-2 border-blue-800 py-2">
                    <p class="font-semibold"><span class="quiz-plays-count">{{ $formatNumber(playsCount) }}</span>
                        {{ 1 === playsCount ? 'Play' : 'Plays' }}
                    </p>
                </div> -->
            </div>
            <div v-if="quizDetails.subcategory.length"
                class="bg-blue-50 border-2 border-blue-800 p-3 mt-5 flex flex-wrap gap-3 rounded-md">
                <div v-for="(quizSubcategory, key) in quizDetails.subcategory">
                    {{ (0 !== key ? '|' : '') }}
                    <router-link v-if="quizSubcategory.title" :to="'/search?subCategories=' + quizSubcategory.id"
                        class="hover:underline">
                        {{ quizSubcategory.title }}
                    </router-link>
                </div>
            </div>
            <div class="bg-blue-50 border-2 border-blue-800 p-3 mt-5 rounded-md">
                <h1 class="text-xl font-semibold">Difficulty levels</h1>
                <div v-if="'multiple_options' === quizDetails.type || 'items_pick' === quizDetails.type">
                    <div v-if="quizDetails.level_one" class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 1</p>
                            <div class="bg-blue-300 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Question skip option available</dd>
                            <dd>- Wrong answers will not end the quiz</dd>
                            <dd v-if="pointsLevelOne">- Maximum of
                                <span class="font-bold">{{ pointsLevelOne }}</span>
                                points available
                            </dd>
                        </dl>
                    </div>
                    <div v-if="quizDetails.level_two" class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 2</p>
                            <div class="bg-blue-500 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Question skip option not available</dd>
                            <dd>- Wrong answers will not end the quiz</dd>
                            <dd v-if="pointsLevelTwo">- Maximum of
                                <span class="font-bold">{{ pointsLevelTwo }}</span>
                                points available
                            </dd>
                        </dl>
                    </div>
                    <div v-if="quizDetails.level_three" class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 3</p>
                            <div class="bg-blue-700 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Question skip option available</dd>
                            <dd>- Wrong answers will instantly end the quiz</dd>
                            <dd v-if="pointsLevelThree">- Maximum of
                                <span class="font-bold">{{ pointsLevelThree }}</span>
                                points available
                            </dd>
                        </dl>
                    </div>
                    <div v-if="quizDetails.level_four" class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 4</p>
                            <div class="bg-blue-900 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Question skip option not available</dd>
                            <dd>- Wrong answers will instantly end the quiz</dd>
                            <dd v-if="pointsLevelFour">- Maximum of
                                <span class="font-bold">{{ pointsLevelFour }}</span>
                                points available
                            </dd>
                        </dl>
                    </div>
                </div>
                <div v-if="'guess_and_type' === quizDetails.type">
                    <div v-if="quizDetails.level_one" class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 1</p>
                            <div class="bg-blue-300 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Wild guess option</dd>
                            <dd v-if="pointsLevelOne">- Maximum of
                                <span class="font-bold">{{ pointsLevelOne }}</span>
                                points available
                            </dd>
                        </dl>
                    </div>
                    <div v-if="quizDetails.level_two" class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 2</p>
                            <div class="bg-blue-500 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Hint skip option available</dd>
                            <dd v-if="pointsLevelTwo">- Maximum of
                                <span class="font-bold">{{ pointsLevelTwo }}</span>
                                points available
                            </dd>
                        </dl>
                    </div>

                    <div v-if="quizDetails.level_three" class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 3</p>
                            <div class="bg-blue-700 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Need to follow the order strictly</dd>
                            <dd v-if="pointsLevelThree">- Maximum of
                                <span class="font-bold">{{ pointsLevelThree }}</span>
                                points available
                            </dd>
                        </dl>
                    </div>

                    <div v-if="quizDetails.level_four" class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 4</p>
                            <div class="bg-blue-900 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Need to enter correct answer</dd>
                            <dd v-if="pointsLevelFour">- Maximum of
                                <span class="font-bold">{{ pointsLevelFour }}</span>
                                points available
                            </dd>
                        </dl>
                    </div>
                </div>
            </div>
            <div>
                <QuizSideList v-if="relatedQuizzes.length" heading="Related quizzes" :quizzes="relatedQuizzes" />
                <QuizSideList v-if="categoryQuizzes.length"
                    :heading="`Based on ${quizDetails.category ? quizDetails.category.title : 'the category'}`"
                    :quizzes="categoryQuizzes" />
            </div>
        </aside>
    </section>
</template>