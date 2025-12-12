<script setup>
import { onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { useAuthStore } from './store/authStore';
import { useMessageStore } from './store/messageStore';
import Loader from './components/Loader.vue';
import Layout from './layout/Layout.vue';
import axios from 'axios';
import CookieBanner from './components/CookieBanner.vue';

const router = useRouter();
const authStore = useAuthStore();
const messageStore = useMessageStore();

axios.interceptors.response.use(
    response => response,
    error => {
        if (error.response && error.response.status === 401) {
            authStore.clearUserData();
        }
        return Promise.reject(error);
    }
);

onMounted(async () => {
    await authStore.checkSession();
});

router.beforeEach(async (to, from, next) => {
    if (authStore.isCheckingSession) {
        await authStore.checkSession();
    }

    const isLoggedIn = authStore.isLoggedIn;
    const isRegistered = authStore.userData?.registration_completed;

    if (to.meta.requiresAuth && !isLoggedIn) {
        return next('/login');
    }

    if (isLoggedIn && !isRegistered) {
        if (to.name !== 'user-setup') {
            messageStore.setMessage('Please complete your profile setup before accessing other pages.');
            messageStore.setType('warning');
            return next('/user-setup');
        }
        return next();
    }

    if (isLoggedIn && isRegistered) {
        if (['login', 'register', 'forgot-password'].includes(to.name)) {
            return next('/');
        }

        if (to.name === 'user-setup') {
            messageStore.setMessage('You have already completed your profile setup.');
            messageStore.setType('warning');
            return next('/');
        }
    }

    next();
});
</script>

<template>
    <Loader v-if="authStore.isCheckingSession" />
    <Layout v-else />
    <CookieBanner />
</template>
