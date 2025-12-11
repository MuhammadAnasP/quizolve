<script setup>
import { ref, reactive, onMounted } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useMessageStore } from '../../store/messageStore';

import InputField from '../../components/InputField.vue';
import Loader from '../../components/Loader.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import ButtonLoader from '../../components/ButtonLoader.vue';
import FlashMessage from '../../components/FlashMessage.vue';
import TypeWriter from '../../components/TypeWriter.vue';
import Logo from '../../components/icons/Logo.vue';

const route = useRoute();
const router = useRouter();
const messageStore = useMessageStore();

const email = ref(route.query.email || '');
const token = ref(route.query.token || '');
const password = ref('');
const password_confirmation = ref('');
const tokenExpired = ref(false);

const alert = reactive({
    type: '',
    content: ''
});

const isLoading = ref(true);
const isButtonLoading = ref(false);
const errors = ref({});

const validateForm = () => {
    errors.value = {};

    if (!password.value) {
        errors.value.password = ['Password is required.'];
    } else if (password.value.length < 8) {
        errors.value.password = ['Password must be at least 8 characters.'];
    }

    if (password.value !== password_confirmation.value) {
        errors.value.password_confirmation = ['Passwords do not match.'];
    }

    return Object.keys(errors.value).length === 0;
};

const doReset = async () => {
    if (!validateForm()) return;

    isButtonLoading.value = true;

    try {
        const res = await axios.post('/reset-password', {
            email: email.value,
            token: token.value,
            password: password.value,
            password_confirmation: password_confirmation.value,
        });
        email.value = '';
        password.value = '';
        password_confirmation.value = '';
        messageStore.setMessage('Password reset successfully. Please login.');
        messageStore.setType('success');
        router.push('/login');
    } catch (err) {
        errors.value = err.response?.data?.errors || {};
        alert.content = err.response?.data?.message || 'Something went wrong';
        alert.type = 'error';
    } finally {
        setTimeout(() => {
            alert.content = '';
            alert.type = '';
        }, 2000);

        isButtonLoading.value = false;
    }
}

onMounted(async () => {
    if (!token.value) {
        tokenExpired.value = true;
        return;
    }
    try {
        await axios.get('/check-reset-token', {
            params: {
                email: email.value,
                token: token.value
            }
        });
    } catch (err) {
        tokenExpired.value = true;
    } finally {
        isLoading.value = false;
    }
});
</script>

<template>
    <Loader v-if="isLoading" />
    <section v-else class="-m-5 lg:-m-6">
        <div class="relative flex overflow-hidden">
            <div class="w-full">
                <div class="flex items-center min-h-[80vh] w-full">
                    <div class="flex flex-col w-full lg:w-6/12 px-3 lg:px-0 justify-center">
                        <div
                            class="relative mx-auto shadow-lg p-6 border border-gray-200 max-w-md lg:max-w-lg w-full rounded-md">
                            <FlashMessage v-if="alert.content" :type="alert.type" :content="alert.content" />
                            <div class="p-1 pb-0">
                                <h1 class="font-bold text-xl">Reset password</h1>
                            </div>
                            <div class="flex-auto p-1">
                                <form v-if="!tokenExpired" @submit.prevent="doReset">
                                    <p>Email : <span class="font-semibold">{{ email }}</span></p>
                                    <InputField type="password" label="Password" v-model="password"
                                        :errors="errors.password" />
                                    <InputField type="password" label="Confirm password" v-model="password_confirmation"
                                        :errors="errors.password_confirmation" />
                                    <ButtonPrimary customClass="mt-2">
                                        <span v-if="!isButtonLoading">Submit</span>
                                        <ButtonLoader v-else />
                                    </ButtonPrimary>
                                </form>
                                <p v-else class="font-semibold mt-4">
                                    It looks like your password reset link has expired. Please
                                    click <router-link to="/forgot-password" class="underline">here</router-link> to
                                    request a new link and continue resetting your password.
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
