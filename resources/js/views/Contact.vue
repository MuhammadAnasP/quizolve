<script setup>
import { ref, reactive } from 'vue';

import InputField from '../components/InputField.vue';
import TextareaField from '../components/TextareaField.vue';
import ButtonPrimary from '../components/ButtonPrimary.vue';
import FlashMessage from '../components/FlashMessage.vue';
import ButtonLoader from '../components/ButtonLoader.vue';
import TypeWriter from '../components/TypeWriter.vue';

const formData = reactive({
    name: '',
    email: '',
    message: ''
});

const isButtonLoading = ref(false);
const isSubmitted = ref(false);
const errors = ref({});

const doContact = async () => {
    isButtonLoading.value = true;
    try {
        const response = await axios.post('/contact', formData);
        if (response.status === 200) {
            isSubmitted.value = true;
            formData.name = '';
            formData.email = '';
            formData.message = '';
            errors.value = [];

            isSubmitted.value = true;
            setTimeout(() => {
                isSubmitted.value = false;
            }, 2000);
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors;
        } else {
            console.error('Contact form submission failed: ', error);
        }
    }
    isButtonLoading.value = false;
}
</script>

<template>
    <section class="-m-5 lg:-m-6">
        <FlashMessage v-if="isSubmitted" type="success" mode="popup" content="Contact form submitted successfully" />
        <div class="relative flex overflow-hidden">
            <div class="container">
                <div class="flex items-center min-h-[80vh] w-full">
                    <div
                        class="flex flex-col w-full max-w-full px-3 mx-auto lg:flex-0 shrink-0 lg:w-6/12 lg:w-5/12 xl:w-4/12">
                        <div class="relative min-w-0 my-10 shadow-lg p-6 border border-gray-200">
                            <div class="p-1 pb-0">
                                <h1 class="font-bold text-xl">Contact us</h1>
                                <p>Fill out the form below to get in touch with us</p>
                            </div>
                            <div class="flex-auto p-1">
                                <form @submit.prevent="doContact">
                                    <InputField label="Name" v-model="formData.name" :errors="errors.name" />
                                    <InputField label="Email" v-model="formData.email" :errors="errors.email" />
                                    <TextareaField label="Message" v-model="formData.message" :errors="errors.email" />
                                    <ButtonPrimary customClass="mt-2">
                                        <span v-if="!isButtonLoading">Submit</span>
                                        <ButtonLoader v-else />
                                    </ButtonPrimary>
                                </form>
                            </div>
                        </div>
                    </div>
                    <div
                        class="w-full max-w-full px-3 lg:flex-0 shrink-0 lg:w-6/12 bg-black flex items-center justify-center min-h-[80vh]">
                        <div class="flex flex-col items-start space-y-6 text-white px-6 w-full">
                            <img src="../assets/images/logo/logo.png" alt="Logo" class="w-32 h-auto" />
                            <TypeWriter mode="informative" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</template>