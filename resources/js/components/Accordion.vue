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
    },
    dragOption: {
        type: Boolean,
        default: true
    }
});

const emits = defineEmits(['delete-icon-clicked', 'drag-start', 'drag-over', 'drag-end', 'drop']);

const isOpen = ref(props.isOpen);
const isDragging = ref(false);
const isDragOver = ref(false);

const upArrow = '<svg class="w-6" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M14.707 12.707a1 1 0 01-1.414 0L10 9.414l-3.293 3.293a1 1 0 01-1.414-1.414l4-4a1 1 0 011.414 0l4 4a1 1 0 010 1.414z" clip-rule="evenodd"></path></svg>';
const downArrow = '<svg class="w-6" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M5.293 7.293a1 1 0 011.414 0L10 10.586l3.293-3.293a1 1 0 111.414 1.414l-4 4a1 1 0 01-1.414 0l-4-4a1 1 0 010-1.414z" clip-rule="evenodd"></path></svg>';

const toggleAccordion = () => {
    if (!isDragging.value) {
        isOpen.value = !isOpen.value;
    }
}

const handleDragStart = (event) => {
    isDragging.value = true;
    event.dataTransfer.setData('text/plain', 'dragging');
    event.dataTransfer.effectAllowed = 'move';
    emits('drag-start', event);
};

const handleDragOver = (event) => {
    event.preventDefault();
    event.dataTransfer.dropEffect = 'move';
    isDragOver.value = true;
    emits('drag-over', event);
};

const handleDragEnter = (event) => {
    event.preventDefault();
    isDragOver.value = true;
};

const handleDragLeave = (event) => {
    if (!event.currentTarget.contains(event.relatedTarget)) {
        isDragOver.value = false;
    }
};

const handleDragEnd = (event) => {
    isDragging.value = false;
    isDragOver.value = false;
    emits('drag-end', event);
};

const handleDrop = (event) => {
    event.preventDefault();
    isDragging.value = false;
    isDragOver.value = false;
    emits('drop', event);
};

const handleDragHandleMouseDown = (event) => {
    event.stopPropagation();
};
</script>

<template>
    <div class="accordion-item border-b border-gray-300 lg:mx-2 my-2 transition-all duration-200 ease-in-out transform" :class="{
        'opacity-60 scale-105 shadow-lg border-blue-500 bg-blue-50': isDragging,
        'border-green-400 bg-green-50 shadow-md': isDragOver && !isDragging,
        'hover:bg-gray-50': !isDragging && !isDragOver
    }">
        <div class="accordion-header cursor-pointer bg-white flex items-center relative" :class="{
            'bg-blue-50': isDragging,
            'bg-green-50': isDragOver && !isDragging
        }">
            <span v-if="dragOption"
                class="drag-handle cursor-move lg:m-2 m-1 p-1 text-gray-500 hover:text-blue-600 transition-colors duration-200"
                :class="{
                    'text-blue-600': isDragging,
                    'text-green-600': isDragOver && !isDragging
                }" title="Drag to reorder" draggable="true" @mousedown="handleDragHandleMouseDown"
                @dragstart="handleDragStart" @dragover="handleDragOver" @dragenter="handleDragEnter"
                @dragleave="handleDragLeave" @dragend="handleDragEnd" @drop="handleDrop">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 8h16M4 16h16"></path>
                </svg>
            </span>

            <div v-if="isDragOver && !isDragging" class="absolute left-0 top-0 bottom-0 w-1 bg-green-500"></div>

            <div class="accordion-controller flex-grow flex items-center justify-between p-4" @click="toggleAccordion">
                <div class="flex-1 min-w-0 overflow-x-auto">
                    <h2 class="text-xl font-semibold break-all whitespace-pre-wrap transition-colors duration-200"
                        :class="{
                            'text-blue-700': isDragging,
                            'text-green-700': isDragOver && !isDragging
                        }" v-html="title">
                    </h2>
                </div>
                <span class="accordion-expand-collapse-icon ml-4 transition-transform duration-200" :class="{
                    'text-blue-600': isDragging,
                    'text-green-600': isDragOver && !isDragging
                }" v-html="isOpen ? upArrow : downArrow">
                </span>
            </div>

            <span v-if="deleteOption" @click="emits('delete-icon-clicked')"
                class="delete-icon cursor-pointer lg:m-4 m-2 p-1 text-gray-500 hover:text-red-500 transition-colors duration-200"
                :class="{
                    'opacity-50': isDragging || isDragOver
                }" title="Delete">
                <svg class="w-5 h-5" viewBox="0 0 20 20" fill="currentColor">
                    <path fill-rule="evenodd"
                        d="M9 2a1 1 0 00-.894.553L7.382 4H4a1 1 0 000 2v10a2 2 0 002 2h8a2 2 0 002-2V6a1 1 0 100-2h-3.382l-.724-1.447A1 1 0 0011 2H9zM7 8a1 1 0 012 0v6a1 1 0 11-2 0V8zm5-1a1 1 0 00-1 1v6a1 1 0 102 0V8a1 1 0 00-1-1z"
                        clip-rule="evenodd"></path>
                </svg>
            </span>
        </div>
        <div class="accordion-content p-4 transition-colors duration-200" :class="{
            'bg-blue-100': isDragging,
            'bg-green-100': isDragOver && !isDragging,
            'bg-gray-200': !isDragging && !isDragOver
        }" v-show="isOpen">
            <slot></slot>
        </div>
    </div>
</template>

<style scoped>
.drag-handle:hover {
    background-color: #f3f4f6;
    border-radius: 4px;
}

.accordion-item {
    transition: all 0.2s ease;
}

.drag-handle {
    user-select: none;
    -webkit-user-drag: element;
}

.accordion-item * {
    transition: color 0.2s ease, background-color 0.2s ease, border-color 0.2s ease, opacity 0.2s ease;
}

.accordion-item.dragging {
    user-select: none;
}
</style>