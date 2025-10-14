<script setup>
import { ref, onMounted } from 'vue';

import StatCard from '../../components/StatCard.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import Loader from '../../components/Loader.vue';
import Eye from '../../components/icons/Eye.vue';
import Pencil from '../../components/icons/Pencil.vue';
import Trash from '../../components/icons/Trash.vue';
import DeletionModal from '../../components/DeletionModal.vue';
import FlashMessage from '../../components/FlashMessage.vue';

const quizStats = ref([]);
const userQuizzes = ref([]);
const userBlogs = ref([]);

const blogDeleteItem = ref({});
const isLoading = ref(true);
const showDeletionModal = ref(false);
const deletionSuccess = ref('');

const loadContributionData = async () => {
    try {
        const { data } = await axios.get('/contributions');
        const { quiz_stats, user_quizzes, user_blogs } = data;

        quizStats.value = quiz_stats;
        userQuizzes.value = user_quizzes;
        userBlogs.value = user_blogs;
        isLoading.value = false;
    } catch (error) {
        console.error('Error fetching contributions data: ', error);
    }
}

const setupDeletion = (item) => {
    showDeletionModal.value = true;
    blogDeleteItem.value = item;
}

const deleteBlog = async (id) => {
    const response = await axios.delete(`blogs/${id}`);
    if (response.status === 200 && response.data.message) {
        deletionSuccess.value = response.data.message;
        showDeletionModal.value = false;
        isLoading.value = true;
        loadContributionData();
        setTimeout(() => {
            deletionSuccess.value = null;
        }, 2000);
    }
}

onMounted(async () => {
    loadContributionData();
});
</script>

<template>
    <FlashMessage v-if="deletionSuccess" type="success" mode="popup" :content="deletionSuccess" />
    <DeletionModal v-model:display="showDeletionModal" type="blog" :item="blogDeleteItem" @delete-item="deleteBlog" />
    <h1 class="text-3xl">Contributions</h1>
    <Loader v-if="isLoading" />
    <div v-else>
        <div class="my-5">
            <div class="grid gap-4 grid-cols-2 sm:grid-cols-2 lg:grid-cols-3 lg:grid-cols-6">
                <StatCard label="quizzes" :value="quizStats.quizzes" />
                <StatCard label="plays" :value="quizStats.plays" />
                <StatCard label="likes" :value="quizStats.likes" />
                <StatCard label="dislikes" :value="quizStats.dislikes" />
                <StatCard label="comments" :value="quizStats.comments" />
                <StatCard
                    :label="'stars out of ' + $formatNumber(quizStats.ratings) + (1 === quizStats.ratings ? ' rating' : ' ratings')"
                    :value="quizStats.avg_rating" />
            </div>
        </div>
        <div class="flex gap-2 items-center border-t-4 border-blue-800 pt-4">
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
                            <router-link v-if="'draft' !== userQuiz.status"
                                :to="`/contributions/quiz/${userQuiz.display_id}`"
                                class="font-semibold hover:underline">{{ userQuiz.title }}</router-link>
                            <p v-else>{{ userQuiz.title }}</p>
                            <p class="text-xs text-gray-500">{{ userQuiz.type.toUpperCase().replace(/_/g, ' ') }}</p>
                            <p v-if="userQuiz.private" class="text-xs text-red-500 font-semibold">
                                PRIVATE
                            </p>
                        </td>
                        <td class="p-3">
                            <p :class="$getStatusClass(userQuiz.status)">
                                {{ userQuiz.status.toUpperCase() }}
                            </p>
                        </td>
                        <td class="p-3 align-middle">
                            <div class="flex justify-end items-center gap-3">
                                <router-link v-if="'draft' !== userQuiz.status"
                                    :to="`/contributions/quiz/${userQuiz.display_id}`">
                                    <Eye class="w-6 h-6" />
                                </router-link>
                                <router-link :to="`/quiz/edit/${userQuiz.display_id}`">
                                    <Pencil class="w-6 h-6" />
                                </router-link>
                            </div>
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
                                :to="`/blog/${userBlog.display_id}/${$createSlug(userBlog.title)}`"
                                class="font-semibold hover:underline">{{
                                    userBlog.title }}</router-link>
                            <p v-else>{{ userBlog.title }}</p>
                        </td>
                        <td class="p-3">
                            <p :class="$getStatusClass(userBlog.status)">
                                {{ userBlog.status.toUpperCase() }}
                            </p>
                        </td>
                        <td class="p-3 align-middle">
                            <div class="flex justify-end items-center gap-3">
                                <router-link v-if="'published' === userBlog.status"
                                    :to="`/blog/${userBlog.display_id}/${$createSlug(userBlog.title)}`">
                                    <Eye class="w-6 h-6" />
                                </router-link>
                                <router-link :to="`/blog/edit/${userBlog.display_id}`">
                                    <Pencil class="w-6 h-6" />
                                </router-link>
                                <Trash class="w-6 h-6 cursor-pointer" @click="setupDeletion(userBlog)" />
                            </div>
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