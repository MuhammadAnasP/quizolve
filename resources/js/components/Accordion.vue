<script setup>
import { ref } from 'vue';

const props = defineProps({
    title: String,
    isOpen: {
        type: Boolean,
        default: false
    },
    deleteOption: {
        type: Boolean,
        default: true
    }
});

const emits = defineEmits();

const isOpen = ref(props.isOpen);

const upArrow = '<svg class="w-6" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M14.707 12.707a1 1 0 01-1.414 0L10 9.414l-3.293 3.293a1 1 0 01-1.414-1.414l4-4a1 1 0 011.414 0l4 4a1 1 0 010 1.414z" clip-rule="evenodd"></path></svg>';
const downArrow = '<svg class="w-6" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M5.293 7.293a1 1 0 011.414 0L10 10.586l3.293-3.293a1 1 0 111.414 1.414l-4 4a1 1 0 01-1.414 0l-4-4a1 1 0 010-1.414z" clip-rule="evenodd"></path></svg>';

const toggleAccordion = () => {
    isOpen.value = !isOpen.value;
}
</script>

<template>
    <div class="accordion-item border-b border-gray-300 m-2">
        <div class="accordion-header cursor-pointer bg-white hover:bg-gray-200 flex items-center">
            <div class="accordion-controller flex-grow flex items-center justify-between p-4" @click="toggleAccordion">
                <div class="flex-1 min-w-0 overflow-x-auto">
                    <h2 class="text-xl font-semibold break-all whitespace-pre-wrap" v-html="title">
                    </h2>
                </div>
                <span class="accordion-expand-collapse-icon ml-4" v-html="isOpen ? upArrow : downArrow"></span>
            </div>
            <span v-if="deleteOption" @click="emits('delete-icon-clicked')"
                class="delete-icon cursor-pointer lg:m-4 m-2" title="Delete">
                <svg class="w-6" viewBox="0 0 20 20">
                    <path fill-rule="evenodd"
                        d="M9 2a1 1 0 00-.894.553L7.382 4H4a1 1 0 000 2v10a2 2 0 002 2h8a2 2 0 002-2V6a1 1 0 100-2h-3.382l-.724-1.447A1 1 0 0011 2H9zM7 8a1 1 0 012 0v6a1 1 0 11-2 0V8zm5-1a1 1 0 00-1 1v6a1 1 0 102 0V8a1 1 0 00-1-1z"
                        clip-rule="evenodd"></path>
                </svg>
            </span>
        </div>
        <div class="accordion-content p-4 bg-gray-200" v-show="isOpen">
            <slot></slot>
        </div>
    </div>
</template>
