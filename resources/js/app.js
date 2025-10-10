import './bootstrap';

import { createApp } from 'vue';
import { createPinia } from 'pinia';

import { createSlug, formatTime, formatDate, getStatusClass, formatNumber, getDifficultyLevels } from './utils/utils';

import piniaPluginPersistedstate from 'pinia-plugin-persistedstate';
import App from './App.vue';
import router from './router';

const pinia = createPinia();
pinia.use(piniaPluginPersistedstate);

const app = createApp(App);

const globalUtils = {
    createSlug,
    formatTime,
    formatDate,
    getStatusClass,
    formatNumber,
    getDifficultyLevels
};

Object.entries(globalUtils).forEach(([key, fn]) => {
    app.config.globalProperties[`$${key}`] = fn;
});

app.use(router).use(pinia).mount('#app');