<script setup>
const props = defineProps({
    label: String,
    type: {
        type: String,
        default: 'text',
    },
    name: String,
    id: String,
    placeholder: String,
    inputClass: String
});
</script>
<template>
    <div>
        <label class="mb-2 font-semibold text-sm text-slate-700">{{ label }}</label>
        <div class="mb-3">
            <input :type="type" :name="name"
                :class="'text-sm w-full rounded-md border border-solid border-gray-500 bg-white px-3 py-2.5 font-semibold text-gray-700 focus:border-blue-600 focus:outline-none' + inputClass"
                :placeholder="placeholder" />
        </div>
    </div>
</template>