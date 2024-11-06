<script setup>
const props = defineProps({
    details: Object,
});

const getFormattedTime = (seconds) => {
    const minutes = Math.floor(seconds / 60);
    seconds = seconds % 60;
    return `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
}

const truncateDescription = (description) => {
    return description.length > 50
        ? description.substring(0, 50) + '...'
        : description;
}

const createSlug = (text) => {
    return text.toString().toLowerCase().trim().replace(/[^a-z0-9\s-]/g, '').replace(/\s+/g, '-').replace(/-+/g, '-')
}
</script>
<template>
    <div class="bg-gradient-to-b from-blue-100 to-blue-50 shadow-lg rounded-sm overflow-hidden">
        <router-link :to="'/quiz/play/' + details.id + '/' + createSlug(details.title)">
            <div class="p-4">
                <h2 :class="['text-xl font-bold', details.answer_count ? 'text-blue-700' : '']">{{ details.title }}</h2>
                <div class="flex gap-3 mt-2">
                    <p :class="['text-sm font-semibold', details.answer_count ? 'text-blue-700' : '']">
                        {{ details.category.title.toUpperCase() }}
                    </p>
                    <p class="text-sm font-semibold">|</p>
                    <p :class="['text-sm font-semibold', details.answer_count ? 'text-blue-700' : '']">
                        {{ details.type.toUpperCase().replace(/_/g, ' ') }}
                    </p>
                </div>
                <div class="flex justify-between mt-2">
                    <div class="flex gap-1 items-center">
                        <div v-if="details.easy" class="bg-blue-300 p-2"></div>
                        <div v-if="details.medium" class="bg-blue-500 p-2"></div>
                        <div v-if="details.hard" class="bg-blue-700 p-2"></div>
                        <div v-if="details.expert" class="bg-blue-900 p-2"></div>
                    </div>
                    <div class="flex gap-1 items-center">
                        <svg v-if="details.shuffle_question" width="18" height="18" class="text-blue-900"
                            viewBox="0 0 25 25" fill="white">
                            <path
                                d="M18 15L21 18M21 18L18 21M21 18H18.5689C17.6297 18 17.1601 18 16.7338 17.8705C16.3564 17.7559 16.0054 17.5681 15.7007 17.3176C15.3565 17.0348 15.096 16.644 14.575 15.8626L14.3333 15.5M18 3L21 6M21 6L18 9M21 6H18.5689C17.6297 6 17.1601 6 16.7338 6.12945C16.3564 6.24406 16.0054 6.43194 15.7007 6.68236C15.3565 6.96523 15.096 7.35597 14.575 8.13744L9.42496 15.8626C8.90398 16.644 8.64349 17.0348 8.29933 17.3176C7.99464 17.5681 7.64357 17.7559 7.2662 17.8705C6.83994 18 6.37033 18 5.43112 18H3M3 6H5.43112C6.37033 6 6.83994 6 7.2662 6.12945C7.64357 6.24406 7.99464 6.43194 8.29933 6.68236C8.64349 6.96523 8.90398 7.35597 9.42496 8.13744L9.66667 8.5"
                                stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
                        </svg>
                        <svg v-if="details.points_eligibility && (
                            !details.answer_count ||
                            (100 !== details.points_drop_percentage && (
                                [75, 50].includes(details.points_drop_percentage) && details.answer_count < 2 ||
                                (details.points_drop_percentage === 25 && details.answer_count < 3)
                            ))
                        )" class="w-5 cursor-pointer text-blue-900" fill="currentColor" viewBox="0 0 25 25"
                            stroke="none">
                            <path
                                d="M12 2l3.09 6.26L22 9.27l-5 4.87L18.18 21 12 17.27 5.82 21 7 14.14 2 9.27l6.91-1.01L12 2z" />
                        </svg>

                        <svg v-else class="w-5 cursor-pointer text-gray-300" fill="currentColor" viewBox="0 0 25 25"
                            stroke="none">
                            <path
                                d="M12 2l3.09 6.26L22 9.27l-5 4.87L18.18 21 12 17.27 5.82 21 7 14.14 2 9.27l6.91-1.01L12 2z" />
                        </svg>
                        <div class="text-sm font-bold bg-blue-900 text-white px-2 py-1 tracking-wider">{{
                            getFormattedTime(details.time) }}
                        </div>
                    </div>
                </div>
                <p :class="['mt-2', details.answer_count ? 'text-blue-700' : '']">{{
                    truncateDescription(details.description) }}</p>
            </div>
        </router-link>
    </div>
</template>