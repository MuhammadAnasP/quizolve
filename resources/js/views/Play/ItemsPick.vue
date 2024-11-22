<script setup>
import { ref, reactive, computed, onBeforeUnmount, onMounted } from 'vue';
import { useAuthStore } from '../../store/authStore';

import InputField from '../../components/InputField.vue';
import ButtonSecondary from '../../components/ButtonSecondary.vue';

const authStore = useAuthStore();

const props = defineProps({
    quizDetails: Object,
    userPreferences: String,
    maxAttempted: Boolean
})
</script>

<template>
    Items pick
</template>