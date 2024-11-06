import { defineStore } from 'pinia'
import { ref, computed } from 'vue'

export const useAuthStore = defineStore('auth', () => {
    const userData = ref(JSON.parse(localStorage.getItem('userData')) || null)

    const setUserData = (data) => {
        userData.value = data
        localStorage.setItem('userData', JSON.stringify(data))
    }

    const clearUserData = () => {
        userData.value = null
        localStorage.removeItem('userData')
    }

    const isLoggedIn = computed(() => !!userData.value);

    return {
        userData,
        setUserData,
        clearUserData,
        isLoggedIn
    }
})