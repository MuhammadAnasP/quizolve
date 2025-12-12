<script setup>
import { ref, onMounted } from 'vue';

const consentGiven = ref(false);

const acceptCookies = () => {
    localStorage.setItem('cookie_consent', 'true');
    consentGiven.value = true;
    enableAnalytics(); // optional: enable GA now
};

const enableAnalytics = () => {
    if (window.ga_optout) return; // example for GA4
    // Add GA init code here if you want to load analytics after consent
    // e.g., dynamically insert GA script
};

onMounted(() => {
    consentGiven.value = localStorage.getItem('cookie_consent') === 'true';
});
</script>

<template>
    <div v-if="!consentGiven"
        class="fixed bottom-0 left-0 right-0 bg-gray-900 text-white p-4 flex flex-col sm:flex-row items-center justify-between z-50">
        <p class="text-sm sm:text-base mb-2 sm:mb-0">
            This website uses cookies to improve your experience. By continuing, you consent to our use of cookies.
        </p>
        <button @click="acceptCookies" class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded">
            Accept
        </button>
    </div>
</template>

<style scoped>
/* Optional small shadow for banner */
div {
    box-shadow: 0 -2px 6px rgba(0, 0, 0, 0.3);
}
</style>
