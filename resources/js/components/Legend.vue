<script setup>
import { ref } from 'vue'
import { useAuthStore } from '../store/authStore';

import GuessAndType from './icons/GuessAndType.vue';
import MultipleChoice from './icons/MultipleChoice.vue';
import Shuffle from './icons/Shuffle.vue';
import Star from './icons/Star.vue';

const authStore = useAuthStore();

const showLegend = ref(false)
</script>

<template>
    <hr class="my-5 border-t-4 border-blue-800" />

    <div class="lg:hidden">
        <button @click="showLegend = !showLegend" class="flex items-center gap-2 text-blue-800 font-semibold">
            Legend
            <svg :class="{ 'rotate-180': showLegend }" class="w-4 h-4 transition-transform" fill="none"
                stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                <path d="M19 9l-7 7-7-7" />
            </svg>
        </button>

        <div v-show="showLegend" class="mt-4 space-y-2">
            <div class="flex gap-1 items-center">
                <div class="bg-blue-300 p-2 rounded-md"></div>
                <p>Level 1</p>
            </div>
            <div class="flex gap-1 items-center">
                <div class="bg-blue-500 p-2 rounded-md"></div>
                <p>Level 2</p>
            </div>
            <div class="flex gap-1 items-center">
                <div class="bg-blue-700 p-2 rounded-md"></div>
                <p>Level 3</p>
            </div>
            <div class="flex gap-1 items-center">
                <div class="bg-blue-900 p-2 rounded-md"></div>
                <p>Level 4</p>
            </div>
            <div class="flex gap-1 items-center">
                <Shuffle class="text-blue-900" />
                <p>Shuffled questions</p>
            </div>
            <div class="flex gap-1 items-center">
                <Star class="w-5 h-5 text-blue-900" />
                <p>Points available</p>
            </div>
            <div class="flex gap-1 items-center">
                <Star class="w-5 h-5 text-gray-300" />
                <p v-if="authStore.isLoggedIn">Points already earned/lost</p>
                <p v-else>No points available</p>
            </div>
            <div class="flex gap-1 items-center">
                <GuessAndType class="w-5 h-5 mr-1" />
                <p>Guess and type</p>
            </div>
            <div class="flex gap-1 items-center">
                <MultipleChoice class="w-5 h-5 mr-1" />
                <p>Multiple choice</p>
            </div>
        </div>
    </div>

    <div class="legend lg:flex lg:justify-between gap-5 hidden lg:flex">
        <div class="flex gap-5 flex-wrap">
            <div class="flex gap-1 items-center">
                <div class="bg-blue-300 p-2 rounded-md"></div>
                <p>Level 1</p>
            </div>
            <div class="flex gap-1 items-center">
                <div class="bg-blue-500 p-2 rounded-md"></div>
                <p>Level 2</p>
            </div>
            <div class="flex gap-1 items-center">
                <div class="bg-blue-700 p-2 rounded-md"></div>
                <p>Level 3</p>
            </div>
            <div class="flex gap-1 items-center">
                <div class="bg-blue-900 p-2 rounded-md"></div>
                <p>Level 4</p>
            </div>
        </div>

        <div class="flex gap-5 flex-wrap justify-end">
            <div class="flex gap-1 items-center">
                <Shuffle class="text-blue-900" />
                <p>Shuffled questions</p>
            </div>
            <div class="flex items-center">
                <Star class="w-5 h-5 text-blue-900" />
                <p>Points available</p>
            </div>
            <div class="flex items-center">
                <Star class="w-5 h-5 text-gray-300" />
                <p v-if="authStore.isLoggedIn">Points already earned/lost</p>
                <p v-else>No points available</p>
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
    </div>
</template>
