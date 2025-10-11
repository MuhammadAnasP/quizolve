<script setup>
import { ref, onMounted, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import Pagination from '../../components/Pagination.vue';
import Loader from '../../components/Loader.vue';
import Trash from '../../components/icons/Trash.vue';
import FlashMessage from '../../components/FlashMessage.vue';
import DeletionModal from '../../components/DeletionModal.vue';

const route = useRoute();
const router = useRouter();

const appContacts = ref({
    data: [],
    current_page: 1,
    last_page: 1
});

const isLoading = ref(true);
const deletionItem = ref({});
const showDeletionModal = ref(false);
const deletionSuccess = ref('');

const fetchContacts = async (page = 1) => {
    isLoading.value = true;
    try {
        const response = await axios.get('/dashboard/contacts', {
            params: { page }
        });
        appContacts.value = response.data;
    } catch (error) {
        console.error('Error fetching contacts: ', error);
    } finally {
        isLoading.value = false;
    }
}

const handlePageChange = (page) => {
    router.push({ path: '/dashboard/contact', query: { page } });
};

const setupDeletion = (item) => {
    showDeletionModal.value = true;
    deletionItem.value = item;
}

const deleteItem = async (id) => {
    const response = await axios.delete(`dashboard/contacts/${id}`);
    if (response.status === 200 && response.data.message) {
        deletionSuccess.value = response.data.message;
        showDeletionModal.value = false;
        isLoading.value = true;
        fetchContacts();
        setTimeout(() => {
            deletionSuccess.value = null;
        }, 2000);
    }
}

onMounted(() => {
    const page = parseInt(route.query.page) || 1;
    fetchContacts(page);
});

watch(() => route.query.page, (newPage) => {
    fetchContacts(parseInt(newPage) || 1);
});
</script>

<template>
    <div class="mx-auto">
        <div class="mb-5">
            <FlashMessage v-if="deletionSuccess" type="success" mode="popup" :content="deletionSuccess" />
            <DeletionModal v-model:display="showDeletionModal" type="contact" :item="deletionItem"
                @delete-item="deleteItem" />
            <h1 class="text-3xl mb-5">Contacts</h1>
            <Loader v-if="isLoading" />
            <div v-else class="overflow-x-auto">
                <table class="w-full text-left text-md border border-black my-5">
                    <thead class="text-gray-700 bg-gray-200">
                        <tr>
                            <th class="p-3">Name</th>
                            <th class="p-3">Email</th>
                            <th class="p-3" colspan="2">Message</th>
                        </tr>
                    </thead>
                    <tbody class="p-3">
                        <tr v-for="(appContact, key) in appContacts.data" :key="key"
                            class="odd:bg-white even:bg-gray-100">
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
                                    <Trash class="w-6 h-6 cursor-pointer" @click="setupDeletion(appContact)" />
                                </div>
                            </td>
                        </tr>
                        <tr v-if="!isLoading && !appContacts.data.length">
                            <td class="p-3 text-center" colspan="4">No contact enquries received yet</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
        <Pagination v-if="!isLoading" :currentPage="appContacts.current_page" :lastPage="appContacts.last_page"
            @page-change="handlePageChange" />
    </div>
</template>
