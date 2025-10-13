<script setup>
import { ref, reactive, watch } from 'vue';
import { useRouter } from 'vue-router';
import { useAuthStore } from '../store/authStore';
import { useMessageStore } from '../store/messageStore';

import InputField from './InputField.vue';
import ButtonPrimary from '../components/ButtonPrimary.vue';
import Close from '../components/icons/Close.vue';
import ButtonLoader from '../components/ButtonLoader.vue';

const router = useRouter();
const authStore = useAuthStore();
const messageStore = useMessageStore();

const emit = defineEmits();

const props = defineProps({
    display: {
        type: Boolean,
        default: false
    }
});

const displayModal = ref(props.display);
const loginData = reactive({
    email: '',
    password: ''
});
const isLoading = ref(false);
const errors = ref({});

const validateForm = () => {
    errors.value = {};

    if (!loginData.email.trim()) {
        errors.value.email = ['Email is required.'];
    } else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(loginData.email)) {
        errors.value.email = ['Enter a valid email address.'];
    }

    if (!loginData.password.trim()) {
        errors.value.password = ['Password is required.'];
    }

    return Object.keys(errors.value).length === 0;
};

const doLogin = async () => {
    if (!validateForm()) return;

    isLoading.value = true;
    await doLogout();

    try {
        const response = await axios.post('/login', loginData);
        if (response.status === 200 && response.data?.user_id) {
            const statusResponse = await axios.get('/registration-status');
            response.data.registration_completed = statusResponse.data;
            authStore.setUserData(response.data);
            messageStore.setMessage('Logged in successfully.');
            messageStore.setType('success');
            router.replace({
                path: router.currentRoute.value.path,
                query: {
                    ...router.currentRoute.value.query,
                    t: Date.now()
                }
            });

            displayModal.value = false;
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors;
        } else {
            console.error('Login failed: ', error);
        }
    }
    isLoading.value = false;
}

const doLogout = async () => {
    try {
        const authCheck = await axios.get('/user', { withCredentials: true });

        if (authCheck.status === 200) {
            await axios.post('/logout', {}, { withCredentials: true });
        }
    } catch (_) { }
    authStore.clearUserData();
}

const closeModal = () => {
    displayModal.value = false;
    emit('update:display', false);
}

watch(() => props.display, (newVal) => {
    displayModal.value = newVal;
});
</script>

<template>
    <div v-if="displayModal" class="fixed inset-0 z-50 bg-black bg-opacity-70 flex items-center justify-center w-full">
        <div class="bg-white p-8 rounded-md shadow-lg relative w-full sm:w-1/2 mx-4 sm:mx-0">
            <div class="py-2">
                <h1 class="font-bold text-xl">Welcome back</h1>
                <p>Enter your credentials to login</p>
            </div>
            <form @submit.prevent="doLogin">
                <InputField label="Email or username" v-model="loginData.email" :errors="errors.email" />
                <InputField label="Password" type="password" v-model="loginData.password" :errors="errors.password" />
                <div class="-mt-3">
                    <router-link to="/forgot-password" class="font-semibold text-blue-700 text-sm">
                        Forgot password?
                    </router-link>
                </div>
                <ButtonPrimary customClass="mt-3">
                    <span v-if="!isLoading">Log In</span>
                    <ButtonLoader v-else />
                </ButtonPrimary>
            </form>
            <div class="p-1 text-center">
                <p class="mx-auto text-sm">
                    Don't have an account?
                    <router-link to="/register" class="font-semibold text-blue-700">Sign up</router-link>
                </p>
            </div>
            <button @click="closeModal" class="absolute top-2 right-2 text-gray-500 hover:text-gray-800">
                <Close class="w-6 h-6" />
            </button>
        </div>
    </div>
</template>