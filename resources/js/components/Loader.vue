<script setup>
const props = defineProps({
    size: {
        type: Number,
        default: 12
    }
});
</script>

<template>
    <!-- <div class="flex flex-col justify-center items-center h-[25vh] bg-white">
        <div :class="`rounded-md h-12 w-12 border-4 border-t-4 border-blue-700 animate-spin mb-2`">
        </div>
        <span class="text-lg font-semibold">Loading...</span>
    </div> -->
    <div class="flex space-x-2 items-center justify-center h-[25vh]">
        <div class="h-6 w-6 bg-blue-300 animate-pulse rounded-md"></div>
        <div class="h-6 w-6 bg-blue-500 animate-pulse rounded-md"></div>
        <div class="h-6 w-6 bg-blue-700 animate-pulse rounded-md"></div>
        <div class="h-6 w-6 bg-blue-900 animate-pulse rounded-md"></div>
    </div>
</template>