<script setup>
import { ref, reactive } from 'vue';
import { useRouter } from 'vue-router';
import { useAuthStore } from '../../store/authStore';
import { useMessageStore } from '../../store/messageStore';

import InputField from '../../components/InputField.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import ButtonLoader from '../../components/ButtonLoader.vue';
import TypeWriter from '../../components/TypeWriter.vue';
import Logo from '../../components/icons/Logo.vue';

const router = useRouter();
const authStore = useAuthStore();
const messageStore = useMessageStore();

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
            router.push('/');
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors;
        } else {
            console.error('Login failed: ', error);
        }
    } finally {
        isLoading.value = false;
    }
};

const doLogout = async () => {
    try {
        const authCheck = await axios.get('/user', { withCredentials: true });
        if (authCheck.status === 200) {
            await axios.post('/logout', {}, { withCredentials: true });
        }
    } catch (_) { }
    authStore.clearUserData();
};
</script>

<template>
    <section class="-m-5 lg:-m-6">
        <div class="relative flex overflow-hidden">
            <div class="w-full">
                <div class="flex items-center min-h-[80vh] w-full">
                    <div class="flex flex-col w-full lg:w-6/12 px-3 lg:px-0 justify-center">
                        <div
                            class="relative mx-auto shadow-lg p-6 border border-gray-200 max-w-md lg:max-w-lg w-full rounded-md">
                            <div class="p-1 pb-0">
                                <h1 class="font-bold text-xl">Welcome back</h1>
                                <p>Enter your credentials to login</p>
                            </div>
                            <div class="flex-auto p-1">
                                <form @submit.prevent="doLogin">
                                    <InputField label="Email" v-model="loginData.email" :errors="errors.email"
                                        @blur="validateForm" />
                                    <InputField label="Password" type="password" v-model="loginData.password"
                                        :errors="errors.password" @blur="validateForm" />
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
                            </div>
                            <div class="text-center">
                                <p class="mx-auto text-sm">
                                    Don't have an account?
                                    <router-link to="/register" class="font-semibold text-blue-700">
                                        Sign up
                                    </router-link>
                                </p>
                            </div>
                        </div>
                    </div>
                    <div
                        class="hidden lg:flex w-full lg:w-6/12 bg-black items-center justify-center min-h-[80vh] sticky top-0 px-3 lg:px-0">
                        <div class="flex flex-col items-center space-y-6 text-white w-full mx-6">
                            <img src="../../assets/images/logo/logo.png" alt="Quizolve logo" width="160" />
                            <!-- <Logo /> -->
                            <TypeWriter mode="informative" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</template>
