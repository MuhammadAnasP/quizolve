<script setup>
import { ref, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import Pagination from '../../components/Pagination.vue';
import Loader from '../../components/Loader.vue';
import Trash from '../../components/icons/Trash.vue';
import FlashMessage from '../../components/FlashMessage.vue';
import DeletionModal from '../../components/DeletionModal.vue';
import Pencil from '../../components/icons/Pencil.vue';
import Eye from '../../components/icons/Eye.vue';

const route = useRoute();
const router = useRouter();

const appUsers = ref({
    data: [],
    current_page: 1,
    last_page: 1
});

const isLoading = ref(true);
const deletionItem = ref({});
const showDeletionModal = ref(false);
const deletionSuccess = ref('');

const fetchUsers = async (page = 1) => {
    isLoading.value = true;
    try {
        const response = await axios.get('/dashboard/users', {
            params: { page }
        });
        appUsers.value = response.data;
    } catch (error) {
        console.error('Error fetching users: ', error);
    } finally {
        isLoading.value = false;
    }
}

const handlePageChange = (page) => {
    router.push({ path: '/dashboard/user', query: { page } });
};

const setupDeletion = (type, item) => {
    showDeletionModal.value = true;
    deletionItem.value = item;
}

const deleteItem = async (id) => {
    const response = await axios.delete(`dashboard/users/${id}`);
    if (response.status === 200 && response.data.message) {
        deletionSuccess.value = response.data.message;
        showDeletionModal.value = false;
        isLoading.value = true;
        fetchUsers();
        setTimeout(() => {
            deletionSuccess.value = null;
        }, 2000);
    }
}

onMounted(() => {
    const page = parseInt(route.query.page) || 1;
    fetchUsers(page);
});

watch(() => route.query.page, (newPage) => {
    fetchUsers(parseInt(newPage) || 1);
});
</script>

<template>
    <div class="mx-auto">
        <div class="mb-5">
            <FlashMessage v-if="deletionSuccess" type="success" mode="popup" :content="deletionSuccess" />
            <DeletionModal v-model:display="showDeletionModal" type="user" :item="deletionItem"
                @delete-item="deleteItem" />
            <h1 class="text-3xl mb-5">Users</h1>
            <Loader v-if="isLoading" />
            <div v-else class="overflow-x-auto">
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
                        <tr v-for="(appUser, key) in appUsers.data" :key="key" class="odd:bg-white even:bg-gray-100">
                            <td class="p-3">
                                <img v-if="appUser.user_detail" width="40" :src="appUser.user_detail.image"
                                    alt="user_image" class="rounded-full">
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
                        <tr v-if="!isLoading && !appUsers.data.length">
                            <td class="p-3 text-center" colspan="4">No users registered yet</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
        <Pagination v-if="!isLoading" :currentPage="appUsers.current_page" :lastPage="appUsers.last_page"
            @page-change="handlePageChange" />
    </div>
</template>
