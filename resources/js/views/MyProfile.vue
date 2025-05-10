<script setup>
import { ref, onMounted } from 'vue';
import { getGrade } from '../utils/utils';
import { VueCropper } from 'vue-cropperjs';
import 'cropperjs/dist/cropper.css';

import Loader from '../components/Loader.vue';
import Pencil from '../components/icons/Pencil.vue';
import FileUpload from '../components/FileUpload.vue';

const userDetails = ref([]);
const isLoading = ref(true);

onMounted(async () => {
    try {
        const userResponse = await axios.get('/my_profile');
        userDetails.value = userResponse.data;
        isLoading.value = false;
    } catch (error) {
        console.error('Error fetching user details: ', error);
    }
});
</script>

<template>
    <Loader v-if="isLoading" />
    <div v-else class="bg-white rounded-lg shadow-lg flex flex-col lg:flex-row p-3">
        <div class="w-full lg:w-1/3 mb-6 lg:mb-0">
            <FileUpload type="profile" :imageName="userDetails.user_detail.image" />
        </div>
        <div class="w-full lg:w-2/3">
            <div class="flex justify-between items-center">
                <h2 class="text-2xl lg:text-3xl font-semibold mb-2">{{ userDetails.username }}</h2>
                <router-link to="/my-profile/edit/basic">
                    <Pencil class="w-6 h-6" />
                </router-link>
            </div>
            <p class="text-gray-600 mb-4">{{ userDetails.email }}</p>
            <div v-if="userDetails.user_detail"
                class="bg-gradient-to-b from-blue-100 to-blue-50 shadow-md rounded-sm p-3 flex justify-between items-center my-3">
                <h1 class="text-lg font-bold">LEVEL {{ userDetails.user_detail.level }}</h1>
                <h1 class="text-lg font-semibold">{{ getGrade(userDetails.user_detail.grade) }}</h1>
            </div>
            <p v-if="userDetails.user_detail" class="text-gray-600">
                {{ userDetails.user_detail.description ? userDetails.user_detail.description : '---' }}
            </p>
        </div>
    </div>
</template>