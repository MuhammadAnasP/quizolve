<script setup>
import { ref, watch } from 'vue';

import Close from '../components/icons/Close.vue';

const emit = defineEmits();

const props = defineProps({
    display: {
        type: Boolean,
        default: false
    },
    submissionType: String,
    hideResults: Boolean,
    levelUpInfo: Object,
    quizType: String
});

const displayModal = ref(props.display);

const closeModal = () => {
    displayModal.value = false;
    emit('update:display', false);
}

watch(() => props.display, (newVal) => {
    displayModal.value = newVal;
});
</script>

<template>
    <div v-if="displayModal" class="fixed inset-0 z-50 bg-black bg-opacity-70 flex items-center justify-center w-full">
        <div class="bg-white p-8 rounded-md shadow-lg relative w-full sm:w-1/2 mx-4 sm:mx-0">
            <p class="text-2xl font-bold mb-2">Quiz Submitted!</p>

            <p class="font-semibold">
                {{
                    {
                        completed_all: '✅ You have completed all questions. Well done!',
                        give_up: '⚠️ You chose to end the quiz early by clicking "Give Up."',
                        timeout: '⏰ Time is up! Your quiz was submitted automatically.',
                        wrong_answer: '❌ A wrong answer was ' + (quizType === 'guess_and_type' ? 'entered' : 'selected') +
                            ', ending the quiz as per difficulty level.'
                    }[submissionType]
                }}
            </p>

            <p v-if="!hideResults" class="font-semibold text-slate-500 mt-2">
                You can check the results and stats<span v-if="quizType !== 'guess_and_type'"> using the provided
                    options</span>.
            </p>

            <div v-if="levelUpInfo.level_up" class="mt-4 p-4 bg-green-100 border border-green-300 rounded">
                <p class="text-green-700 font-semibold">
                    🎉 Congratulations! You have reached Level {{ levelUpInfo.level }}!</p>
            </div>

            <button @click="closeModal" class="absolute top-2 right-2 text-gray-500 hover:text-gray-800">
                <Close class="w-6 h-6" />
            </button>
        </div>
    </div>
</template>
