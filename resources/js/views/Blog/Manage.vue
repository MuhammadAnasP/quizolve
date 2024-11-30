<script setup>
import { ref, reactive } from 'vue'

import InputField from '../../components/InputField.vue'
import TextareaField from '../../components/TextareaField.vue'
import ButtonPrimary from '../../components/ButtonPrimary.vue'
import ButtonLoader from '../../components/ButtonLoader.vue'

const blogData = reactive({
    title: '',
    highlighted_content: '',
    content: '',
    image: ''
})
const isLoading = ref(false)

const doSaveBlog = () => {
    isLoading.value = true
    try {

    } catch (error) {
        console.error('Error saving blog: ', error);
    }
}
</script>

<template>
    <div class="mx-auto">
        <h1 class="text-3xl mb-3">Create blog</h1>
        <section class="md:flex">
            <div class="md:w-3/4 sm:pr-5">
                <form @submit.prevent="doSaveBlog">
                    <InputField label="Title" v-model="blogData.title" />
                    <TextareaField label="Highlight content" v-model="blogData.highlighted_content" />
                    <TextareaField label="Content" v-model="blogData.content" />
                    <div class="w-full">
                        <ButtonPrimary name="submit" custom_class="mt-3">
                            <span v-if="!isLoading">Save</span>
                            <ButtonLoader v-else>Saving</ButtonLoader>
                        </ButtonPrimary>
                    </div>
                </form>
            </div>
            <div class="md:w-1/4">
                <x-quiz-quick-list heading="Latest quizzes" :quizzes="$latest_quizzes" />
            </div>
        </section>
    </div>
</template>