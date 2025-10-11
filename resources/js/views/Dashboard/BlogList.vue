<script setup>
import { ref, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import Pagination from '../../components/Pagination.vue';
import Loader from '../../components/Loader.vue';
import Eye from '../../components/icons/Eye.vue';
import Pencil from '../../components/icons/Pencil.vue';
import Trash from '../../components/icons/Trash.vue';
import FlashMessage from '../../components/FlashMessage.vue';
import DeletionModal from '../../components/DeletionModal.vue';

const route = useRoute();
const router = useRouter();

const appBlogs = ref({
    data: [],
    current_page: 1,
    last_page: 1
});

const isLoading = ref(true);
const deletionItem = ref({});
const deletionItemType = ref();
const showDeletionModal = ref(false);
const deletionSuccess = ref('');

const fetchBlogs = async (page = 1) => {
    isLoading.value = true;
    try {
        const response = await axios.get('/dashboard/blogs', {
            params: { page }
        });
        appBlogs.value = response.data;
    } catch (error) {
        console.error('Error fetching blogs: ', error);
    } finally {
        isLoading.value = false;
    }
}

const handlePageChange = (page) => {
    router.push({ path: '/dashboard/blogs', query: { page } });
};

const setupDeletion = (type, item) => {
    showDeletionModal.value = true;
    deletionItem.value = item;
    deletionItemType.value = type;
}

const deleteItem = async (id, type) => {
    const response = await axios.delete(`${type}s/${id}`);
    if (response.status === 200 && response.data.message) {
        deletionSuccess.value = response.data.message;
        showDeletionModal.value = false;
        isLoading.value = true;
        fetchBlogs();
        setTimeout(() => {
            deletionSuccess.value = null;
        }, 2000);
    }
}

onMounted(() => {
    const page = parseInt(route.query.page) || 1;
    fetchBlogs(page);
});

watch(() => route.query.page, (newPage) => {
    fetchBlogs(parseInt(newPage) || 1);
});
</script>

<template>
    <div class="mx-auto">
        <div class="mb-5">
            <FlashMessage v-if="deletionSuccess" type="success" mode="popup" :content="deletionSuccess" />
            <DeletionModal v-model:display="showDeletionModal" :type="deletionItemType" :item="deletionItem"
                @delete-item="deleteItem" />
            <h1 class="text-3xl mb-5">Blogs</h1>
            <Loader v-if="isLoading" />
            <div v-else class="overflow-x-auto">
                <table class="w-full text-left text-md border border-black my-5">
                    <thead class="text-gray-700 bg-gray-200">
                        <tr>
                            <th class="p-3">Title</th>
                            <th class="p-3">Date</th>
                            <th class="p-3" colspan="2">Status</th>
                        </tr>
                    </thead>
                    <tbody class="p-3">
                        <tr v-for="(appBlog, key) in appBlogs.data" :key="key" class="odd:bg-white even:bg-gray-100">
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
                        <tr v-if="!appBlogs.data.length">
                            <td class="p-3 text-center" colspan="4">No blogs created yet</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
        <Pagination v-if="!isLoading" :currentPage="appBlogs.current_page" :lastPage="appBlogs.last_page"
            @page-change="handlePageChange" />
    </div>
</template>