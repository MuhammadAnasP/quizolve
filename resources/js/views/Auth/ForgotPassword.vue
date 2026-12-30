<script setup>
import { ref, reactive } from 'vue';

import InputField from '../../components/InputField.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import ButtonLoader from '../../components/ButtonLoader.vue';
import FlashMessage from '../../components/FlashMessage.vue';
import TypeWriter from '../../components/Typewriter.vue';
import Logo from '../../components/icons/Logo.vue';

const email = ref('');

const alert = reactive({
    type: '',
    content: ''
});

const isLoading = ref(false);
const errors = ref({});

const validateEmail = (email) => {
    const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return re.test(email);
};

const validateForm = () => {
    errors.value = {};

    if (!email.value.trim()) {
        errors.value.email = ['Email is required.'];
    } else if (!validateEmail(email.value)) {
        errors.value.email = ['Enter a valid email address.'];
    }

    return Object.keys(errors.value).length === 0;
};

const doSubmit = async () => {
    if (!validateForm()) return;

    isLoading.value = true;

    try {
        const res = await axios.post('/forgot-password', { email: email.value });
        alert.content = res.data.message;
        alert.type = 'success';
        email.value = '';
    } catch (error) {
        if (error.response && error.response.data) {
            console.log('Error:', error.response.data);
            alert.content = error.response.data.message;
            alert.type = 'error';
        } else {
            console.error('Unexpected error:', error);
            alert.content = 'Something went wrong.';
            alert.type = 'success';
        }
    } finally {
        setTimeout(() => {
            alert.content = '';
            alert.type = '';
        }, 2000);

        isLoading.value = false;
    }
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
                            <FlashMessage v-if="alert.content" :type="alert.type" :content="alert.content" />
                            <div class="p-1 pb-0">
                                <h1 class="font-bold text-xl">Forgot password?</h1>
                                <p>Enter your email to reset</p>
                            </div>
                            <div class="flex-auto p-1">
                                <form @submit.prevent="doSubmit">
                                    <InputField label="Email" v-model="email" :errors="errors.email" />
                                    <ButtonPrimary customClass="mt-2">
                                        <span v-if="!isLoading">Submit</span>
                                        <ButtonLoader v-else />
                                    </ButtonPrimary>
                                </form>
                            </div>
                            <div class="text-center">
                                <p class="mx-auto text-sm">
                                    Remember your password?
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