<script setup>
const props = defineProps({
    currentCnt: Number,
    customClass: String,
    custom_attrs: Object
});
</script>

<template>
    <button :current-cnt="currentCnt"
        :class="['inline-block px-4 py-2 font-bold text-center bg-blue-100 border-2 border-blue-800 rounded-md cursor-pointer shadow-lg hover:bg-blue-950 hover:text-white', customClass]"
        v-bind="custom_attrs">
        <slot></slot>
    </button>
</template>