<script setup>
const props = defineProps({
    size: {
        type: Number,
        default: 12
    }
})
</script>

<template>
    <div class="flex flex-col justify-center items-center h-[25vh] bg-white">
        <div :class="`rounded-md h-${props.size} w-${props.size} border-4 border-t-4 border-blue-700 animate-spin mb-2`">
        </div>
        <!-- <span class="text-lg font-semibold">Loading...</span> -->
    </div>
</template>