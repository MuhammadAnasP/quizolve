<script setup>
import { ref, onMounted } from 'vue';
import { getTopics, getInformativeTexts } from '../utils/utils';

const props = defineProps({
    mode: {
        type: String,
        default: 'topics',
    },
});

const topics = getTopics();
const informativeTexts = getInformativeTexts();

const currentTopic = ref('');

function typeTopic(topic, shouldDelete = true) {
    let index = 0;
    currentTopic.value = '';

    function type() {
        if (index < topic.length) {
            currentTopic.value += topic.charAt(index);
            index++;
            setTimeout(type, 40);
        } else if (shouldDelete) {
            setTimeout(() => deleteTopic(topic), 1000);
        }
    }
    type();
}

function deleteTopic(topic) {
    let index = topic.length;

    function del() {
        if (index > 0) {
            currentTopic.value = topic.slice(0, index - 1);
            index--;
            setTimeout(del, 30);
        } else {
            const nextIndex = Math.floor(Math.random() * topics.length);
            setTimeout(() => typeTopic(topics[nextIndex]), 500);
        }
    }
    del();
}

onMounted(() => {
    if (props.mode === 'informative') {
        const randomIndex = Math.floor(Math.random() * informativeTexts.length);
        typeTopic(informativeTexts[randomIndex], false);
    } else {
        const randomIndex = Math.floor(Math.random() * topics.length);
        typeTopic(topics[randomIndex]);
    }
});
</script>

<template>
    <span :class="mode === 'informative'
        ? 'text-white text-sm lg:text-base leading-relaxed block w-full text-left font-mono'
        : 'text-blue-500 font-semibold'">
        {{ currentTopic }}
    </span>
</template>
