<script setup>
import { ref, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import Pagination from '../../components/Pagination.vue';
import Loader from '../../components/Loader.vue';
import Eye from '../../components/icons/Eye.vue';
import Pencil from '../../components/icons/Pencil.vue';

const route = useRoute();
const router = useRouter();

const contributedBlogs = ref({
    data: [],
    current_page: 1,
    last_page: 1
});
const isLoading = ref(true);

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

const createSlug = (text) => {
    return text.toString().toLowerCase().trim().replace(/[^a-z0-9\s-]/g, '').replace(/\s+/g, '-').replace(/-+/g, '-');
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
            <h1 class="text-3xl mb-5">Contributed blogs</h1>
            <Loader v-if="isLoading" />
            <table v-else class="w-full text-left text-md border border-black my-5">
                <thead class="text-gray-700 bg-gray-200">
                    <tr>
                        <th class="p-3">Title</th>
                        <th class="p-3" colspan="2">Status</th>
                    </tr>
                </thead>
                <tbody class="p-3">
                    <tr v-for="(userBlog, key) in contributedBlogs.data" :key="key" class="odd:bg-white even:bg-gray-100">
                        <td class="p-3">
                            <router-link v-if="'published' === userBlog.status"
                                :to="`/blog/${userBlog.id}/` + createSlug(userBlog.title)">{{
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
                                :to="`/blog/${userBlog.id}/` + createSlug(userBlog.title)">
                                <Eye class="w-6 h-6" />
                            </router-link>
                            <router-link :to="`/blog/edit/${userBlog.id}`">
                                <Pencil class="w-6 h-6" />
                            </router-link>
                        </td>
                    </tr>
                    <tr v-if="!isLoading && !contributedBlogs.data.length">
                        <td class="p-3 text-center" colspan="4">You haven't created any blogs yet</td>
                    </tr>
                </tbody>
            </table>
        </div>
        <Pagination v-if="!isLoading" :currentPage="contributedBlogs.current_page" :lastPage="contributedBlogs.last_page"
            @page-change="handlePageChange" />
    </div>
</template>
