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

const contributedBlogs = ref({
    data: [],
    current_page: 1,
    last_page: 1
});

const isLoading = ref(true);
const deletionItem = ref({});
const showDeletionModal = ref(false);
const deletionSuccess = ref('');

const fetchBlogs = async (page = 1) => {
    isLoading.value = true;
    try {
        const response = await axios.get('/contributions/blogs', {
            params: { page }
        });
        contributedBlogs.value = response.data;
    } catch (error) {
        console.error('Error fetching contributed blogs: ', error);
    } finally {
        isLoading.value = false;
    }
}

const handlePageChange = (page) => {
    router.push({ path: '/contributions/blog', query: { page } });
};

const setupDeletion = (item) => {
    showDeletionModal.value = true;
    deletionItem.value = item;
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
            <DeletionModal v-model:display="showDeletionModal" type="blog" :item="deletionItem"
                @delete-item="deleteItem" />
            <h1 class="text-3xl mb-5">Contributed blogs</h1>
            <Loader v-if="isLoading" />
            <div v-else class="overflow-x-auto">
                <table class="w-full text-left text-md border border-black my-5">
                    <thead class="text-gray-700 bg-gray-200">
                        <tr>
                            <th class="p-3">Title</th>
                            <th class="p-3" colspan="2">Status</th>
                        </tr>
                    </thead>
                    <tbody class="p-3">
                        <tr v-for="(userBlog, key) in contributedBlogs.data" :key="key"
                            class="odd:bg-white even:bg-gray-100">
                            <td class="p-3">
                                <router-link v-if="'published' === userBlog.status"
                                    :to="`/blog/${userBlog.display_id}/` + $createSlug(userBlog.title)"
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
                                        :to="`/blog/${userBlog.display_id}/` + $createSlug(userBlog.title)">
                                        <Eye class="w-6 h-6" />
                                    </router-link>
                                    <router-link :to="`/blog/edit/${userBlog.display_id}`">
                                        <Pencil class="w-6 h-6" />
                                    </router-link>
                                    <Trash class="w-6 h-6 cursor-pointer" @click="setupDeletion(userBlog)" />
                                </div>
                            </td>
                        </tr>
                        <tr v-if="!isLoading && !contributedBlogs.data.length">
                            <td class="p-3 text-center" colspan="4">You haven't created any blogs yet</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
        <Pagination v-if="!isLoading" :currentPage="contributedBlogs.current_page"
            :lastPage="contributedBlogs.last_page" @page-change="handlePageChange" />
    </div>
</template>
