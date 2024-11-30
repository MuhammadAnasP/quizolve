<script setup>
const props = defineProps({
    label: String,
    name: String,
    id: String,
    inputClass: String,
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
            <!-- <label v-for="(option, key) in options" :key="key" class="cursor-pointer">
                <input type="radio" name="{{ $name }}" value="{{ $option_value }}" {{ isset($value) &&
                    $option_value===$value ? 'checked' : '' }}>
                {{ $option_label }}
            </label>&nbsp; -->
    </div>
</template>