<script setup>
const props = defineProps({
    label: String,
    extraLabel: String
});
const model = defineModel();
</script>

<template>
    <div class="mb-3">
        <label class="flex items-center cursor-pointer text-slate-700 font-semibold text-sm space-x-2">
            <input type="checkbox" v-model="model" class="form-checkbox" />
            <span>{{ label }}</span>
        </label>
        <p v-if="extraLabel" class="pl-6 font-semibold text-sm text-slate-400">{{ extraLabel }}</p>
    </div>
</template>
