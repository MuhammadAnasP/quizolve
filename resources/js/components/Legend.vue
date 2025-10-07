<script setup>
import { useAuthStore } from '../store/authStore';
import GuessAndType from './icons/GuessAndType.vue';
import MultipleChoice from './icons/MultipleChoice.vue';

import Shuffle from './icons/Shuffle.vue';
import Star from './icons/Star.vue';

const authStore = useAuthStore();
</script>

<template>
    <hr class="my-5 border-t-4 border-blue-800">
    <div class="legend lg:flex gap-5 justify-end">
        <div class="flex gap-1 items-center">
            <div class="bg-blue-300 p-2"></div>
            <p>Easy</p>
        </div>
        <div class="flex gap-1 items-center">
            <div class="bg-blue-500 p-2"></div>
            <p>Medium</p>
        </div>
        <div class="flex gap-1 items-center">
            <div class="bg-blue-700 p-2"></div>
            <p>Hard</p>
        </div>
        <div class="flex gap-1 items-center">
            <div class="bg-blue-900 p-2"></div>
            <p>Expert</p>
        </div>
        <div class="flex gap-1 items-center">
            <Shuffle class="text-blue-900" />
            <p>Shuffled questions</p>
        </div>
        <div class="flex items-center">
            <Star class="w-5 h-5 text-blue-900" />
            <p>Points available</p>
        </div>
        <div v-if="authStore.isLoggedIn" class="flex items-center">
            <Star class="w-5 h-5 text-gray-300" />
            <p>Points already earned/lost</p>
        </div>
        <div class="flex items-center">
            <GuessAndType class="w-5 h-5 mr-1" />
            <p>Guess and type</p>
        </div>
        <div class="flex items-center">
            <MultipleChoice class="w-5 h-5 mr-1" />
            <p>Multiple choice</p>
        </div>
    </div>
</template>