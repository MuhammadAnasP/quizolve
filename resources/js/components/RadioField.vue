<script setup>
const props = defineProps({
    label: String,
    name: String,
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
        <div>
            <label v-for="(option, key) in options" :key="key" class="cursor-pointer">
                <input type="radio" v-model="model" :name="name" :value="key">
                {{ option }}
                &nbsp;
            </label>
        </div>
        <p v-for="(error, errorId) in errors" :key="errorId" class="text-red-500 font-bold text-sm">
            {{ error }}
        </p>
    </div>
</template>