<script setup>
import { ref, onMounted } from 'vue';

const topics = [
    'Cricket',
    'Football',
    'Programming',
    'Cars',
    'Technology',
    'Countries',
    'Languages',
    'Chemistry',
    'Physics',
    'Biology',
    'History',
    'Brands',
];

const currentTopic = ref('');
let currentTopicIndex = Math.floor(Math.random() * topics.length);

function typeTopic(topic) {
    let index = 0;
    function type() {
        if (index < topic.length) {
            currentTopic.value += topic.charAt(index);
            index++;
            setTimeout(type, 100);
        } else {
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
            setTimeout(del, 50);
        } else {
            currentTopicIndex = Math.floor(Math.random() * topics.length);
            setTimeout(() => typeTopic(topics[currentTopicIndex]), 500);
        }
    }
    del();
}

onMounted(() => {
    typeTopic(topics[currentTopicIndex]);
});
</script>

<template>
    <span class="text-blue-500 font-semibold" id="typewriter">{{ currentTopic }}</span>
</template>