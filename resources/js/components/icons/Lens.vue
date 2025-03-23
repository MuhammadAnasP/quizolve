<script setup>
const props = defineProps({
    class: String
});
</script>

<template>
    <svg :class="class" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
            d="M21 21l-4.35-4.35M17 10a7 7 0 11-14 0 7 7 0 0114 0z">
        </path>
    </svg>
</template>