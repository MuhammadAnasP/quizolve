<script setup>
const props = defineProps({
    class: String
});
</script>

<template>
    <svg :class="class" fill="currentColor" viewBox="0 0 25 25" stroke="none">
        <path d="M12 2l3.09 6.26L22 9.27l-5 4.87L18.18 21 12 17.27 5.82 21 7 14.14 2 9.27l6.91-1.01L12 2z" />
    </svg>
</template>