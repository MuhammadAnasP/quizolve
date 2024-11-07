<script setup>
const props = defineProps({
    type: {
        type: String,
        default: 'submit',
    },
    name: String,
    id: String,
    currentCnt: Number,
    custom_class: String,
    custom_attrs: Object
});
</script>
<template>
    <button :type="type" :name="name" :id="id" value="1" :current-cnt="currentCnt"
        :class="['inline-block px-4 py-1 font-bold text-center border border-gray-600 rounded-sm cursor-pointer', custom_class]"
        v-bind="custom_attrs">
        <slot></slot>
    </button>
</template>