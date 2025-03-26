<script setup>
import { ref, reactive, onMounted } from 'vue';

import Loader from '../../components/Loader.vue';
import FlashMessage from '../../components/FlashMessage.vue';

const userDetails = ref([]);
const preferences = ref([]);
const categories = ref([]);
const alert = reactive({
    type : '',
    content : ''
});
const isLoading = ref(true);

const loadSettingsData = async () => {
    try {
        const response = await axios.get('/settings');

        userDetails.value = response.data.user_details;
        preferences.value = response.data.preferences;
        categories.value = response.data.categories;
        isLoading.value = false;
    } catch (error) {
        console.error('Error fetching user details: ', error);
    }
}

const handleSettingsSaved = (alertType, alertContent) => {
    loadSettingsData();

    alert.type = alertType;
    alert.content = alertContent;
    window.scrollTo({ top: 0, behavior: 'smooth' });
    setTimeout(() => {
        alert.type = '';
        alert.content = '';
    }, 2000);
}

onMounted(async () => {
    loadSettingsData();
});
</script>

<template>
    <h1 class="text-3xl">Settings</h1>
    <Loader v-if="isLoading" />
    <div v-else>
        <section class="md:flex hidden md-block">
            <div class="md:w-3/4 border-black mb-5 sm:pr-5 mt-5">
                <div class="flex shadow-lg">
                    <div class="flex flex-col border-l-2 border-t-2 border-b-2 w-1/3 bg-gray-100">
                        <router-link to="/my-profile/edit/basic" active-class="bg-white">
                            <h1 class="p-3 text-lg font-semibold">Basic details</h1>
                        </router-link>
                        <router-link to="/my-profile/edit/preferences" active-class="bg-white">
                            <h1 class="p-3 text-lg font-semibold border-t-2">Preferences</h1>
                        </router-link>
                        <router-link to="/my-profile/edit/password" active-class="bg-white">
                            <h1 class="p-3 text-lg font-semibold border-t-2">Password</h1>
                        </router-link>
                    </div>
                    <div class="w-2/3 py-2 px-5 border-r-2 border-t-2 border-b-2 ">
                        <FlashMessage v-if="alert.type && alert.content" :type="alert.type" :content="alert.content" />
                        <router-view :userDetails="userDetails" :preferences="preferences" :categories="categories" @settings-saved="handleSettingsSaved" />
                    </div>
                </div>
            </div>
            <div class="md:w-1/4">
                <!-- <x-quiz-quick-list heading="Latest quizzes" :quizzes="$latest_quizzes" /> -->
            </div>
        </section>

        <section class="md:hidden mt-5">
            <div class="flex shadow-lg">
                <div class="flex flex-row w-full bg-gray-100">
                    <router-link to="/my-profile/edit/basic" active-class="bg-white">
                        <h1 class="p-3 text-lg font-semibold">Basic details</h1>
                    </router-link>
                    <router-link to="/my-profile/edit/preferences" active-class="bg-white">
                        <h1 class="p-3 text-lg font-semibold">Preferences</h1>
                    </router-link>
                    <router-link to="/my-profile/edit/password" active-class="bg-white">
                        <h1 class="p-3 text-lg font-semibold">Password</h1>
                    </router-link>
                </div>
            </div>
            <div class="my-6">
                <FlashMessage v-if="alert.type && alert.content" :type="alert.type" :content="alert.content" />
                <router-view :userDetails="userDetails" :preferences="preferences" :categories="categories" @settings-saved="handleSettingsSaved" />
            </div>
            <!-- <x-quiz-quick-list heading="Latest quizzes" :quizzes="$latest_quizzes" /> -->
        </section>
    </div>
</template>