<script setup>
import { ref, reactive } from 'vue';
import { useRouter } from 'vue-router';
import { useAuthStore } from '../../store/authStore';

import InputField from '../../components/InputField.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import ButtonLoader from '../../components/ButtonLoader.vue';
import TypeWriter from '../../components/TypeWriter.vue';
import Logo from '../../components/icons/Logo.vue';

const router = useRouter();
const authStore = useAuthStore();

const userData = reactive({
    username: '',
    email: '',
    password: '',
    password_confirmation: ''
});
const isLoading = ref(false);
const errors = ref({});

const validateEmail = (email) => {
    const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return re.test(email);
};

const validateForm = () => {
    errors.value = {};

    if (!userData.username) {
        errors.value.username = ['Username is required.'];
    }

    if (!userData.email) {
        errors.value.email = ['Email is required.'];
    } else if (!validateEmail(userData.email)) {
        errors.value.email = ['Enter a valid email address.'];
    }

    if (!userData.password) {
        errors.value.password = ['Password is required.'];
    } else if (userData.password.length < 8) {
        errors.value.password = ['Password must be at least 8 characters.'];
    }

    if (userData.password !== userData.password_confirmation) {
        errors.value.password_confirmation = ['Passwords do not match.'];
    }

    return Object.keys(errors.value).length === 0;
};

const doRegister = async () => {
    if (!validateForm()) return;

    isLoading.value = true;
    try {
        const response = await axios.post('/register', userData);
        if (response.status === 200 && response.data?.user_id) {
            response.data.registration_completed = false;
            authStore.setUserData(response.data);
            router.push('/');
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors;
        } else {
            console.error('Registration failed: ', error);
        }
    }
    isLoading.value = false;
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
                                <h1 class="text-xl font-bold">Register</h1>
                                <p>Enter your basic details to sign up</p>
                            </div>
                            <div class="flex-auto p-1">
                                <form @submit.prevent="doRegister">
                                    <InputField label="Username" v-model="userData.username" @blur="validateForm"
                                        @keydown.space.prevent :errors="errors.username" />
                                    <InputField label="Email" v-model="userData.email" @blur="validateForm"
                                        :errors="errors.email" />
                                    <InputField label="Password" type="password" v-model="userData.password"
                                        @blur="validateForm" :errors="errors.password" />
                                    <InputField label="Confirm Password" type="password"
                                        v-model="userData.password_confirmation" @blur="validateForm"
                                        :errors="errors.password_confirmation" />
                                    <ButtonPrimary customClass="mt-2">
                                        <span v-if="!isLoading">Sign up</span>
                                        <ButtonLoader v-else />
                                    </ButtonPrimary>
                                </form>
                            </div>
                            <div class="text-center">
                                <p class="mx-auto text-sm">
                                    Already have an account?
                                    <router-link to="/login" class="font-semibold text-blue-700">Login</router-link>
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
