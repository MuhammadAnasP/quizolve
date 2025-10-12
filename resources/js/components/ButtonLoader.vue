<script setup>
const props = defineProps({
    size: {
        type: String,
        default: '6'
    },
});
</script>

<template>
    <div class="flex flex-row items-center justify-center gap-5">
        <slot></slot>
        <!-- <div class="rounded-sm h-6 w-6 border-4 border-blue-700 animate-spin">
        </div> -->
        <div class="flex space-x-2 items-center justify-center">
            <div :class="`h-${size} w-${size} bg-blue-300 animate-pulse rounded-md`"></div>
            <div :class="`h-${size} w-${size} bg-blue-500 animate-pulse rounded-md`"></div>
            <div :class="`h-${size} w-${size} bg-blue-700 animate-pulse rounded-md`"></div>
            <div :class="`h-${size} w-${size} bg-blue-900 animate-pulse rounded-md`"></div>
        </div>
    </div>
</template>