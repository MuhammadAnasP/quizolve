<script setup>
import { ref, onMounted } from 'vue';
import { useAuthStore } from '../../store/authStore';
import { useRoute } from 'vue-router';

import ButtonPrimary from '../../components/ButtonPrimary.vue';
import QuizSideList from '../../components/QuizSideList.vue';
import Comments from '../../components/Comments.vue';
import Loader from '../../components/Loader.vue';

const route = useRoute();
const authStore = useAuthStore();

const displayId = Number(route.params.id);
const blog = ref([]);
const latestBlogs = ref([]);
const sideList = ref([]);
const isLoading = ref(true);

onMounted(async () => {
    try {
        const [blogResponse, sideListResponse] = await Promise.all([
            axios.get(`/blogs/${displayId}`),
            axios.get('/quizzes/quick')
        ]);
        blog.value = blogResponse.data.blog;
        latestBlogs.value = blogResponse.data.latest_blogs;
        sideList.value = sideListResponse.data;
        isLoading.value = false;
    } catch (error) {
        console.error('Error fetching data: ', error);
    }
});
</script>

<template>
    <Loader v-if="isLoading" />

    <section v-else class="lg:flex lg:gap-8">
        <div class="lg:w-3/4 mb-10">
            <h2 class="text-4xl font-semibold leading-tight mb-4">{{ blog.title }}</h2>
            <div class="flex flex-wrap gap-5 items-center text-gray-600 mb-6">
                <div v-if="blog.user" class="flex flex-wrap gap-3 items-center flex-1">
                    <p>
                        By
                        <router-link :to="'/profile/' + blog.user.display_id + '/' + $createSlug(blog.user.username)"
                            class="font-semibold text-blue-700 hover:underline">
                            {{ blog.user.username }}
                        </router-link>
                    </p>
                    <!-- <p class="text-gray-400 text-sm">{{ $formatDate(blog.created_at) }}</p> -->
                </div>

                <router-link v-if="authStore.isLoggedIn && blog.user && blog.user.id === authStore.userData.user_id"
                    :to="'/blog/edit/' + blog.display_id">
                    <ButtonPrimary>Edit</ButtonPrimary>
                </router-link>
            </div>

            <div class="flex justify-center my-6">
                <div class="max-w-3xl w-full bg-gray-100 rounded-md overflow-hidden border border-gray-300 shadow-sm">
                    <img :src="blog.image" alt="Blog image" class="w-full object-contain mx-auto bg-white"
                        loading="lazy" />
                </div>
            </div>

            <div class="bg-blue-50 border-l-4 border-blue-700 p-5 rounded-md my-6 shadow-sm">
                <p class="font-semibold text-blue-900">{{ blog.highlighted_content }}</p>
            </div>

            <article class="prose max-w-none border-t-4 border-blue-800 pt-6 text-gray-800 leading-relaxed blog-content"
                v-html="blog.content"></article>

            <div class="border-t-4 border-blue-800 mt-8 pt-4">
                <Comments module="blogs" :id="blog.display_id" />
            </div>
        </div>

        <aside class="lg:w-1/4">
            <div class="bg-blue-50 border-2 border-blue-800 p-3 mt-5 rounded-md">
                <h1 class="text-xl font-semibold">Latest blogs</h1>
                <div class="mt-3">
                    <router-link v-for="(latestBlog, key) in latestBlogs" :key="key"
                        :to="'/blog/' + latestBlog.display_id + '/' + $createSlug(latestBlog.title)"
                        class="hover:underline">
                        <p class="border-t-2 border-blue-800 py-2">{{ latestBlog.title }}</p>
                    </router-link>
                </div>
            </div>

            <QuizSideList heading="Latest quizzes" :quizzes="sideList" />
        </aside>
    </section>
</template>

<style>
.blog-content.prose p {
    margin-bottom: 1rem;
}
</style>
