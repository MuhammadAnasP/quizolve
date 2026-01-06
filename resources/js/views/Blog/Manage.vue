<script setup>
import { ref, reactive, onMounted } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import FileUpload from '../../components/FileUpload.vue';
import InputField from '../../components/InputField.vue';
import TextareaField from '../../components/TextareaField.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import ButtonLoader from '../../components/ButtonLoader.vue';
import Loader from '../../components/Loader.vue';
import RichTextEditor from '../../components/RichTextEditor.vue';
import QuizSideList from '../../components/QuizSideList.vue';

const router = useRouter();
const route = useRoute();
const displayId = Number(route.params.id) ?? 0;

const blogData = reactive({
    title: '',
    highlighted_content: '',
    content: '',
    image: ''
});

const sideList = ref([]);

const isLoading = ref(true);
const isButtonLoading = ref(false);

const errors = ref({});

const doSaveBlog = async () => {
    isButtonLoading.value = true;
    try {
        let response = {};
        if (displayId) {
            response = await axios.post(`/blogs/${displayId}/edit`, blogData);
        } else {
            response = await axios.post('/blogs/create', blogData);
        }
        if (response.status === 201) {
            router.push({
                path: '/blog',
                query: { status: displayId ? 'updated' : 'created' }
            });
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors;
        } else {
            console.error('Error creating blog: ', error);
        }
    }
    isButtonLoading.value = false;
}

const loadImageValue = (image) => {
    blogData.image = image;
}

onMounted(async () => {
    try {
        if (displayId) {
            const [blogResponse, sideListResponse] = await Promise.all([
                axios.get(`/blogs/${displayId}`),
                axios.get('/quizzes/quick')
            ]);

            blogData.title = blogResponse.data.blog.title;
            blogData.highlighted_content = blogResponse.data.blog.highlighted_content;
            blogData.content = blogResponse.data.blog.content;
            blogData.image = blogResponse.data.blog.image;

            sideList.value = sideListResponse.data;
        } else {
            const sideListResponse = await axios.get('/quizzes/quick');
            sideList.value = sideListResponse.data;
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
        <h1 class="text-3xl mb-3">{{ displayId ? 'Edit' : 'Create' }} blog</h1>
        <section class="lg:flex">
            <div class="lg:w-3/4 sm:pr-5">
                <form @submit.prevent="doSaveBlog">
                    <InputField label="Title" v-model="blogData.title" :errors="errors.title" />
                    <TextareaField label="Highlight content" v-model="blogData.highlighted_content"
                        :errors="errors.highlighted_content" />
                    <RichTextEditor label="Content" v-model="blogData.content" :errors="errors.content"
                        :imageUpload="false" />
                    <div class="w-full lg:w-1/3 mb-6 lg:mb-0">
                        <FileUpload v-if="displayId" type="blog" mode="edit" :id="displayId"
                            :imageName="blogData.image" />
                        <FileUpload v-else type="blog" mode="add" :imageName="blogData.image"
                            @item-image="loadImageValue" />
                    </div>
                    <div class="w-full">
                        <ButtonPrimary customClass="mt-2">
                            <span v-if="!isButtonLoading">Save</span>
                            <ButtonLoader v-else />
                        </ButtonPrimary>
                    </div>
                </form>
            </div>
            <aside class="lg:w-1/4">
                <QuizSideList heading="Latest quizzes" :quizzes="sideList" />
            </aside>
        </section>
    </div>
</template>