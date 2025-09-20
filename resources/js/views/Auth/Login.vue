<script setup>
import { ref, reactive } from 'vue';
import { useRouter } from 'vue-router';
import { useAuthStore } from '../../store/authStore';
import { useMessageStore } from '../../store/messageStore';

import InputField from '../../components/InputField.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import ButtonLoader from '../../components/ButtonLoader.vue';

const router = useRouter();
const authStore = useAuthStore();
const messageStore = useMessageStore();

const loginData = reactive({
    email: '',
    password: ''
});
const isLoading = ref(false);
const errors = ref({});

const doLogin = async () => {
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
</script>

<template>
    <section class="-m-5 lg:-m-6">
        <div class="relative flex overflow-hidden">
            <div class="container">
                <div class="flex flex-wrap">
                    <div
                        class="flex flex-col w-full max-w-full px-3 mx-auto lg:flex-0 shrink-0 lg:w-6/12 lg:w-5/12 xl:w-4/12 bg-white">
                        <div class="relative min-w-0 mt-10 lg:mt-24">
                            <div class="p-1 pb-0">
                                <h1 class="font-bold text-xl">Welcome back</h1>
                                <p>Enter your credentials to login</p>
                            </div>
                            <div class="flex-auto p-1">
                                <form @submit.prevent="doLogin">
                                    <InputField label="Email" v-model="loginData.email" :errors="errors.email" />
                                    <InputField label="Password" type="password" v-model="loginData.password"
                                        :errors="errors.password" />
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
                            <div class="p-1 px-1 pt-0 text-center">
                                <p class="mx-auto mb-6 text-sm">
                                    Don't have an account?
                                    <router-link to="/register" class="font-semibold text-blue-700">
                                        Sign up
                                    </router-link>
                                </p>
                            </div>
                        </div>
                    </div>
                    <div class="w-full max-w-full px-3 lg:flex-0 shrink-0 lg:w-6/12 bg-blue-950">
                        <!-- <div class="absolute w-3/5 h-full -mr-32 lg:block">
                            <div class="absolute inset-x-0 h-full"
                                style="background-image: url({{ asset('/images/admin/curved14.jpg') }})"></div>
                        </div> -->
                    </div>
                </div>
            </div>
        </div>
    </section>
</template>