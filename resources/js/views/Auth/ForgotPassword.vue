<script setup>
import { ref } from 'vue'

import InputField from '../../components/InputField.vue'
import ButtonPrimary from '../../components/ButtonPrimary.vue'

const email = ref('')
const errors = ref({})
</script>
<template>
    <section class="-m-5 md:-m-6">
        <div class="relative flex overflow-hidden">
            <div class="container">
                <div class="flex flex-wrap">
                    <div
                        class="flex flex-col w-full max-w-full px-3 mx-auto md:flex-0 shrink-0 md:w-6/12 lg:w-5/12 xl:w-4/12 bg-white">
                        <div class="relative min-w-0 mt-10">
                            <div class="p-1 pb-0">
                                <h1 class="font-bold text-xl">Forgot password?</h1>
                                <p>Enter your email to reset</p>
                            </div>
                            <div class="flex-auto p-1">
                                <form @submit.prevent="doSubmit">
                                    <InputField label="Email" name="id" v-model="email" :errors="errors.email" />
                                    <ButtonPrimary name="submit" custom_class="mt-3">LOGIN</ButtonPrimary>
                                </form>
                            </div>
                            <div class="p-1 px-1 pt-0 text-center">
                                <p class="mx-auto mb-6 text-sm">
                                    Remember your password?
                                    <router-link to="/login" class="font-semibold text-blue-700">Login</router-link>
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