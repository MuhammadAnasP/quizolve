<script setup>
const props = defineProps({
    width: {
        type: [String, Number],
        default: 180
    }
});
</script>

<template>
    <svg xmlns="http://www.w3.org/2000/svg" :width="width" height="60" viewBox="0 0 180 60">
        <defs>
            <linearGradient id="bgGrad" x1="0" y1="0" x2="1" y2="1">
                <stop offset="0%" stop-color="rgba(255,255,255,0.10)" />
                <stop offset="100%" stop-color="rgba(255,255,255,0.05)" />
            </linearGradient>
        </defs>
        <rect x="5" y="5" width="170" height="50" rx="12" fill="url(#bgGrad)" stroke="rgba(255,255,255,0.25)"
            stroke-width="1" />
        <text x="90" y="30" font-family="Georgia, 'Times New Roman', serif" font-size="28" font-style="italic"
            font-weight="700" fill="white" text-anchor="middle" dominant-baseline="middle" letter-spacing="1.5">
            Quizolve
        </text>
    </svg>
</template>