<script setup>
const props = defineProps({
    label: String,
    name: String,
    id: String,
    inputClass: String,
    errors: {
        type: Array,
        default: []
    }
});
const model = defineModel()
</script>
<template>
    <div>
        <label class="mb-2 font-semibold text-sm text-slate-700">{{ label }}</label>
        <div class="mb-3">
            <textarea
                :class="['text-sm font-semibold w-full px-3 py-2 rounded-md border border-solid border-gray-500 focus:border-blue-600 focus:outline-none', inputClass]"
                :name="name" :id="id" v-model="model" rows="3">
            </textarea>
            <p v-for="(error, errorId) in errors" :key="errorId" class="text-red-500 font-bold text-sm -mt-1.5">
                {{ error }}
            </p>
        </div>
    </div>
</template>