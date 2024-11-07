<script setup>
import ButtonSecondary from './ButtonSecondary.vue'

const props = defineProps({
    currentPage: {
        type: Number,
        required: true
    },
    lastPage: {
        type: Number,
        required: true
    }
});

const emit = defineEmits(['page-change']);

const changePage = (page) => {
    if (page >= 1 && page <= props.lastPage) {
        emit('page-change', page);
    }
};
</script>

<template>
    <div v-if="props.lastPage > 1" class="flex gap-3 items-center justify-between mt-6">
        <ButtonSecondary custom_class="bg-blue-100 disabled:bg-gray-200 disabled:text-gray-500 disabled:cursor-not-allowed"
            :disabled="props.currentPage === 1" @click="changePage(props.currentPage - 1)">
            Previous
        </ButtonSecondary>
        <span>Page {{ props.currentPage }} of {{ props.lastPage }}</span>
        <ButtonSecondary custom_class="bg-blue-100 disabled:bg-gray-200 disabled:text-gray-500 disabled:cursor-not-allowed"
            :disabled="props.currentPage === props.lastPage" @click="changePage(props.currentPage + 1)">
            Previous
        </ButtonSecondary>
    </div>
</template>
