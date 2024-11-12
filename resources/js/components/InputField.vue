<script setup>
const props = defineProps({
    label: String,
    type: {
        type: String,
        default: 'text',
    },
    name: String,
    id: String,
    placeholder: String,
    inputClass: String,
    divClass: {
        type: String,
        default:'mb-3'
    },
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
        <div :class="divClass">
            <input :type="type" :name="name" v-model="model"
                :class="['text-sm w-full rounded-md border border-solid border-gray-500 bg-white px-3 py-2.5 font-semibold text-gray-700 focus:border-blue-600 focus:outline-none', inputClass]"
                :placeholder="placeholder" />
            <p v-for="(error, errorId) in errors" :key="errorId" class="text-red-500 font-bold text-sm">
                {{ error }}
            </p>
        </div>
    </div>
</template>