<script setup>
import { ref, reactive, onMounted } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import InputField from '../../components/InputField.vue';
import TextareaField from '../../components/TextareaField.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import ButtonLoader from '../../components/ButtonLoader.vue';
import Loader from '../../components/Loader.vue';

const router = useRouter();
const route = useRoute()
const blogId = Number(route.params.id) ?? 0;

const blogData = reactive({
    title: '',
    highlighted_content: '',
    content: '',
    image: ''
});
const isLoading = ref(true);
const isButtonLoading = ref(false);

const doSaveBlog = async () => {
    isButtonLoading.value = true;
    try {
        let response = {};
        if (blogId) {
            response = await axios.post(`/blogs/${blogId}/edit`, blogData);
        } else {
            response = await axios.post('/blogs/create', blogData);
        }
        isButtonLoading.value = false;
        if (response.status === 201) {
            router.push({
                path: '/blog',
                query: { status: blogId ? 'updated' : 'created' }
            });
        }
    } catch (error) {
        console.error('Error creating blog: ', error);
    }
}

onMounted(async () => {
    try {
        if (blogId) {
            const response = await axios.get(`/blogs/${blogId}`);
            blogData.title = response.data.title;
            blogData.highlighted_content = response.data.highlighted_content;
            blogData.content = response.data.content;
        }
        isLoading.value = false;
    } catch {
        console.error('Error fetching blog details: ', error);
    }
});
</script>

<template>
    <Loader v-if="isLoading" />
    <div v-else class="mx-auto">
        <h1 class="text-3xl mb-3">{{ blogId ? 'Edit' : 'Create' }} blog</h1>
        <section class="lg:flex">
            <div class="lg:w-3/4 sm:pr-5">
                <form @submit.prevent="doSaveBlog">
                    <InputField label="Title" v-model="blogData.title" />
                    <TextareaField label="Highlight content" v-model="blogData.highlighted_content" />
                    <TextareaField label="Content" v-model="blogData.content" />
                    <div class="w-full">
                        <ButtonPrimary customClass="mt-2">
                            <span v-if="!isButtonLoading">Save</span>
                            <ButtonLoader v-else />
                        </ButtonPrimary>
                    </div>
                </form>
            </div>
            <div class="lg:w-1/4">
                <!-- <x-quiz-quick-list heading="Latest quizzes" :quizzes="$latest_quizzes" /> -->
            </div>
        </section>
    </div>
</template>