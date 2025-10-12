<script setup>
const props = defineProps({
    label: String,
    id: String
});
const model = defineModel();
</script>

<template>
    <div class="mb-3">
        <input type="checkbox" class="hidden peer" v-model="model" :id="id" />
        <label :for="id"
            class="font-bold inline-block w-full p-2 border-2 rounded-md bg-gray-200 cursor-pointer peer-checked:border-blue-800">
            {{ label }}
            <slot></slot>
        </label>
    </div>
</template>