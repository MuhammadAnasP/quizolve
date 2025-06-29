<script setup>
import { onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { useAuthStore } from './store/authStore';
import { useMessageStore } from './store/messageStore';
import Loader from './components/Loader.vue';
import Layout from './layout/Layout.vue';
import axios from 'axios';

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

    if (to.meta.requiresAuth && !authStore.isLoggedIn) {
        next('/login');
    } else if (authStore.isLoggedIn && !authStore.userData?.registration_completed) {
        if (to.name !== 'user-setup') {
            messageStore.setMessage('Please complete your profile setup before accessing other pages.');
            next('/user-setup');
        } else {
            next();
        }
    } else if (authStore.isLoggedIn && (to.name === 'login' || to.name === 'register' || to.name === 'forgot-password')) {
        next('/');
    } else {
        next();
    }
});
</script>

<template>
    <Loader v-if="authStore.isCheckingSession" />
    <Layout v-else />
</template>