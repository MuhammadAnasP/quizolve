<script setup>
const props = defineProps({
    label: String,
    value: [String, Number]
});
</script>

<template>
    <div class="bg-gradient-to-b from-blue-100 to-blue-50 shadow-md rounded-md overflow-hidden border-2 border-blue-800">
        <div class="p-4">
            <h2 class="text-4xl lg:text-6xl font-bold">{{ $formatNumber(value) }}</h2>
            <p class="text-gray-600 mt-2">{{ label }}</p>
        </div>
    </div>
</template>