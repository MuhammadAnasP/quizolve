<script setup>
import { useRouter } from 'vue-router'
import { useAuthStore } from './store/authStore'

import Layout from './layout/Layout.vue'

const router = useRouter()
const authStore = useAuthStore()

axios.interceptors.response.use(
    response => response,
    (error) => {
        if (error.response && error.response.status === 401) {
            authStore.clearUserData()
        }
        return Promise.reject(error)
    }
)

router.beforeEach((to, from, next) => {
    const isAuthenticated = authStore.isLoggedIn
    if (to.meta.requiresAuth && !isAuthenticated) {
        next('/login')
    } else if (isAuthenticated && (to.name === 'login' || to.name === 'register' || to.name === 'forgot-password')) {
        next('/');
    } else {
        next();
    }
});
</script>

<template>
    <Layout />
</template>