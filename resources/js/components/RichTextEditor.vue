<script setup>
import { ref, onBeforeUnmount, watch } from 'vue';
import { Editor, EditorContent } from '@tiptap/vue-3';
import StarterKit from '@tiptap/starter-kit';
import TextStyle from '@tiptap/extension-text-style';
import Color from '@tiptap/extension-color';
import Underline from '@tiptap/extension-underline';

const props = defineProps({
    modelValue: String,
    label: String,
    errors: Array,
});

const emit = defineEmits(['update:modelValue']);

const editor = ref(
    new Editor({
        content: props.modelValue || '',
        extensions: [
            StarterKit.configure({
                bulletList: false,
                orderedList: false,
            }),
            TextStyle,
            Color,
            Underline,
        ],
        onUpdate: ({ editor }) => {
            emit('update:modelValue', editor.getHTML());
        },
    })
)

watch(
    () => props.modelValue,
    (newValue) => {
        if (editor.value && editor.value.getHTML() !== newValue) {
            editor.value.commands.setContent(newValue || '');
        }
    }
)

onBeforeUnmount(() => {
    editor.value.destroy();
});


function rgbToHex(rgb) {
    const result = rgb.match(/\d+/g);
    if (!result) return '#000000';
    const r = parseInt(result[0]).toString(16).padStart(2, '0');
    const g = parseInt(result[1]).toString(16).padStart(2, '0');
    const b = parseInt(result[2]).toString(16).padStart(2, '0');
    return `#${r}${g}${b}`;
}

function setColor(color) {
    editor.value.chain().focus().setColor(color).run();
}

function getColor() {
    const color = editor.value.getAttributes('textStyle').color || '#000000';
    if (color.startsWith('rgb')) {
        return rgbToHex(color);
    }
    return color;
}
</script>

<template>
    <div class="mb-2">
        <label class="block text-sm font-medium mb-1">{{ label }}</label>

        <div class="border border-gray-300 p-2 mb-2">
            <div class="flex flex-wrap gap-2 mb-2 items-center">

                <button type="button" :class="[
                    'px-2 py-1 border rounded text-sm transition',
                    editor.isActive('bold')
                        ? 'bg-blue-500 text-white border-blue-500'
                        : 'bg-white text-black border-gray-300 hover:bg-gray-100',
                ]" @click="editor.chain().focus().toggleBold().run()" title="Bold">
                    <b>B</b>
                </button>

                <button type="button" :class="[
                    'px-2 py-1 border rounded text-sm transition',
                    editor.isActive('italic')
                        ? 'bg-blue-500 text-white border-blue-500'
                        : 'bg-white text-black border-gray-300 hover:bg-gray-100',
                ]" @click="editor.chain().focus().toggleItalic().run()" title="Italic">
                    <i>I</i>
                </button>

                <button type="button" :class="[
                    'px-2 py-1 border rounded text-sm transition',
                    editor.isActive('underline')
                        ? 'bg-blue-500 text-white border-blue-500'
                        : 'bg-white text-black border-gray-300 hover:bg-gray-100',
                ]" @click="editor.chain().focus().toggleUnderline().run()" title="Underline">
                    <u>U</u>
                </button>

                <button type="button" :class="[
                    'px-2 py-1 border rounded text-sm transition',
                    editor.isActive('code')
                        ? 'bg-blue-500 text-white border-blue-500'
                        : 'bg-white text-black border-gray-300 hover:bg-gray-100',
                ]" @click="editor.chain().focus().toggleCode().run()" title="Code">
                    &lt;/&gt;
                </button>

                <button type="button"
                    class="px-2 py-1 border rounded text-sm bg-white text-black border-gray-300 hover:bg-gray-100 transition"
                    @click="editor.chain().focus().undo().run()" title="Undo">
                    ⎌
                </button>

                <button type="button"
                    class="px-2 py-1 border rounded text-sm bg-white text-black border-gray-300 hover:bg-gray-100 transition"
                    @click="editor.chain().focus().redo().run()" title="Redo">
                    ↻
                </button>

                <label title="Text Color" class="flex items-center gap-1 ml-2">
                    <input type="color" @input="setColor($event.target.value)" :value="getColor()"
                        class="w-6 h-6 p-0 border border-gray-300 rounded cursor-pointer" />
                    <span class="text-xs select-none">Text</span>
                </label>
            </div>

            <EditorContent :editor="editor" class="w-full min-h-[120px] border border-gray-300 rounded p-4 overflow-x-auto cursor-text
         [&_.ProseMirror]:min-h-[inherit]
         [&_.ProseMirror]:h-full
         [&_.ProseMirror]:outline-none
         [&_.ProseMirror]:focus:outline-none
         [&_.ProseMirror]:focus:ring-0
         [&_.ProseMirror]:focus:border-transparent" />
        </div>

        <p v-for="(error, errorId) in errors" :key="errorId" class="text-red-500 font-bold text-sm -mt-1.5">
            {{ error }}
        </p>
    </div>
</template>
