<script setup>
import { ref, reactive } from 'vue';

import InputField from '../components/InputField.vue';
import TextareaField from '../components/TextareaField.vue';
import ButtonPrimary from '../components/ButtonPrimary.vue';
import FlashMessage from '../components/FlashMessage.vue';
import ButtonLoader from '../components/ButtonLoader.vue';
import TypeWriter from '../components/Typewriter.vue';
import Logo from '../components/icons/Logo.vue';

const formData = reactive({
    name: '',
    email: '',
    message: ''
});

const isButtonLoading = ref(false);
const isSubmitted = ref(false);
const errors = ref({});

const validateEmail = (email) => {
    const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return re.test(email);
};

const validateForm = () => {
    errors.value = {};

    if (!formData.name.trim()) {
        errors.value.name = ['Name is required.'];
    }

    if (!formData.email.trim()) {
        errors.value.email = ['Email is required.'];
    } else if (!validateEmail(formData.email)) {
        errors.value.email = ['Enter a valid email address.'];
    }

    if (!formData.message.trim()) {
        errors.value.message = ['Message is required.'];
    }

    return Object.keys(errors.value).length === 0;
};

const doContact = async () => {
    if (!validateForm()) return;

    isButtonLoading.value = true;

    try {
        const token = await grecaptcha.execute('6LdnmygsAAAAABPlpOOQ5fmkXqhyg1gY3aZFfZkI', { action: 'contact' });

        const response = await axios.post('/contact', {
            ...formData,
            recaptcha_token: token
        });

        if (response.status === 200) {
            isSubmitted.value = true;
            formData.name = '';
            formData.email = '';
            formData.message = '';
            errors.value = [];

            setTimeout(() => (isSubmitted.value = false), 2000);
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
        <div class="relative flex overflow-hidden">
            <div class="w-full">
                <div class="flex items-center min-h-[80vh] w-full">
                    <div class="flex flex-col w-full lg:w-6/12 px-3 lg:px-0 justify-center">
                        <div
                            class="relative mx-auto shadow-lg p-6 border border-gray-200 max-w-md lg:max-w-lg w-full rounded-md">
                            <FlashMessage v-if="isSubmitted" type="success"
                                content="Contact form submitted successfully" />
                            <div class="p-1 pb-0">
                                <h1 class="font-bold text-xl">Contact us</h1>
                                <p>Fill out the form below to get in touch with us</p>
                            </div>
                            <div class="flex-auto p-1">
                                <form @submit.prevent="doContact">
                                    <InputField label="Name" v-model="formData.name" :errors="errors.name" />
                                    <InputField label="Email" v-model="formData.email" :errors="errors.email" />
                                    <TextareaField label="Message" v-model="formData.message"
                                        :errors="errors.message" />
                                    <ButtonPrimary customClass="mt-2">
                                        <span v-if="!isButtonLoading">Submit</span>
                                        <ButtonLoader v-else />
                                    </ButtonPrimary>
                                </form>
                            </div>
                        </div>
                    </div>
                    <div
                        class="hidden lg:flex w-full lg:w-6/12 bg-black items-center justify-center min-h-[80vh] sticky top-0 px-3 lg:px-0">
                        <div class="flex flex-col items-center space-y-6 text-white w-full mx-6">
                            <img src="../assets/images/logo/logo.png" alt="Logo" width="160" />
                            <!-- <Logo /> -->
                            <TypeWriter mode="informative" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</template>