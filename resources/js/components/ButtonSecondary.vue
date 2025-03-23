<script setup>
const props = defineProps({
    currentCnt: Number,
    customClass: String,
    custom_attrs: Object
});
</script>

<template>
    <button :current-cnt="currentCnt"
        :class="['inline-block px-4 py-1 font-bold text-center border border-gray-600 rounded-sm cursor-pointer shadow-lg hover:bg-gray-200', customClass]"
        v-bind="custom_attrs">
        <slot></slot>
    </button>
</template>