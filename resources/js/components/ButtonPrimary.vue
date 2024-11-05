<script setup>
const props = defineProps({
    type: {
        type: String,
        default: 'submit',
    },
    name: String,
    custom_class: String,
    content: String
});
</script>
<template>
    <button :type="type" :name="name" value="1"
        :class="['inline-block w-full px-6 py-3 font-bold text-center text-white align-middle border-0 rounded-lg bg-gradient-to-b from-blue-900 to-black', custom_class]">
        <slot></slot>
    </button>
</template>