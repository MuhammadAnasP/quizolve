<script setup>
const props = defineProps({
    class: String
});
</script>

<template>
    <svg :class="class" viewBox="0 0 24 24" width="24" height="24">
        <polygon points="8,5 8,19 19,12" fill="black" />
    </svg>
</template>