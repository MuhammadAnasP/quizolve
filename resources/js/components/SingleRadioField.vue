<script setup>
import { defineProps, defineEmits } from 'vue';

const props = defineProps({
    label: String,
    extraLabel: String,
    name: String,
    value: Boolean,
});

const emit = defineEmits(['update:is_correct']);

const model = defineModel();

const onChange = () => {
    emit('update:is_correct', model);
}
</script>

<template>
    <div class="mb-3">
        <label class="cursor-pointer">
            <input type="radio" v-model="model" :name="name" :value="value" @change="onChange" />&nbsp;
            <span v-html="label"></span>
        </label>
        <p v-if="extraLabel" class="pl-5 font-semibold text-sm text-slate-700">{{ extraLabel }}</p>
    </div>
</template>