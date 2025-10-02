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
    },
    type: String,
    item: Object
});

const displayModal = ref(props.display);

const closeModal = () => {
    displayModal.value = false;
    emit('update:display', false);
}

const getDeleteId = (item, type) => {
    var deleteId = 0;
    switch (type) {
        case 'quiz':
        case 'blog':
        case 'user':
            deleteId = item.display_id;
            break;
        default:
            deleteId = item.id;
            break;
    }
    return deleteId;
}

watch(() => props.display, (newVal) => {
    displayModal.value = newVal;
});
</script>

<template>
    <div v-if="displayModal" class="fixed inset-0 z-50 bg-black bg-opacity-70 flex items-center justify-center w-full">
        <div class="bg-white p-8 rounded-md shadow-lg relative w-full sm:w-1/2 mx-4 sm:mx-0">
            <div class="py-2">
                <h1 class="font-bold text-xl">Delete {{ type }}</h1>
                <div v-if="item.title">
                    <p>Are you sure you want to delete the below {{ type }}?</p>
                    <p class="italic mt-3 text-red-500">"{{ item.title }}"</p>
                </div>
                <p v-else>Are you sure you want to delete the selected {{ type }}?</p>
            </div>
            <div class="flex gap-3 justify-end">
                <ButtonSecondary customClass="mt-3" @click="closeModal">CANCEL</ButtonSecondary>
                <ButtonPrimary customClass="mt-3 w-1/2" @click="emit('delete-item', getDeleteId(item, type), type)">
                    DELETE
                </ButtonPrimary>
            </div>
            <button @click="closeModal" class="absolute top-2 right-2 text-gray-500 hover:text-gray-800">
                <Close class="w-6 h-6" />
            </button>
        </div>
    </div>
</template>