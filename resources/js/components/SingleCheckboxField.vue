<script setup>
const props = defineProps({
    label: String,
    extraLabel: String
});
const model = defineModel();
</script>

<template>
    <div class="mb-3">
        <div class="flex items-center text-slate-700 font-semibold text-sm space-x-2">
            <label class="flex items-center cursor-pointer space-x-2">
                <input type="checkbox" v-model="model" class="form-checkbox" />
                <span>{{ label }}</span>
            </label>
        </div>

        <p v-if="extraLabel" class="font-semibold text-sm text-slate-400">
            {{ extraLabel }}
        </p>
    </div>
</template>
