<script setup>
const props = defineProps({
    data: Object
});
</script>

<template>
    <div class="w-full overflow-x-auto">
        <table class="min-w-full text-left text-md border border-black table-auto">
            <thead class="text-gray-700 bg-gray-200">
                <tr>
                    <th class="p-3">Question</th>
                    <th class="p-3">Percentage</th>
                </tr>
            </thead>
            <tbody>
                <tr v-if="!Object.keys(data).length">
                    <td class="p-3 text-center" colspan="2">
                        You haven't created any questions or answers for this quiz
                    </td>
                </tr>
                <tr v-else v-for="(quizData, key) in data" :key="key" class="odd:bg-white even:bg-gray-100">
                    <td v-html="quizData.title" class="p-3 whitespace-pre-wrap break-all max-w-full sm:max-w-[500px]">
                    </td>
                    <td class="p-3">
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