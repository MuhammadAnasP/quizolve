<script setup>
import { ref, onMounted } from 'vue'

import StatCard from '../../components/StatCard.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import Loader from '../../components/Loader.vue';

const quizStats = ref([])
const userQuizzes = ref([])
const userBlogs = ref([])
const isLoading = ref(true)

const createSlug = (text) => {
    return text.toString().toLowerCase().trim().replace(/[^a-z0-9\s-]/g, '').replace(/\s+/g, '-').replace(/-+/g, '-')
}

onMounted(async () => {
    try {
        const { data } = await axios.get('/contributions');
        const { quiz_stats, user_quizzes, user_blogs } = data;

        quizStats.value = quiz_stats;
        userQuizzes.value = user_quizzes;
        userBlogs.value = user_blogs;
        isLoading.value = false
    } catch (error) {
        console.error('Error fetching contributions data: ', error);
    }
});
</script>

<template>
    <h1 class="text-3xl">Contributions</h1>
    <Loader v-if="isLoading" />
    <div v-else>
        <div class="my-5">
            <div class="grid gap-4 grid-cols-2 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-6">
                <StatCard label="quizzes" :value="quizStats.quizzes" />
                <StatCard label="plays" :value="quizStats.plays" />
                <StatCard label="likes" :value="quizStats.likes" />
                <StatCard label="dislikes" :value="quizStats.dislikes" />
                <StatCard label="comments" :value="quizStats.comments" />
                <StatCard :label="'Out of ' + quizStats.ratings + (1 === quizStats.ratings ? ' rating' : ' ratings')"
                    :value="quizStats.avg_rating" />
            </div>
        </div>
        <div class="flex gap-2 items-center border-t-4 border-blue-800 pt-5">
            <h1 class="text-2xl font-semibold flex-1">Quizzes</h1>
            <router-link v-if="userQuizzes.length" to="/contributions/quiz">
                <ButtonPrimary>View all</ButtonPrimary>
            </router-link>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full text-left text-md border border-black my-5">
                <thead class="text-gray-700 bg-gray-200">
                    <tr>
                        <th class="p-3">Title</th>
                        <th class="p-3" colspan="2">Status</th>
                    </tr>
                </thead>
                <tbody class="p-3">
                    <tr v-for="(userQuiz, key) in userQuizzes" :key="key" class="odd:bg-white even:bg-gray-100">
                        <td class="p-3">
                            <router-link v-if="'published' === userQuiz.status"
                                :to="`/contributions/quiz/${userQuiz.id}`">{{ userQuiz.title }}</router-link>
                            <p v-else>{{ userQuiz.title }}</p>
                            <p class="text-xs text-gray-500">{{ userQuiz.type.toUpperCase().replace(/_/g, ' ') }}</p>
                        </td>
                        <td class="p-3">
                            <p class="p-2 border border-gray-500 rounded-md text-center text-sm font-semibold">
                                {{ userQuiz.status.toUpperCase() }}
                            </p>
                        </td>
                        <td class="p-3 flex justify-end gap-3">
                            <router-link v-if="'published' === userQuiz.status" :to="`/contributions/quiz/${userQuiz.id}`">
                                <svg class="w-6" viewBox="0 0 20 20">
                                    <path d="M10 12a2 2 0 100-4 2 2 0 000 4z"></path>
                                    <path fill-rule="evenodd"
                                        d="M.458 10C1.732 5.943 5.522 3 10 3s8.268 2.943 9.542 7c-1.274 4.057-5.064 7-9.542 7S1.732 14.057.458 10zM14 10a4 4 0 11-8 0 4 4 0 018 0z"
                                        clip-rule="evenodd"></path>
                                </svg>
                            </router-link>
                            <router-link :to="`/quiz/edit/${userQuiz.id}`">
                                <svg class="w-6" viewBox="0 0 20 20">
                                    <path d="M17.414 2.586a2 2 0 00-2.828 0L7 10.172V13h2.828l7.586-7.586a2 2 0 000-2.828z">
                                    </path>
                                    <path fill-rule="evenodd"
                                        d="M2 6a2 2 0 012-2h4a1 1 0 010 2H4v10h10v-4a1 1 0 112 0v4a2 2 0 01-2 2H4a2 2 0 01-2-2V6z"
                                        clip-rule="evenodd"></path>
                                </svg>
                            </router-link>
                        </td>
                    </tr>
                    <tr v-if="!userQuizzes.length">
                        <td class="p-3 text-center" colspan="4">You haven't created any quizzes yet</td>
                    </tr>
                </tbody>
            </table>
        </div>
        <div class="flex gap-2 items-center border-t-4 border-blue-800 pt-5">
            <h1 class="text-2xl font-semibold flex-1">Blogs</h1>
            <router-link v-if="userBlogs.length" to="/contributions/blog">
                <ButtonPrimary>View all</ButtonPrimary>
            </router-link>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full text-left text-md border border-black my-5">
                <thead class="text-gray-700 bg-gray-200">
                    <tr>
                        <th class="p-3">Title</th>
                        <th class="p-3" colspan="2">Status</th>
                    </tr>
                </thead>
                <tbody class="p-3">
                    <tr v-for="(userBlog, key) in userBlogs" :key="key" class="odd:bg-white even:bg-gray-100">
                        <td class="p-3">
                            <router-link v-if="'published' === userBlog.status"
                                :to="`/blog/${userBlog.id}/${createSlug(userBlog.title)}`">{{
                                    userBlog.title }}</router-link>
                            <p v-else>{{ userBlog.title }}</p>
                        </td>
                        <td class="p-3">
                            <p class="p-2 border border-gray-500 rounded-md text-center text-sm font-semibold">
                                {{ userBlog.status.toUpperCase() }}
                            </p>
                        </td>
                        <td class="p-3 flex justify-end gap-3">
                            <router-link v-if="'published' === userBlog.status"
                                :to="`/blog/${userBlog.id}/${createSlug(userBlog.title)}`">
                                <svg class="w-6" viewBox="0 0 20 20">
                                    <path d="M10 12a2 2 0 100-4 2 2 0 000 4z"></path>
                                    <path fill-rule="evenodd"
                                        d="M.458 10C1.732 5.943 5.522 3 10 3s8.268 2.943 9.542 7c-1.274 4.057-5.064 7-9.542 7S1.732 14.057.458 10zM14 10a4 4 0 11-8 0 4 4 0 018 0z"
                                        clip-rule="evenodd"></path>
                                </svg>
                            </router-link>
                            <router-link :to="`/blog/edit/${userBlog.id}`">
                                <svg class="w-6" viewBox="0 0 20 20">
                                    <path d="M17.414 2.586a2 2 0 00-2.828 0L7 10.172V13h2.828l7.586-7.586a2 2 0 000-2.828z">
                                    </path>
                                    <path fill-rule="evenodd"
                                        d="M2 6a2 2 0 012-2h4a1 1 0 010 2H4v10h10v-4a1 1 0 112 0v4a2 2 0 01-2 2H4a2 2 0 01-2-2V6z"
                                        clip-rule="evenodd"></path>
                                </svg>
                            </router-link>
                            <svg class="w-6 cursor-pointer" viewBox="0 0 20 20" id="delete-blog"
                                blog-id="{{ $user_blog->id }}">
                                <path fill-rule="evenodd"
                                    d="M9 2a1 1 0 00-.894.553L7.382 4H4a1 1 0 000 2v10a2 2 0 002 2h8a2 2 0 002-2V6a1 1 0 100-2h-3.382l-.724-1.447A1 1 0 0011 2H9zM7 8a1 1 0 012 0v6a1 1 0 11-2 0V8zm5-1a1 1 0 00-1 1v6a1 1 0 102 0V8a1 1 0 00-1-1z"
                                    clip-rule="evenodd"></path>
                            </svg>
                        </td>
                    </tr>
                    <tr v-if="!userBlogs.length">
                        <td class="p-3 text-center" colspan="4">You haven't created any blogs yet</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</template>