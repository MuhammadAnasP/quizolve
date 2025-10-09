<script setup>
import { ref } from 'vue'

const props = defineProps({
    label: String,
    divClass: String,
    inputClass: String,
    options: Object,
    errors: {
        type: Array,
        default: []
    }
});

const selectRef = ref(null);

defineExpose({
    focus: () => selectRef.value?.focus()
});

const model = defineModel();
</script>

<template>
    <div :class="['mb-3', divClass]">
        <label class="mb-2 font-semibold text-sm text-slate-700">{{ label }}</label>
        <select :class="['rounded-md border border-solid border-gray-500 p-2 w-full cursor-pointer h-10', inputClass]"
            v-model="model" ref="selectRef">
            <option value="">Select</option>
            <option v-for="(option, id) in options" :key="id" :value="id">{{ option }}</option>
        </select>
        <p v-for="(error, errorId) in errors" :key="errorId" class="text-red-500 font-bold text-sm">
            {{ error }}
        </p>
    </div>
</template>