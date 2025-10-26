<script setup>
import { ref, watch } from 'vue';

import ButtonPrimary from '../components/ButtonPrimary.vue';
import ButtonSecondary from './ButtonSecondary.vue';
import Close from '../components/icons/Close.vue';

const emit = defineEmits();

const props = defineProps({
    display: {
        type: Boolean,
        default: false
    }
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
            <div class="py-2">
                <h1 class="font-bold text-xl">Give up quiz</h1>
                <p>Are you sure you want to give up this quiz?</p>
                <p>Your current progress will be submitted automatically.</p>
            </div>
            <div class="flex gap-3 justify-end">
                <ButtonSecondary customClass="mt-3" @click="closeModal">CANCEL</ButtonSecondary>
                <ButtonPrimary customClass="mt-3 w-1/2" @click="emit('give-up')">
                    GIVE UP
                </ButtonPrimary>
            </div>
            <button @click="closeModal" class="absolute top-2 right-2 text-gray-500 hover:text-gray-800">
                <Close class="w-6 h-6" />
            </button>
        </div>
    </div>
</template>