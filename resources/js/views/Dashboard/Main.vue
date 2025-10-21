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
import Star from '../../components/icons/Star.vue';
import Play from '../../components/icons/Play.vue';

const quizStats = ref([]);
const appQuizzes = ref([]);
const appFeaturedQuizzes = ref([]);
const appUsers = ref([]);
const appBlogs = ref([]);
const appContacts = ref([]);

const deletionItem = ref({});
const deletionItemType = ref();
const isLoading = ref(true);
const showDeletionModal = ref(false);
const deletionSuccess = ref('');

const loadDashboardData = async () => {
    try {
        const { data } = await axios.get('/dashboard');
        const { quiz_stats, quizzes, featured, users, blogs, contacts } = data;

        quizStats.value = quiz_stats;
        appQuizzes.value = quizzes;
        appFeaturedQuizzes.value = featured;
        appUsers.value = users;
        appBlogs.value = blogs;
        appContacts.value = contacts;

        isLoading.value = false;
    } catch (error) {
        console.error('Error fetching dashboard data: ', error);
    }
}

const setupDeletion = (type, item) => {
    showDeletionModal.value = true;
    deletionItem.value = item;
    deletionItemType.value = type;
}

const deleteItem = async (id, type) => {
    let endPoint = '';
    switch (type) {
        case 'blog':
            endPoint = 'blogs';
            break;
        case 'contact':
        case 'user':
            endPoint = 'dashboard/' + type + 's';
            break;
        default:
            endPoint = type + 's';
    }
    const response = await axios.delete(`${endPoint}/${id}`);
    if (response.status === 200 && response.data.message) {
        deletionSuccess.value = response.data.message;
        showDeletionModal.value = false;
        isLoading.value = true;
        loadDashboardData();
        setTimeout(() => {
            deletionSuccess.value = null;
        }, 2000);
    }
}

onMounted(async () => {
    loadDashboardData();
});
</script>

<template>
    <FlashMessage v-if="deletionSuccess" type="success" mode="popup" :content="deletionSuccess" />
    <DeletionModal v-model:display="showDeletionModal" :type="deletionItemType" :item="deletionItem"
        @delete-item="deleteItem" />
    <h1 class="text-3xl">Dashboard</h1>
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
                <StatCard label="new quizzes" :value="quizStats.new_quizzes" />
                <StatCard label="recent plays" :value="quizStats.recent_plays" />
                <StatCard label="featured" :value="quizStats.featured" />
                <StatCard label="users" :value="quizStats.users" />
                <StatCard label="blogs" :value="quizStats.blogs" />
                <StatCard label="contacts" :value="quizStats.contacts" />
            </div>
        </div>
        <div class="flex gap-2 items-center border-t-4 border-blue-800 pt-5">
            <h1 class="text-2xl font-semibold flex-1">Quizzes</h1>
            <router-link v-if="appQuizzes.length" to="/dashboard/quiz">
                <ButtonPrimary>View all</ButtonPrimary>
            </router-link>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full text-left text-md border border-black my-5">
                <thead class="text-gray-700 bg-gray-200">
                    <tr>
                        <th class="p-3">Title</th>
                        <th class="p-3">Details</th>
                        <th class="p-3">
                            <Star class="w-5 h-5" />
                        </th>
                        <th class="p-3">Date</th>
                        <th class="p-3" colspan="2">Status</th>
                    </tr>
                </thead>
                <tbody class="p-3">
                    <tr v-for="(appQuiz, key) in appQuizzes" :key="key" class="odd:bg-white even:bg-gray-100">
                        <td class="p-3">
                            <router-link v-if="'draft' !== appQuiz.status"
                                :to="`/dashboard/quiz/${appQuiz.display_id}`">
                                {{ appQuiz.title }}
                            </router-link>
                            <p v-else>{{ appQuiz.title }}</p>
                            <p v-if="appQuiz.user" class="text-md font-semibold text-blue-800 hover:underline">
                                [ <router-link
                                    :to="'/profile/' + appQuiz.user.display_id + '/' + $createSlug(appQuiz.user.username)">
                                    {{ appQuiz.user.username }}
                                </router-link> ]
                            </p>
                        </td>
                        <td class="p-3">
                            <p class="text-sm text-gray-500 font-semibold">
                                {{ appQuiz.type.toUpperCase().replace(/_/g, ' ') }}
                                [ {{ $formatTime(appQuiz.time) }} ]
                            </p>
                            <p v-if="appQuiz.private" class="text-sm text-red-500 font-semibold">
                                PRIVATE
                            </p>
                            <p v-else class="text-sm text-green-500 font-semibold">
                                PUBLIC
                            </p>
                            <p class="text-sm text-gray-500 font-semibold">[ {{ appQuiz.plays }} ]</p>
                        </td>
                        <td class="p-3">
                            <Star v-if="appQuiz.featured" class="w-5 h-5" />
                            <p v-else>---</p>
                        </td>
                        <td class="p-3">
                            {{ $formatDate(appQuiz.created_at) }}
                        </td>
                        <td class="p-3">
                            <p :class="$getStatusClass(appQuiz.status)">
                                {{ appQuiz.status.toUpperCase() }}
                            </p>
                        </td>
                        <td class="p-3 align-middle">
                            <div class="flex justify-end items-center gap-3">
                                <router-link v-if="'draft' !== appQuiz.status"
                                    :to="`/dashboard/quiz/${appQuiz.display_id}`">
                                    <Eye class="w-6 h-6" />
                                </router-link>
                                <router-link :to="`/quiz/edit/${appQuiz.display_id}`">
                                    <Pencil class="w-6 h-6" />
                                </router-link>
                                <router-link :to="`/quiz/play/${appQuiz.display_id}/${$createSlug(appQuiz.title)}`">
                                    <Play />
                                </router-link>
                            </div>
                        </td>
                    </tr>
                    <tr v-if="!appQuizzes.length">
                        <td class="p-3 text-center" colspan="6">No quizzes created yet</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="flex gap-2 items-center border-t-4 border-blue-800 pt-5">
            <h1 class="text-2xl font-semibold flex-1">Featured quizzes</h1>
            <router-link v-if="appFeaturedQuizzes.length" to="/dashboard/featured">
                <ButtonPrimary>View all</ButtonPrimary>
            </router-link>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full text-left text-md border border-black my-5">
                <thead class="text-gray-700 bg-gray-200">
                    <tr>
                        <th class="p-3">Title</th>
                        <th class="p-3">Details</th>
                        <th class="p-3">Date</th>
                        <th class="p-3" colspan="2">Status</th>
                    </tr>
                </thead>
                <tbody class="p-3">
                    <tr v-for="(appFeatured, key) in appFeaturedQuizzes" :key="key"
                        class="odd:bg-white even:bg-gray-100">
                        <td class="p-3">
                            <router-link v-if="'published' === appFeatured.status"
                                :to="`/dashboard/quiz/${appFeatured.display_id}`">{{ appFeatured.title }}</router-link>
                            <p v-else>{{ appFeatured.title }}</p>
                            <p v-if="appFeatured.user" class="text-md font-semibold text-blue-800 hover:underline">
                                [ <router-link
                                    :to="'/profile/' + appFeatured.user.display_id + '/' + $createSlug(appFeatured.user.username)">
                                    {{ appFeatured.user.username }}
                                </router-link> ]
                            </p>
                        </td>
                        <td class="p-3">
                            <p class="text-sm text-gray-500 font-semibold">
                                {{ appFeatured.type.toUpperCase().replace(/_/g, ' ') }}
                                [ {{ $formatTime(appFeatured.time) }} ]
                            </p>
                            <p v-if="appFeatured.private" class="text-sm text-red-500 font-semibold">
                                PRIVATE
                            </p>
                            <p v-else class="text-sm text-green-500 font-semibold">
                                PUBLIC
                            </p>
                            <p class="text-sm text-gray-500 font-semibold">[ {{ appFeatured.plays }} ]</p>
                        </td>
                        <td class="p-3">
                            {{ $formatDate(appFeatured.created_at) }}
                        </td>
                        <td class="p-3">
                            <p :class="$getStatusClass(appFeatured.status)">
                                {{ appFeatured.status.toUpperCase() }}
                            </p>
                        </td>
                        <td class="p-3 align-middle">
                            <div class="flex justify-end items-center gap-3">
                                <router-link v-if="'published' === appFeatured.status"
                                    :to="`/dashboard/quiz/${appFeatured.display_id}`">
                                    <Eye class="w-6 h-6" />
                                </router-link>
                                <router-link :to="`/quiz/edit/${appFeatured.display_id}`">
                                    <Pencil class="w-6 h-6" />
                                </router-link>
                                <router-link
                                    :to="`/quiz/play/${appFeatured.display_id}/${$createSlug(appFeatured.title)}`">
                                    <Play />
                                </router-link>
                            </div>
                        </td>
                    </tr>
                    <tr v-if="!appFeaturedQuizzes.length">
                        <td class="p-3 text-center" colspan="5">No quizzes marked as featured</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="flex gap-2 items-center border-t-4 border-blue-800 pt-5">
            <h1 class="text-2xl font-semibold flex-1">Users</h1>
            <router-link v-if="appUsers.length" to="/dashboard/user">
                <ButtonPrimary>View all</ButtonPrimary>
            </router-link>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full text-left text-md border border-black my-5">
                <thead class="text-gray-700 bg-gray-200">
                    <tr>
                        <th class="p-3">Image</th>
                        <th class="p-3">Username</th>
                        <th class="p-3">Details</th>
                        <th class="p-3">Points</th>
                        <th class="p-3">Date</th>
                        <th class="p-3" colspan="2">Status</th>
                    </tr>
                </thead>
                <tbody class="p-3">
                    <tr v-for="(appUser, key) in appUsers" :key="key" class="odd:bg-white even:bg-gray-100">
                        <td class="p-3">
                            <img v-if="appUser.user_detail" width="40" :src="appUser.user_detail.image" alt="user_image"
                                class="rounded-full">
                            <p v-else>---</p>
                        </td>
                        <td class="p-3">
                            <router-link v-if="appUser.user_detail"
                                :to="'/profile/' + appUser.display_id + '/' + $createSlug(appUser.username)">
                                {{ appUser.username }}
                            </router-link>
                            <p v-else>{{ appUser.username }}</p>
                        </td>
                        <td class="p-3">
                            <div v-if="appUser.user_detail" class="text-sm">
                                <p>
                                    {{ 'male' === appUser.user_detail.gender ? 'M' : 'F' }}
                                    {{ appUser.user_detail.dob_year }}
                                </p>
                                <p>
                                    {{ appUser.user_detail.city }},
                                    {{ appUser.user_detail.country }}
                                </p>
                            </div>
                            <p v-else>---</p>
                        </td>
                        <td class="p-3">
                            <div v-if="appUser.user_detail" class="text-sm">
                                <label>P : <strong>{{ appUser.user_detail.points }}</strong></label><br />
                                <label>L : <strong>{{ appUser.user_detail.level }}</strong></label><br />
                                <label>A : <strong>{{ appUser.user_detail.activity_points }}</strong></label><br />
                                <label>G : <strong>{{ appUser.user_detail.grade }}</strong></label>
                            </div>
                            <p v-else>---</p>
                        </td>
                        <td class="p-3">
                            {{ $formatDate(appUser.created_at) }}
                        </td>
                        <td class="p-3">
                            <p v-if="appUser.user_detail" :class="$getStatusClass(appUser.user_detail.status)">
                                {{ appUser.user_detail.status.toUpperCase() }}
                            </p>
                            <p v-else :class="$getStatusClass('pending')">
                                PENDING
                            </p>
                        </td>
                        <td class="p-3 align-middle">
                            <div class="flex justify-end items-center gap-3">
                                <router-link v-if="appUser.user_detail"
                                    :to="'/profile/' + appUser.display_id + '/' + $createSlug(appUser.username)">
                                    <Eye class="w-6 h-6" />
                                </router-link>
                                <router-link :to="`/dashboard/user/edit/${appUser.display_id}`">
                                    <Pencil class="w-6 h-6" />
                                </router-link>
                                <Trash class="w-6 h-6 cursor-pointer" @click="setupDeletion('user', appUser)" />
                            </div>
                        </td>
                    </tr>
                    <tr v-if="!appUsers.length">
                        <td class="p-3 text-center" colspan="6">No users registered yet</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="flex gap-2 items-center border-t-4 border-blue-800 pt-5">
            <h1 class="text-2xl font-semibold flex-1">Blogs</h1>
            <router-link v-if="appBlogs.length" to="/dashboard/blog">
                <ButtonPrimary>View all</ButtonPrimary>
            </router-link>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full text-left text-md border border-black my-5">
                <thead class="text-gray-700 bg-gray-200">
                    <tr>
                        <th class="p-3">Title</th>
                        <th class="p-3">Date</th>
                        <th class="p-3" colspan="2">Status</th>
                    </tr>
                </thead>
                <tbody class="p-3">
                    <tr v-for="(appBlog, key) in appBlogs" :key="key" class="odd:bg-white even:bg-gray-100">
                        <td class="p-3">
                            <router-link v-if="'published' === appBlog.status"
                                :to="`/blog/${appBlog.display_id}/${$createSlug(appBlog.title)}`">
                                {{ appBlog.title }}
                            </router-link>
                            <p v-else>{{ appBlog.title }}</p>
                            <p v-if="appBlog.user" class="text-md font-semibold text-blue-800 hover:underline">
                                [ <router-link
                                    :to="'/profile/' + appBlog.user.display_id + '/' + $createSlug(appBlog.user.username)">
                                    {{ appBlog.user.username }}
                                </router-link> ]
                            </p>
                        </td>
                        <td class="p-3">
                            {{ $formatDate(appBlog.created_at) }}
                        </td>
                        <td class="p-3">
                            <p :class="$getStatusClass(appBlog.status)">
                                {{ appBlog.status.toUpperCase() }}
                            </p>
                        </td>
                        <td class="p-3 align-middle">
                            <div class="flex justify-end items-center gap-3">
                                <router-link v-if="'published' === appBlog.status"
                                    :to="`/blog/${appBlog.display_id}/${$createSlug(appBlog.title)}`">
                                    <Eye class="w-6 h-6" />
                                </router-link>
                                <router-link :to="`/blog/edit/${appBlog.display_id}`">
                                    <Pencil class="w-6 h-6" />
                                </router-link>
                                <Trash class="w-6 h-6 cursor-pointer" @click="setupDeletion('blog', appBlog)" />
                            </div>
                        </td>
                    </tr>
                    <tr v-if="!appBlogs.length">
                        <td class="p-3 text-center" colspan="4">No blogs created yet</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="flex gap-2 items-center border-t-4 border-blue-800 pt-5">
            <h1 class="text-2xl font-semibold flex-1">Contacts</h1>
            <router-link v-if="appContacts.length" to="/dashboard/contact">
                <ButtonPrimary>View all</ButtonPrimary>
            </router-link>
        </div>
        <div class="overflow-x-auto">
            <table class="w-full text-left text-md border border-black my-5">
                <thead class="text-gray-700 bg-gray-200">
                    <tr>
                        <th class="p-3">Name</th>
                        <th class="p-3">Email</th>
                        <th class="p-3" colspan="2">Message</th>
                    </tr>
                </thead>
                <tbody class="p-3">
                    <tr v-for="(appContact, key) in appContacts" :key="key" class="odd:bg-white even:bg-gray-100">
                        <td class="p-3">
                            {{ appContact.name }}
                            <p v-if="appContact.user" class="text-md font-semibold text-blue-800 hover:underline">
                                [ <router-link
                                    :to="'/profile/' + appContact.user.display_id + '/' + $createSlug(appContact.user.username)">
                                    {{ appContact.user.username }}
                                </router-link> ]
                            </p>
                        </td>
                        <td class="p-3">{{ appContact.email }}</td>
                        <td class="p-3">{{ appContact.message }}</td>
                        <td class="p-3 align-middle">
                            <div class="flex justify-end items-center gap-3">
                                <Trash class="w-6 h-6 cursor-pointer" @click="setupDeletion('contact', appContact)" />
                            </div>
                        </td>
                    </tr>
                    <tr v-if="!appContacts.length">
                        <td class="p-3 text-center" colspan="4">No contact enquries received yet</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</template>