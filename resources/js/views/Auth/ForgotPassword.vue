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
            <div class="w-full">
                <div class="flex items-center min-h-[80vh] w-full">
                    <div class="flex flex-col w-full lg:w-6/12 px-3 lg:px-0 justify-center">
                        <div
                            class="relative mx-auto shadow-lg p-6 border border-gray-200 max-w-md lg:max-w-lg w-full rounded-md">
                            <div class="p-1 pb-0">
                                <h1 class="font-bold text-xl">Forgot password?</h1>
                                <p>Enter your email to reset</p>
                            </div>
                            <div class="flex-auto p-1">
                                <form @submit.prevent="doSubmit">
                                    <InputField label="Email" v-model="email" :errors="errors.email" />
                                    <ButtonPrimary customClass="mt-2">SUBMIT</ButtonPrimary>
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
                            <img src="../../assets/images/logo/logo.png" alt="Logo" class="w-32 h-auto" />
                            <TypeWriter mode="informative" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</template>