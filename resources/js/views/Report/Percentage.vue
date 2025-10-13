<script setup>
const props = defineProps({
    header: Object,
    data: Object
});
</script>

<template>
    <div class="w-full overflow-x-auto">
        <table class="min-w-full table-fixed text-left text-md border border-black">
            <thead class="text-gray-700 bg-gray-200">
                <tr>
                    <th v-if="header.hint" class="p-3">{{ header.hint }}</th>
                    <th v-if="header.title" class="p-3">{{ header.title }}</th>
                    <th v-if="header.extra_hint" class="p-3">{{ header.extra_hint }}</th>
                    <th class="p-3 w-1/2">{{ header.percentage }}</th>
                </tr>
            </thead>
            <tbody>
                <tr v-if="!data || !data.length">
                    <td class="p-3 text-center" colspan="4">
                        You haven't created any questions or answers for this quiz
                    </td>
                </tr>
                <tr v-else v-for="(quizData, key) in data" :key="key" class="odd:bg-white even:bg-gray-100">
                    <td v-if="quizData.hint" class="p-3">{{ quizData.hint }}</td>
                    <td v-if="quizData.title" v-html="quizData.title"
                        class="p-3 whitespace-pre-wrap break-words max-w-full sm:max-w-[500px]"></td>
                    <td v-if="quizData.extra_hint" class="p-3">{{ quizData.extra_hint }}</td>
                    <td class="p-3 w-1/2">
                        <div class="w-full bg-gray-400 rounded-md">
                            <div class="bg-gradient-to-b from-blue-900 to-black text-xs font-medium text-blue-100 text-center p-1 leading-none rounded-md"
                                :style="{ width: quizData.percentage + '%' }">
                                {{ quizData.percentage }}%
                            </div>
                        </div>
                    </td>
                </tr>
            </tbody>
        </table>
    </div>
</template>
