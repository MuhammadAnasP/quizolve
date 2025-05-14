<script setup>
const props = defineProps({
    count: {
        type: Number,
        default: 6
    }
});
</script>

<template>
    <div v-for="index in props.count" :key="index"
        class="bg-gradient-to-b from-blue-100 to-blue-50 shadow-lg rounded-sm overflow-hidden animate-pulse">
        <div class="p-4">
            <div class="h-6 bg-gray-300 w-3/4 mb-4"></div>
            <div class="flex gap-3 mt-2">
                <div class="h-4 bg-gray-300 w-1/4"></div>
                <div class="h-4 bg-gray-300 w-1"></div>
                <div class="h-4 bg-gray-300 w-1/4"></div>
            </div>
            <div class="flex justify-between mt-2">
                <div class="flex gap-1 items-center">
                    <div class="bg-gray-300 p-2 w-4 h-4"></div>
                    <div class="bg-gray-500 p-2 w-4 h-4"></div>
                    <div class="bg-gray-700 p-2 w-4 h-4"></div>
                    <div class="bg-gray-900 p-2 w-4 h-4"></div>
                </div>
                <div class="flex gap-1 items-center">
                    <div class="bg-gray-300 w-4 h-4"></div>
                    <div class="bg-gray-300 w-4 h-4"></div>
                    <div class="bg-gray-300 w-4 h-4 h-6 px-7"></div>
                </div>
            </div>
            <div class="h-4 bg-gray-300 mt-2 w-full"></div>
        </div>
    </div>
</template>