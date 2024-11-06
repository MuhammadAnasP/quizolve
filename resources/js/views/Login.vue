<script setup>
import { ref } from 'vue';
import { useRouter } from 'vue-router'
import { useAuthStore } from '../store/authStore';

import InputField from '../components/InputField.vue'
import ButtonPrimary from '../components/ButtonPrimary.vue'

const authStore = useAuthStore()
const router = useRouter();

const email = ref('')
const password = ref('')
const errors = ref({})

const doLogin = async () => {
    const login_data = {
        email: email.value,
        password: password.value
    }

    try {
        const response = await axios.post('/login', login_data)
        if (response.status === 200 && response.data?.user_id) {
            authStore.setUserData(response.data)
            router.push('/')
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors
        } else {
            console.error('Login failed: ', error)
        }
    }
};

const doLogout = () => {
    axios.post('/logout')
    authStore.clearUserData()
}
</script>
<template>
    <section class="-m-5 md:-m-6">
        <div class="relative flex overflow-hidden">
            <div class="container">
                <div class="flex flex-wrap h-auto md:h-[70vh]">
                    <div
                        class="flex flex-col w-full max-w-full px-3 mx-auto md:flex-0 shrink-0 md:w-6/12 lg:w-5/12 xl:w-4/12 bg-white">
                        <div class="relative min-w-0 mt-10 md:mt-24">
                            <div class="p-1 pb-0">
                                <h1 class="font-bold text-xl">Welcome back</h1>
                                <p>Enter your credentials to login</p>
                            </div>
                            <div class="flex-auto p-1">
                                <form @submit.prevent="doLogin">
                                    <InputField label="Email or username" name="id" v-model="email"
                                        :errors="errors.email" />
                                    <InputField label="Password" type="password" name="password" v-model="password"
                                        :errors="errors.password" />
                                    <div class="-mt-3">
                                        <a href="/forgot-password" class="font-semibold text-blue-700 text-sm">Forgot
                                            password?</a>
                                    </div>
                                    <ButtonPrimary name="submit" custom_class="mt-3">LOGIN</ButtonPrimary>
                                </form>
                            </div>
                            <div class="p-1 px-1 pt-0 text-center">
                                <p class="mx-auto mb-6 text-sm">
                                    Don't have an account?
                                <p class="text-red-500 font-bold cursor-pointer" @click="doLogout">Logout</p>
                                <router-link to="/register" class="font-semibold text-blue-700">Sign up</router-link>
                                </p>
                            </div>
                        </div>
                    </div>
                    <div class="w-full max-w-full px-3 lg:flex-0 shrink-0 md:w-6/12 bg-blue-950">
                        <!-- <div class="absolute w-3/5 h-full -mr-32 md:block">
                            <div class="absolute inset-x-0 h-full"
                                style="background-image: url({{ asset('/images/admin/curved14.jpg') }})"></div>
                        </div> -->
                    </div>
                </div>
            </div>
        </div>
    </section>
</template>