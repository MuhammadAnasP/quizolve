<script setup>
const props = defineProps({
    label: String,
    extraLabel: String
});
const model = defineModel();
</script>

<template>
    <div class="mb-3">
        <label class="cursor-pointer">
            <input type="checkbox" v-model="model">
            {{ label }}
        </label>&nbsp;
        <p v-if="extraLabel" class="pl-5 font-semibold text-sm text-slate-700">{{ extraLabel }}</p>
    </div>
</template>