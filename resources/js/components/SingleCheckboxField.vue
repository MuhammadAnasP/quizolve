<script setup>
const props = defineProps({
    label: String,
    extraLabel: String,
    name: String,
    id: String,
    divClass: {
        type: String,
        default: 'mb-3'
    },
    errors: {
        type: Array,
        default: []
    }
});
const model = defineModel()
</script>

<template>
    <div :class="divClass">
        <label class="cursor-pointer">
            <input type="checkbox" :name="name" v-model="model">
            {{ label }}
        </label>&nbsp;
        <p v-if="extraLabel" class="pl-5 font-semibold text-sm text-slate-700">{{ extraLabel }}</p>
    </div>
</template>