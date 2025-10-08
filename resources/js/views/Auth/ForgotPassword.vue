<script setup>
import { ref } from 'vue';

import InputField from '../../components/InputField.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import TypeWriter from '../../components/TypeWriter.vue';

const email = ref('');
const errors = ref({});
</script>

<template>
    <section class="-m-5 lg:-m-6">
        <div class="relative flex overflow-hidden">
            <div class="container">
                <div class="flex items-center min-h-[80vh] w-full">
                    <div
                        class="flex flex-col w-full max-w-full px-3 mx-auto lg:flex-0 shrink-0 lg:w-6/12 lg:w-5/12 xl:w-4/12">
                        <div class="relative min-w-0 my-10 shadow-lg p-6 border border-gray-200">
                            <div class="p-1 pb-0">
                                <h1 class="font-bold text-xl">Forgot password?</h1>
                                <p>Enter your email to reset</p>
                            </div>
                            <div class="flex-auto p-1">
                                <form @submit.prevent="doSubmit">
                                    <InputField label="Email" v-model="email" :errors="errors.email" />
                                    <ButtonPrimary customClass="mt-2">LOGIN</ButtonPrimary>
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
                        class="w-full max-w-full px-3 lg:flex-0 shrink-0 lg:w-6/12 bg-black flex items-center justify-center min-h-[80vh]">
                        <div class="flex flex-col items-start space-y-6 text-white px-6 w-full">
                            <img src="../../assets/images/logo/logo.png" alt="Logo" class="w-32 h-auto" />
                            <TypeWriter mode="informative" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</template>