<script setup>
import { computed } from 'vue';
const props = defineProps({
    type: String,
    content: String
});

const divClass = computed(() => {
    switch (props.type) {
        case 'success':
            return 'bg-green-100 border-green-700';
        case 'warning':
            return 'bg-orange-100 border-orange-700';
        case 'error':
            return 'bg-red-100 border-red-700';
        default:
            return '';
    }
})

const textClass = computed(() => {
    switch (props.type) {
        case 'success':
            return 'text-green-700';
        case 'warning':
            return 'text-orange-700';
        case 'error':
            return 'text-red-700';
        default:
            return '';
    }
})
</script>

<template>
    <div :class="['p-4 rounded-md mb-5 border', divClass]">
        <p :class="['font-semibold', textClass]">{{ props.content }}</p>
    </div>
</template>