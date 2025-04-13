<script setup>
import { ref, reactive } from 'vue';
import { useRouter } from 'vue-router';
import { useAuthStore } from '../../store/authStore';

import InputField from '../../components/InputField.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import ButtonLoader from '../../components/ButtonLoader.vue';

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

const doRegister = async () => {
    isLoading.value = true;
    try {
        const response = await axios.post('/register', userData)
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
            <div class="container">
                <div class="flex flex-wrap">
                    <div
                        class="flex flex-col w-full max-w-full px-3 mx-auto lg:flex-0 shrink-0 lg:w-6/12 lg:w-5/12 xl:w-4/12 bg-white">
                        <div class="relative min-w-0 mt-10">
                            <div class="p-1 pb-0">
                                <h1 class="text-xl font-bold">Register</h1>
                                <p>Enter your basic details to signup</p>
                            </div>
                            <div class="flex-auto p-1">
                                <form @submit.prevent="doRegister">
                                    <InputField label="Username" v-model="userData.username" @keydown.space.prevent :errors="errors.username" />
                                    <InputField label="Email" type="email" v-model="userData.email"
                                        :errors="errors.email" />
                                    <InputField label="Password" type="password" v-model="userData.password"
                                        :errors="errors.password" />
                                    <InputField label="Confirm password" type="password"
                                        v-model="userData.password_confirmation" />
                                    <ButtonPrimary customClass="mt-2">
                                        <span v-if="!isLoading">Sign up</span>
                                        <ButtonLoader v-else />
                                    </ButtonPrimary>
                                </form>
                            </div>
                            <div class="p-1 px-1 pt-0 text-center">
                                <p class="mx-auto mb-6 text-sm">
                                    Already have an account?
                                    <router-link to="/login" class="font-semibold text-blue-700">Login</router-link>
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