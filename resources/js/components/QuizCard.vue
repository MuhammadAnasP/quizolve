<script setup>
import { ref, onMounted } from 'vue';
import { useAuthStore } from '../store/authStore';

import Shuffle from './icons/Shuffle.vue';
import Star from './icons/Star.vue';
import GuessAndType from './icons/GuessAndType.vue';
import MultipleChoice from './icons/MultipleChoice.vue';

const props = defineProps({
    details: Object
});

const authStore = useAuthStore();
const userAttempts = ref(0);
const pointsCreditedUserAttempts = ref(0);

const toggleFeatured = async (id) => {
    const response = await axios.post(`/quizzes/${id}/toggle-featured`);
    console.log(response);
}

const truncateDescription = (description) => {
    return description.length > 50
        ? description.substring(0, 50) + '...'
        : description;
}

onMounted(() => {
    userAttempts.value = props.details.user_attempt && props.details.user_attempt.length ? props.details.user_attempt[0].attempts : 0;
    pointsCreditedUserAttempts.value = props.details.user_attempt && props.details.user_attempt.length ? props.details.user_attempt[0].points_credited_attempts : 0;
});
</script>

<template>
    <div
        class="relative bg-gradient-to-b from-blue-100 to-blue-50 shadow-lg rounded-md overflow-hidden border-2 border-blue-800">
        <div v-if="authStore.isLoggedIn && authStore.userData.is_admin" :class="[
            'absolute right-0 top-0 w-6 h-6 text-white text-sm font-bold flex items-center justify-center rounded-md',
            details.featured ? 'bg-green-800' : 'bg-red-800'
        ]" @click="toggleFeatured(details.display_id)">
        </div>

        <router-link :to="'/quiz/play/' + details.display_id + '/' + $createSlug(details.title)">
            <div class="p-4">
                <h2 :class="['text-xl font-bold', userAttempts ? 'text-blue-700' : '']">
                    {{ details.title }}
                </h2>
                <!-- <div class="flex justify-between mt-2">
                    <p :class="['text-sm font-semibold', userAttempts ? 'text-blue-700' : '']">
                        {{ details.category ? details.category.title.toUpperCase() : '---' }}
                    </p>
                    <div class="text-sm font-bold border-2 border-blue-900 px-2 py-1 tracking-wider rounded-md">
                        <GuessAndType v-if="'guess_and_type' === details.type" class="w-4 h-4" />
                        <MultipleChoice v-if="'multiple_options' === details.type" class="w-4 h-4" />
                    </div>
                </div> -->
                <div class="flex justify-between mt-2">
                    <p :class="['text-sm font-semibold', userAttempts ? 'text-blue-700' : '']">
                        {{ details.category ? details.category.title.toUpperCase() : '---' }}
                    </p>
                    <div class="flex items-center gap-2">
                        <div :class="['w-4 h-4 rounded-md', details.category?.color_class || 'bg-gray-400']"></div>
                        <!-- <div class="w-4 h-4 bg-red-600 rounded-md"></div> -->
                        <div class="text-sm font-bold border-2 border-blue-900 px-2 py-1 tracking-wider rounded-md">
                            <GuessAndType v-if="'guess_and_type' === details.type" class="w-4 h-4" />
                            <MultipleChoice v-if="'multiple_options' === details.type" class="w-4 h-4" />
                        </div>
                    </div>
                </div>

                <div class="flex justify-between mt-2 border-y-2 border-r-2 border-blue-900 rounded-md">
                    <div class="flex gap-1 items-center">
                        <div v-if="details.level_one" class="bg-blue-300 p-2 rounded-md"></div>
                        <div v-if="details.level_two" class="bg-blue-500 p-2 rounded-md"></div>
                        <div v-if="details.level_three" class="bg-blue-700 p-2 rounded-md"></div>
                        <div v-if="details.level_four" class="bg-blue-900 p-2 rounded-md"></div>
                    </div>
                    <div class="flex gap-1 items-center">
                        <Shuffle v-if="details.shuffle_question" class="text-blue-900" />
                        <Star v-if="details.points_eligibility && (
                            !pointsCreditedUserAttempts ||
                            (100 !== details.points_drop_percentage && (
                                [75, 50].includes(details.points_drop_percentage) && pointsCreditedUserAttempts < 2 ||
                                (details.points_drop_percentage === 25 && pointsCreditedUserAttempts < 3)
                            ))
                        )" class="w-5 h-5 text-blue-900" />
                        <Star v-else class="w-5 h-5 text-gray-300" />
                        <div class="text-sm font-bold bg-blue-900 text-white px-2 py-1 tracking-wider">{{
                            $formatTime(details.time) }}
                        </div>
                    </div>
                </div>
                <p :class="['mt-2 text-sm font-semibold', userAttempts ? 'text-blue-700' : '']">
                    {{ truncateDescription(details.description) }}
                </p>
            </div>
            <!-- <div :class="['p-1', details.category?.color_class || 'bg-gray-400']"></div> -->
        </router-link>
    </div>
</template>