<script setup>
import { ref } from 'vue';

import Eye from './icons/Eye.vue';
import EyeSlash from './icons/EyeSlash.vue';

const props = defineProps({
    label: String,
    type: {
        type: String,
        default: 'text',
    },
    placeholder: String,
    inputClass: String,
    divClass: {
        type: String
    },
    inline: {
        type: Boolean,
        default: false
    },
    errors: {
        type: Array,
        default: []
    }
});

const inputRef = ref(null);

defineExpose({
    focus: () => inputRef.value?.focus()
});

const emit = defineEmits(['enter', 'update:modelValue']);

const isPasswordVisible = ref(false);
const model = defineModel();
</script>

<template>
    <div :class="!inline ? 'mb-3' : ''">
        <label class="mb-2 font-semibold text-sm text-slate-700">{{ label }}</label>
        <div :class="['relative', divClass]">
            <input :type="isPasswordVisible ? 'text' : type" v-model="model" ref="inputRef"
                :class="['text-sm w-full rounded-md border border-solid border-gray-500 px-3 py-2.5 h-10 font-semibold text-gray-700 focus:border-blue-600 focus:outline-none pr-10', inputClass]"
                :placeholder="placeholder" @keydown.enter="$emit('enter')" />
            <button v-if="type === 'password'" type="button" @click="isPasswordVisible = !isPasswordVisible"
                class="absolute inset-y-0 right-3 flex items-center text-gray-500 hover:text-gray-700">
                <EyeSlash v-if="isPasswordVisible" />
                <Eye v-else />
            </button>
        </div>
        <p v-for="(error, errorId) in errors" :key="errorId" class="text-red-500 font-bold text-sm">
            {{ error }}
        </p>
    </div>
</template>