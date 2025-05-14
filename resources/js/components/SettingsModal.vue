<script setup>
import { ref, watch } from 'vue';
import { getTimes } from '../utils/utils';

import SelectField from './SelectField.vue';
import ButtonSecondary from './ButtonSecondary.vue';
import Close from './icons/Close.vue';

const emit = defineEmits();

const props = defineProps({
    display: {
        type: Boolean,
        default: false
    },
    quizTime: String
});

const displayModal = ref(props.display);
const quizTime = ref(props.quizTime);

const updateQuizTime = () => {
    emit('time-updated', quizTime.value);
    closeModal();
}

const closeModal = () => {
    displayModal.value = false;
    emit('update:display', false);
}

watch(() => props.display, (newVal) => {
    displayModal.value = newVal;
});
</script>

<template>
    <div v-if="displayModal" class="fixed inset-0 bg-black bg-opacity-70 flex items-center justify-center w-full">
        <div class="bg-white p-8 rounded-md shadow-lg relative w-full sm:w-1/2 mx-4 sm:mx-0">
            <h1 class="font-bold text-xl">Change quiz time</h1>
            <div class="flex gap-5 mt-5 items-center">
                <SelectField divClass="flex-1" :options="getTimes()" v-model="quizTime" />
                <ButtonSecondary @click="updateQuizTime" class="mb-3">SUBMIT</ButtonSecondary>
            </div>
            <p class="font-semibold text-orange-600 text-sm mt-2">
                <span class="font-bold">NOTE:</span>
                Changing the time will affect the points. Points will not be awarded if you increase the time.
            </p>
            <button @click="closeModal" class="absolute top-2 right-2 text-gray-500 hover:text-gray-800 close-modal">
                <Close class="w-6 h-6" />
            </button>
        </div>
    </div>
</template>