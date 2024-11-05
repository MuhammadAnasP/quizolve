<script setup>
import { ref, reactive } from 'vue'

import InputField from '../components/InputField.vue'
import TextareaField from '../components/TextareaField.vue'
import ButtonPrimary from '../components/ButtonPrimary.vue'
import FlashMessage from '../components/FlashMessage.vue'

const formData = reactive({
    userId: '',
    name: '',
    email: '',
    message: ''
})
const isSubmitted = ref(false)
const errors = ref({});

const doContact = async () => {
    try {
        const response = await axios.post('/contact', formData)
        if (response.status === 200) {
            isSubmitted.value = true
            formData.name = ''
            formData.email = ''
            formData.message = ''
            errors.value = []
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors
        } else {
            console.error('Contact form submission failed: ', error)
        }
    }
}
</script>
<template>
    <section class="md:flex">
        <div class="md:w-3/4 border-black mb-5 sm:pr-5">
            <FlashMessage v-if="isSubmitted" type="success" content="Form submitted successfully!" />
            <h1 class="text-3xl">Contact us</h1>
            <div class="mt-5">
                <form @submit.prevent="doContact">
                    <input type="hidden" name="user_id" value="0" v-model="formData.userId" />
                    <InputField name="name" label="Name" v-model="formData.name" :errors="errors.name" />
                    <InputField type="email" name="email" label="Email" v-model="formData.email" :errors="errors.email" />
                    <TextareaField name="message" label="Message" v-model="formData.message" :errors="errors.message" />
                    <ButtonPrimary name="submit" custom_class="mt-2">SUBMIT</ButtonPrimary>
                </form>
            </div>
        </div>
        <div class="md:w-1/4">
            <!-- <x-quiz-quick-list heading="Latest quizzes" :quizzes="$latest_quizzes" /> -->
        </div>
    </section>
</template>