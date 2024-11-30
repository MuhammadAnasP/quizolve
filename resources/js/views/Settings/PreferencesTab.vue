<script setup>
const props = defineProps({
    userDetails: Object,
    preferences: Object,
    categories: Object
});
</script>

<template>
    <pre>
        {{ props.preferences }}
    </pre>
</template>