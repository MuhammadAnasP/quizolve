<script setup>
import { ref, onMounted } from 'vue'
import { useAuthStore } from '../../store/authStore';

import ButtonPrimaryVue from '../../components/ButtonPrimary.vue';
import QuizSideList from '../../components/QuizSideList.vue';
import Loader from '../../components/Loader.vue'
import FlashMessage from '../../components/FlashMessage.vue';

const authStore = useAuthStore()

const blogs = ref([])
const sideList = ref([])
const isLoading = ref(true)

const createSlug = (text) => {
    return text.toString().toLowerCase().trim().replace(/[^a-z0-9\s-]/g, '').replace(/\s+/g, '-').replace(/-+/g, '-')
}

const formatDate = (date_val) => {
    const date = new Date(date_val)
    return date.toLocaleString()
};

onMounted(async () => {
    try {
        const [blogResponse, sideListResponse] = await Promise.all([
            axios.get('/blogs'),
            axios.get('/quizzes/quick')
        ]);
        blogs.value = blogResponse.data.data;
        sideList.value = sideListResponse.data;
        isLoading.value = false
    } catch (error) {
        console.error('Error fetching data: ', error);
    }
});
</script>

<template>
    <div class="flex gap-2 items-center mb-3">
        <h1 class="text-3xl flex-1">Blog</h1>
        <router-link v-if="authStore.isLoggedIn" to="/blog/create">
            <ButtonPrimaryVue>Create</ButtonPrimaryVue>
        </router-link>
    </div>
    <section class="md:flex">
        <div class="md:w-3/4 border-black mt-2 sm:pr-5">
            <Loader v-if="isLoading" />
            <div v-else>
                <FlashMessage v-if="!blogs.length" type="error" content="No blogs found" />
                <div v-else v-for="(blog, key) in blogs" :key="key">
                    <router-link :to="'/blog/' + blog.id + '/' + createSlug(blog.title)">
                        <div class="md:flex gap-5 mb-5 shadow-lg">
                            <div class="md:w-1/2">
                                <img class="w-full" src="" alt="Blog image">
                            </div>
                            <div class="md:w-1/2 p-3">
                                <h1 class="text-3xl">{{ blog.title }}</h1>
                                <p class="mt-1 text-gray-500 text-xs">By {{ blog.user.username + ' | ' +
                                    formatDate(blog.created_at) }}</p>
                                <p class="mt-3">{{ blog.highlighted_content }}</p>
                            </div>
                        </div>
                    </router-link>
                </div>
            </div>
        </div>
        <div class="md:w-1/4">
            <QuizSideList heading="Latest quizzes" :quizzes="sideList" />
        </div>
    </section>
</template>