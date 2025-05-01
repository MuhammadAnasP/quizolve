<script setup>
const props = defineProps({
    customClass: String
});
</script>

<template>
    <button
        :class="['inline-block w-full px-6 py-3 font-bold text-center text-white align-middle border-0 rounded-sm bg-gradient-to-b from-blue-900 to-black', customClass]">
        <slot></slot>
    </button>
</template>