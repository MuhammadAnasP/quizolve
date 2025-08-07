<script setup>
import { ref, onMounted } from 'vue';
import { useAuthStore } from '../store/authStore';

import Shuffle from './icons/Shuffle.vue';
import Star from './icons/Star.vue';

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

const getFormattedTime = (seconds) => {
    const minutes = Math.floor(seconds / 60);
    seconds = seconds % 60;
    return `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
}

const truncateDescription = (description) => {
    return description.length > 50
        ? description.substring(0, 50) + '...'
        : description;
}

const createSlug = (text) => {
    return text.toString().toLowerCase().trim().replace(/[^a-z0-9\s-]/g, '').replace(/\s+/g, '-').replace(/-+/g, '-');
}

onMounted(() => {
    userAttempts.value = props.details.user_attempt && props.details.user_attempt.length ? props.details.user_attempt[0].attempts : 0;
    pointsCreditedUserAttempts.value = props.details.user_attempt && props.details.user_attempt.length ? props.details.user_attempt[0].points_credited_attempts : 0;
});
</script>

<template>
    <div class="relative bg-gradient-to-b from-blue-100 to-blue-50 shadow-lg rounded-sm overflow-hidden">
        <div v-if="authStore.isLoggedIn && authStore.userData.is_admin" :class="[
            'absolute right-0 top-0 w-6 h-6 text-white text-sm font-bold flex items-center justify-center rounded-sm',
            details.featured ? 'bg-green-800' : 'bg-red-800'
        ]" @click="toggleFeatured(details.display_id)">
        </div>

        <router-link :to="'/quiz/play/' + details.display_id + '/' + createSlug(details.title)">
            <div class="p-4">
                <h2 :class="['text-xl font-bold', userAttempts ? 'text-blue-700' : '']">
                    {{ details.title }}
                </h2>
                <div class="flex gap-3 mt-2">
                    <p :class="['text-sm font-semibold', userAttempts ? 'text-blue-700' : '']">
                        {{ details.category.title.toUpperCase() }}
                    </p>
                    <p class="text-sm font-semibold">|</p>
                    <p :class="['text-sm font-semibold', userAttempts ? 'text-blue-700' : '']">
                        {{ details.type.toUpperCase().replace(/_/g, ' ') }}
                    </p>
                </div>
                <div class="flex justify-between mt-2">
                    <div class="flex gap-1 items-center">
                        <div v-if="details.easy" class="bg-blue-300 p-2"></div>
                        <div v-if="details.medium" class="bg-blue-500 p-2"></div>
                        <div v-if="details.hard" class="bg-blue-700 p-2"></div>
                        <div v-if="details.expert" class="bg-blue-900 p-2"></div>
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
                            getFormattedTime(details.time) }}
                        </div>
                    </div>
                </div>
                <p :class="['mt-2', userAttempts ? 'text-blue-700' : '']">
                    {{ truncateDescription(details.description) }}
                </p>
            </div>
        </router-link>
    </div>
</template>