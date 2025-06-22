import { defineStore } from 'pinia';
import axios from 'axios';

export const useAuthStore = defineStore('auth', {
    state: () => ({
        userData: JSON.parse(localStorage.getItem('userData')) || null,
        isCheckingSession: true,
        isSessionChecked: false,
    }),
    persist: {
        enabled: true,
        strategies: [
            {
                storage: localStorage,
                paths: ['userData'],
            },
        ],
    },
    actions: {
        setUserData(data) {
            this.userData = data;
            localStorage.setItem('userData', JSON.stringify(data));
        },
        updateUserData(key, value) {
            if (this.userData) {
                this.userData[key] = value;
                localStorage.setItem('userData', JSON.stringify(this.userData));
            }
        },
        clearUserData() {
            this.userData = null;
            localStorage.removeItem('userData');
        },
        async checkSession() {
            try {
                const res = await axios.get('/check-auth');
                if (!res.data.authenticated) {
                    this.clearUserData();
                }
            } catch (error) {
                console.error('Failed to check session', error);
                this.clearUserData();
            } finally {
                this.isCheckingSession = false;
                this.isSessionChecked = true;
            }
        },
    },
    getters: {
        isLoggedIn: (state) => !!state.userData,
    },
});
