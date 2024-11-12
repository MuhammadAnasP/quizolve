<script setup>
import { ref } from 'vue'
import { onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { useAuthStore } from '../store/authStore';

import Loader from '../components/Loader.vue';
import Comments from '../components/Comments.vue';
import LoginModal from '../components/LoginModal.vue';

const authStore = useAuthStore()

const route = useRoute()
const quizId = Number(route.params.id)
const data = ref({})
const quizDetails = ref({})
const reaction = ref([])
const ratingDetails = ref([])
const remainingStars = ref(1)
const isLoading = ref(true)
const showLoginModal = ref(false)

const createSlug = (text) => {
    return text.toString().toLowerCase().trim().replace(/[^a-z0-9\s-]/g, '').replace(/\s+/g, '-').replace(/-+/g, '-')
}

const doReact = async (reactionType) => {
    if (authStore.isLoggedIn) {
        const reactionData = {
            quiz_id: quizDetails.value.id,
            reaction_type: reactionType
        }
        const response = await axios.post('/quizzes/react', reactionData)
        reaction.value = response.data
    } else {
        showLoginModal.value = true
    }
}

const doRate = async (rating) => {
    if (authStore.isLoggedIn) {
        const ratingData = {
            quiz_id: quizDetails.value.id,
            rating: rating
        }
        const response = await axios.post('/quizzes/rate', ratingData)
        ratingDetails.value = response.data
        remainingStars.value = Math.floor(ratingDetails.value.average_rating)
        if (remainingStars.value === ratingDetails.value.average_rating) {
            remainingStars.value -= 1;
        }
    } else {
        showLoginModal.value = true
    }
}

const averageRatingPercentage = (averageRating) => {
    const decimalPart = averageRating - Math.floor(averageRating);
    const roundedDecimal = Math.round(decimalPart * 100) / 100;
    return roundedDecimal * 100
}

onMounted(async () => {
    try {
        const response = await axios.get('/quizzes/play/' + quizId)
        data.value = response.data
        quizDetails.value = response.data.quiz_details
        reaction.value = response.data.reaction
        ratingDetails.value = response.data.rating
        isLoading.value = false
        remainingStars.value = Math.floor(ratingDetails.value.average_rating)
        if (remainingStars.value === ratingDetails.value.average_rating) {
            remainingStars.value -= 1;
        }
    } catch (error) {
        console.error('Error fetching data: ', error)
    }
});
</script>
<template>
    <LoginModal v-model:display="showLoginModal" />
    <Loader v-if="isLoading" />
    <section v-else class="md:flex">
        <div class="md:w-3/4 border-black mb-5 sm:pr-5">
            <h2 class="text-4xl font-semibold">{{ quizDetails.title }}</h2>
            <div class="mt-2 mb-5">
                {{ quizDetails.description }}
                <p><a href="#quiz-mobile-details" class="md:hidden text-blue-800">View details</a></p>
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
                        &nbsp;<span class="quiz-like-count">{{ reaction.like_count }}</span>
                    </p>
                    <p class="text-lg text-gray-500">|</p>
                    <p class="flex">
                        <svg :class="['w-6', 'cursor-pointer', 'dislike' === reaction.self_reaction ? 'fill-red-500' : '']"
                            @click="doReact('dislike')" viewBox="0 0 20 20" fill="currentColor">
                            <path
                                d="M18 9.5a1.5 1.5 0 11-3 0v-6a1.5 1.5 0 013 0v6zM14 9.667v-5.43a2 2 0 00-1.105-1.79l-.05-.025A4 4 0 0011.055 2H5.64a2 2 0 00-1.962 1.608l-1.2 6A2 2 0 004.44 12H8v4a2 2 0 002 2 1 1 0 001-1v-.667a4 4 0 01.8-2.4l1.4-1.866a4 4 0 00.8-2.4z">
                            </path>
                        </svg>
                        &nbsp;<span class="quiz-dislike-count">{{ reaction.dislike_count }}</span>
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
                    <p class="text-lg text-gray-500 hidden md:block">|</p>
                    <p class="text-sm font-semibold hidden md:block"><span class="quiz-plays-count">{{ data.plays_count
                    }}</span> {{ 1 === data.plays_count ? 'PLAY' : 'PLAYS' }}</p>
                </div>
                <div v-if="quizDetails && quizDetails.category"
                    class="md:flex flex-wrap gap-5 items-center hidden md:block">
                    <p class="text-sm font-semibold">
                        <router-link :to="'/search?category=' + quizDetails.category_id">
                            {{ quizDetails.category.title.toUpperCase() }}
                        </router-link>
                    </p>
                    <p class="text-lg text-gray-500">|</p>
                    <p class="text-sm font-semibold">
                        <router-link :to="'/search?type=' + quizDetails.type">
                            {{ quizDetails.type.toUpperCase().replace(/_/g, ' ') }}
                        </router-link>
                    </p>
                    <p class="text-lg text-gray-500">|</p>
                    <p class="text-md font-semibold text-blue-800 hover:underline">
                        <router-link :to="'/profile/' + quizDetails.user.id + '/' + createSlug(quizDetails.user.username)">
                            {{ quizDetails.user.username }}
                        </router-link>
                    </p>
                </div>
            </div>
            <!-- @if ($component_name)
                <x-dynamic-component :component="$component_name" :quiz_details="$quiz_details" :quiz_data="$quiz_data" :question_count="$question_count" :user_preference="$user_preference" :max_attempted="$max_attempted" />
            @endif -->
            <div
                class="w-full w-full flex items-center justify-center bg-gray-200 shadow-lg border border-gray-300 h-200 p-8 quiz-play-placeholder">
                <svg width="120" viewBox="0 0 24 24" fill="none" stroke="#000000" stroke-width="2" stroke-linecap="round"
                    stroke-linejoin="round">
                    <circle cx="12" cy="12" r="10"></circle>
                    <path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3"></path>
                    <line x1="12" y1="17" x2="12.01" y2="17"></line>
                </svg>
            </div>
            <div class="mt-5 quiz-quick-report-section hidden">
                <div class="flex items-center gap-3 py-5">
                    <h1 class="text-2xl font-semibold">Stats</h1>
                    <select class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer" id="quiz-stats-level"
                        quiz-id="{{ quizDetails.id }}">
                        <option value="">All</option>
                        <option value="easy">Easy</option>
                        <option value="medium">Medium</option>
                        <option value="hard">Hard</option>
                        <option value="expert">Expert</option>
                    </select>
                </div>
                <div class="quiz-score-percentage-report"></div>
                <div class="text-center quiz-report-loader p-5 hidden">
                    <div role="status">
                        <svg aria-hidden="true"
                            class="inline w-10 h-10 text-gray-200 animate-spin dark:text-gray-600 fill-blue-600"
                            viewBox="0 0 100 101" fill="none">
                            <path
                                d="M100 50.5908C100 78.2051 77.6142 100.591 50 100.591C22.3858 100.591 0 78.2051 0 50.5908C0 22.9766 22.3858 0.59082 50 0.59082C77.6142 0.59082 100 22.9766 100 50.5908ZM9.08144 50.5908C9.08144 73.1895 27.4013 91.5094 50 91.5094C72.5987 91.5094 90.9186 73.1895 90.9186 50.5908C90.9186 27.9921 72.5987 9.67226 50 9.67226C27.4013 9.67226 9.08144 27.9921 9.08144 50.5908Z"
                                fill="currentColor" />
                            <path
                                d="M93.9676 39.0409C96.393 38.4038 97.8624 35.9116 97.0079 33.5539C95.2932 28.8227 92.871 24.3692 89.8167 20.348C85.8452 15.1192 80.8826 10.7238 75.2124 7.41289C69.5422 4.10194 63.2754 1.94025 56.7698 1.05124C51.7666 0.367541 46.6976 0.446843 41.7345 1.27873C39.2613 1.69328 37.813 4.19778 38.4501 6.62326C39.0873 9.04874 41.5694 10.4717 44.0505 10.1071C47.8511 9.54855 51.7191 9.52689 55.5402 10.0491C60.8642 10.7766 65.9928 12.5457 70.6331 15.2552C75.2735 17.9648 79.3347 21.5619 82.5849 25.841C84.9175 28.9121 86.7997 32.2913 88.1811 35.8758C89.083 38.2158 91.5421 39.6781 93.9676 39.0409Z"
                                fill="currentFill" />
                        </svg>
                        <span class="sr-only">Loading...</span>
                    </div>
                </div>
            </div>
            <div class="border-t-4 border-blue-800 mt-5">
                <Comments module="quiz" :id="quizDetails.id" />
            </div>
            <div class="border-t-4 border-blue-800 mt-5 hidden md:block">
                <div class="flex justify-between gap-5">

                </div>
            </div>
        </div>
        <div class="md:w-1/4">
            <div class="bg-blue-50 border border-blue-300 p-3 mt-5 flex justify-between quiz-overall-rating-block">
                <div class="flex space-x-1 items-center">
                    <svg v-for="key in Math.floor(ratingDetails.average_rating)" :key="key" class="w-6 text-yellow-400"
                        fill="currentColor" viewBox="0 0 25 25" stroke="none">
                        <path
                            d="M12 2l3.09 6.26L22 9.27l-5 4.87L18.18 21 12 17.27 5.82 21 7 14.14 2 9.27l6.91-1.01L12 2z" />
                    </svg>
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
                        <path d="M12 2l3.09 6.26L22 9.27l-5 4.87L18.18 21 12 17.27 5.82 21 7 14.14 2 9.27l6.91-1.01L12 2z"
                            fill="url(#half-color)" />
                    </svg>
                    <svg v-for="key in (4 - remainingStars)" class="w-6 text-gray-300" fill="currentColor"
                        viewBox="0 0 25 25" stroke="none">
                        <path
                            d="M12 2l3.09 6.26L22 9.27l-5 4.87L18.18 21 12 17.27 5.82 21 7 14.14 2 9.27l6.91-1.01L12 2z" />
                    </svg>
                </div>
                <p>{{ ratingDetails.average_rating }} out of {{ 1 === ratingDetails.rating_count ? '1 rating' :
                    ratingDetails.rating_count + ' ratings' }}</p>
            </div>
            <div class="bg-blue-50 border border-blue-300 p-3 mt-5 md:hidden" id="quiz-mobile-details">
                <h1 class="text-xl font-semibold">Quiz details</h1>
                <div class="mt-3 border-t-2 border-blue-300 py-2">
                    <p class="font-bold">Creator</p>
                    <dl class="font-normal">
                        <dd>- <router-link
                                :to="'/profile/' + quizDetails.user.id + '/' + createSlug(quizDetails.user.username)">
                                {{ quizDetails.user.username }}
                            </router-link></dd>
                    </dl>
                </div>
                <div class="mt-3 border-t-2 border-blue-300 py-2">
                    <p class="font-bold">Category</p>
                    <dl class="font-normal">
                        <dd>- {{ quizDetails.category.title }}</dd>
                    </dl>
                </div>
                <div class="mt-3 border-t-2 border-blue-300 py-2">
                    <p class="font-bold">Type</p>
                    <dl class="font-normal">
                        <dd>- {{ quizDetails.type }}</dd>
                    </dl>
                </div>
                <div class="mt-3 border-t-2 border-blue-300 py-2">
                    <p class="font-semibold"><span class="quiz-plays-count">{{ data.plays_count }}</span> {{ 1 ===
                        data.plays_count ? 'Play' : 'Plays' }}</p>
                </div>
            </div>
            <div class="bg-blue-50 border border-blue-300 p-3 mt-5">
                <router-link v-for="(quizSubcategory, key) in quizDetails.subcategory"
                    :to="'/search?subcategories[]=' + quizSubcategory.id" class="hover:underline">{{ quizSubcategory.title
                    }}</router-link>
            </div>
            <div class="bg-blue-50 border border-blue-300 p-3 mt-5">
                <h1 class="text-xl font-semibold">Difficulty levels</h1>
                <div v-if="'multiple_options' === quizDetails.type || 'items_pick' === quizDetails.type">
                    <div v-if="quizDetails.easy" class="mt-3 border-t-2 border-blue-300 py-2">
                        <p class="font-bold">Easy</p>
                        <dl class="font-normal">
                            <dd>- Question skip option available</dd>
                            <dd>- Wrong answers will not end the quiz</dd>
                            <!-- @php
                                if ($quiz_details->points_eligibility && $quiz_details->points_easy) {
                                    $points_easy = $quiz_details->points_easy;
                                    if ($attempts_count) {
                                        $points_easy = $points_easy - ($points_easy * $quiz_details->points_drop_percentage * $attempts_count / 100);
                                    }
                                    if (0 < $points_easy) {
                                        @endphp
                                        <dd>- Maximum of <span class="font-bold">{{ $points_easy }}</span> points available</dd>
                                        @php
                                    }
                                }
                                @endphp -->
                        </dl>
                    </div>
                    <div v-if="quizDetails.medium" class="mt-3 border-t-2 border-blue-300 py-2">
                        <p class="font-bold">Medium</p>
                        <dl class="font-normal">
                            <dd>- Question skip option not available</dd>
                            <dd>- Wrong answers will not end the quiz</dd>
                            <!-- @php
                                if ($quiz_details->points_eligibility && $quiz_details->points_medium) {
                                    $points_medium = $quiz_details->points_medium;
                                    if ($attempts_count) {
                                        $points_medium = $points_medium - ($points_medium * $quiz_details->points_drop_percentage * $attempts_count / 100);
                                    }
                                    if (0 < $points_medium) {
                                        @endphp
                                        <dd>- Maximum of <span class="font-bold">{{ $points_medium }}</span> points available</dd>
                                        @php
                                    }
                                }
                                @endphp -->
                        </dl>
                    </div>
                    <div v-if="quizDetails.hard" class="mt-3 border-t-2 border-blue-300 py-2">
                        <p class="font-bold">Hard</p>
                        <dl class="font-normal">
                            <dd>- Question skip option available</dd>
                            <dd>- Wrong answers will instantly end the quiz</dd>
                            <!-- @php
                                if ($quiz_details->points_eligibility && $quiz_details->points_hard) {
                                    $points_hard = $quiz_details->points_hard;
                                    if ($attempts_count) {
                                        $points_hard = $points_hard - ($points_hard * $quiz_details->points_drop_percentage * $attempts_count / 100);
                                    }
                                    if (0 < $points_hard) {
                                        @endphp
                                        <dd>- Maximum of <span class="font-bold">{{ $points_hard }}</span> points available</dd>
                                        @php
                                    }
                                }
                                @endphp -->
                        </dl>
                    </div>
                    <div v-if="quizDetails.expert" class="mt-3 border-t-2 border-blue-300 py-2">
                        <p class="font-bold">Expert</p>
                        <dl class="font-normal">
                            <dd>- Question skip option not available</dd>
                            <dd>- Wrong answers will instantly end the quiz</dd>
                            <!-- @php
                                if ($quiz_details->points_eligibility && $quiz_details->points_expert) {
                                    $points_expert = $quiz_details->points_expert;
                                    if ($attempts_count) {
                                        $points_expert = $points_expert - ($points_expert * $quiz_details->points_drop_percentage * $attempts_count / 100);
                                    }
                                    if (0 < $points_expert) {
                                        @endphp
                                        <dd>- Maximum of <span class="font-bold">{{ $points_expert }}</span> points available</dd>
                                        @php
                                    }
                                }
                                @endphp -->
                        </dl>
                    </div>
                </div>
                <div v-if="'guess_and_type' === quizDetails.type">
                    <div v-if="quizDetails.easy" class="mt-3 border-t-2 border-blue-300 py-2">
                        <p class="font-bold">Easy</p>
                        <dl class="font-normal">
                            <dd>- Wild guess option</dd>
                            <!-- @php
                                if ($quiz_details->points_eligibility && $quiz_details->points_easy) {
                                    $points_easy = $quiz_details->points_easy;
                                    if ($attempts_count) {
                                        $points_easy = $points_easy - ($points_easy * $quiz_details->points_drop_percentage * $attempts_count / 100);
                                    }
                                    if (0 < $points_easy) {
                                        @endphp
                                        <dd>- Maximum of <span class="font-bold">{{ $points_easy }}</span> points available</dd>
                                        @php
                                    }
                                }
                                @endphp -->
                        </dl>
                    </div>
                    <div v-if="quizDetails.medium" class="mt-3 border-t-2 border-blue-300 py-2">
                        <p class="font-bold">Medium</p>
                        <dl class="font-normal">
                            <dd>- Hint skip option available</dd>
                            <!-- @php
                                if ($quiz_details->points_eligibility && $quiz_details->points_medium) {
                                    $points_medium = $quiz_details->points_medium;
                                    if ($attempts_count) {
                                        $points_medium = $points_medium - ($points_medium * $quiz_details->points_drop_percentage * $attempts_count / 100);
                                    }
                                    if (0 < $points_medium) {
                                        @endphp
                                        <dd>- Maximum of <span class="font-bold">{{ $points_medium }}</span> points available</dd>
                                        @php
                                    }
                                }
                                @endphp -->
                        </dl>
                    </div>

                    <div v-if="quizDetails.hard" class="mt-3 border-t-2 border-blue-300 py-2">
                        <p class="font-bold">Hard</p>
                        <dl class="font-normal">
                            <dd>- Need to follow the order strictly</dd>
                            <!-- @php
                                if ($quiz_details->points_eligibility && $quiz_details->points_hard) {
                                    $points_hard = $quiz_details->points_hard;
                                    if ($attempts_count) {
                                        $points_hard = $points_hard - ($points_hard * $quiz_details->points_drop_percentage * $attempts_count / 100);
                                    }
                                    if (0 < $points_hard) {
                                        @endphp
                                        <dd>- Maximum of <span class="font-bold">{{ $points_hard }}</span> points available</dd>
                                        @php
                                    }
                                }
                                @endphp -->
                        </dl>
                    </div>
                </div>
            </div>
            <div class="md:hidden">
                <!-- <x-quiz-quick-list heading="Subcategory quizzes" :quizzes="$subcategory_quizzes" />
                <x-quiz-quick-list heading="Category quizzes" :quizzes="$category_quizzes" />
                <x-quiz-quick-list heading="Featured quizzes" :quizzes="$featured_quizzes" /> -->
            </div>
            <!-- <x-quiz-quick-list heading="Latest quizzes" :quizzes="$latest_quizzes" /> -->
        </div>
    </section>
</template>