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
const sideList = ref([]);
const isLoading = ref(true);

onMounted(async () => {
    try {
        const [blogResponse, sideListResponse] = await Promise.all([
            axios.get(`/blogs/${displayId}`),
            axios.get('/quizzes/quick')
        ]);
        blog.value = blogResponse.data;
        sideList.value = sideListResponse.data;
        isLoading.value = false;
    } catch (error) {
        console.error('Error fetching data: ', error);
    }
});
</script>

<template>
    <Loader v-if="isLoading" />
    <section v-else class="lg:flex">
        <div class="lg:w-3/4 border-black mb-5 sm:pr-5">
            <h2 class="text-4xl font-semibold">{{ blog.title }}</h2>
            <div class="flex gap-5 my-5 items-center">
                <div v-if="blog.user" class="flex gap-5 flex-1">
                    <p>By
                        <router-link :to="'/profile/' + blog.user.display_id + '/' + $createSlug(blog.user.username)"
                            class="font-semibold text-blue-700 hover:underline">
                            {{ blog.user.username }}
                        </router-link>
                    </p>
                    <p class="text-md text-gray-400">{{ $formatDate(blog.created_at) }}</p>
                </div>
                <router-link v-if="authStore.isLoggedIn && blog.user && blog.user.id === authStore.userData.user_id"
                    :to="'/blog/edit/' + blog.display_id">
                    <ButtonPrimary>Edit</ButtonPrimary>
                </router-link>
            </div>
            <img class="mt-5 w-full" :src="blog.image" alt="Blog image">
            <div class="bg-blue-100 my-5 rounded-md border-2 border-blue-800">
                <p class="p-5 font-semibold">{{ blog.highlighted_content }}</p>
            </div>
            <p class="py-3 border-t-4 border-blue-800" v-html="blog.content"></p>
            <div class="border-t-4 border-blue-800 mt-5">
                <Comments module="blogs" :id="blog.display_id" />
            </div>
        </div>
        <div class="lg:w-1/4">
            <QuizSideList heading="Latest quizzes" :quizzes="sideList" />
        </div>
    </section>
</template>