<script setup>
const props = defineProps({
    label: String,
    name: String,
    id: String,
    inputClass: String,
    divClass: {
        type: String,
        default: 'mb-3'
    },
    options: Object,
    errors: {
        type: Array,
        default: []
    }
});
const model = defineModel()
</script>

<template>
    <div :class="divClass">
        <label class="mb-2 font-semibold text-sm text-slate-700">{{ label }}</label>
        <select :class="['rounded-md border border-solid border-gray-500 p-2 w-full cursor-pointer', inputClass]"
            :name="name" v-model="model" :id="id">
            <option value="">Select</option>
            <option v-for="(option, id) in options" :key="id" :value="id">{{ option }}</option>
        </select>
        <p v-for="(error, errorId) in errors" :key="errorId" class="text-red-500 font-bold text-sm">
            {{ error }}
        </p>
    </div>
</template>