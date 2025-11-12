<script setup>
import { ref, reactive, onMounted } from 'vue';

import Loader from '../../components/Loader.vue';
import FlashMessage from '../../components/FlashMessage.vue';

const userDetails = ref([]);
const preferences = ref([]);
const categories = ref([]);
const alert = reactive({
    type: '',
    content: ''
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
        <section class="lg:flex hidden md-block">
            <div class="lg:w-3/4 border-black mb-5 sm:pr-5 mt-5">
                <div class="flex shadow-lg">
                    <div
                        class="flex flex-col border-l-2 border-t-2 border-b-2 w-1/3 bg-gray-100 rounded-md rounded-r-none">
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
                    <div class="w-2/3 py-2 px-5 border-r-2 border-t-2 border-b-2 rounded-md rounded-l-none bg-white">
                        <FlashMessage v-if="alert.type && alert.content" :type="alert.type" :content="alert.content" />
                        <router-view :userDetails="userDetails" :preferences="preferences" :categories="categories"
                            @settings-saved="handleSettingsSaved" />
                    </div>
                </div>
            </div>
            <aside class="lg:w-1/4">
                <div class="bg-blue-50 border-2 border-blue-800 p-3 mt-5 rounded-md">
                    <h1 class="text-xl font-semibold">Difficulty levels - multiple options</h1>
                    <div>
                        <div class="mt-3 border-t-2 border-blue-800 py-2">
                            <div class="flex flex-row justify-between">
                                <p class="font-bold">Level 1</p>
                                <div class="bg-blue-300 p-3 rounded-md"></div>
                            </div>
                            <dl class="font-normal">
                                <dd>- Question skip option available</dd>
                                <dd>- Wrong answers will not end the quiz</dd>
                            </dl>
                        </div>
                        <div class="mt-3 border-t-2 border-blue-800 py-2">
                            <div class="flex flex-row justify-between">
                                <p class="font-bold">Level 2</p>
                                <div class="bg-blue-500 p-3 rounded-md"></div>
                            </div>
                            <dl class="font-normal">
                                <dd>- Question skip option not available</dd>
                                <dd>- Wrong answers will not end the quiz</dd>
                            </dl>
                        </div>
                        <div class="mt-3 border-t-2 border-blue-800 py-2">
                            <div class="flex flex-row justify-between">
                                <p class="font-bold">Level 3</p>
                                <div class="bg-blue-700 p-3 rounded-md"></div>
                            </div>
                            <dl class="font-normal">
                                <dd>- Question skip option available</dd>
                                <dd>- Wrong answers will instantly end the quiz</dd>
                            </dl>
                        </div>
                        <div class="mt-3 border-t-2 border-blue-800 py-2">
                            <div class="flex flex-row justify-between">
                                <p class="font-bold">Level 4</p>
                                <div class="bg-blue-900 p-3 rounded-md"></div>
                            </div>
                            <dl class="font-normal">
                                <dd>- Question skip option not available</dd>
                                <dd>- Wrong answers will instantly end the quiz</dd>
                            </dl>
                        </div>
                    </div>
                </div>
                <div class="bg-blue-50 border-2 border-blue-800 p-3 mt-5 rounded-md">
                    <h1 class="text-xl font-semibold">Difficulty levels - guess and type</h1>
                    <div>
                        <div class="mt-3 border-t-2 border-blue-800 py-2">
                            <div class="flex flex-row justify-between">
                                <p class="font-bold">Level 1</p>
                                <div class="bg-blue-300 p-3 rounded-md"></div>
                            </div>
                            <dl class="font-normal">
                                <dd>- Wild guess option</dd>
                            </dl>
                        </div>
                        <div class="mt-3 border-t-2 border-blue-800 py-2">
                            <div class="flex flex-row justify-between">
                                <p class="font-bold">Level 2</p>
                                <div class="bg-blue-500 p-3 rounded-md"></div>
                            </div>
                            <dl class="font-normal">
                                <dd>- Hint skip option available</dd>
                            </dl>
                        </div>

                        <div class="mt-3 border-t-2 border-blue-800 py-2">
                            <div class="flex flex-row justify-between">
                                <p class="font-bold">Level 3</p>
                                <div class="bg-blue-700 p-3 rounded-md"></div>
                            </div>
                            <dl class="font-normal">
                                <dd>- Need to follow the order strictly</dd>
                            </dl>
                        </div>

                        <div class="mt-3 border-t-2 border-blue-800 py-2">
                            <div class="flex flex-row justify-between">
                                <p class="font-bold">Level 4</p>
                                <div class="bg-blue-900 p-3 rounded-md"></div>
                            </div>
                            <dl class="font-normal">
                                <dd>- Need to enter correct answer</dd>
                            </dl>
                        </div>
                    </div>
                </div>
            </aside>
        </section>

        <section class="lg:hidden mt-5">
            <div class="flex shadow-lg rounded-md">
                <div class="flex flex-row w-full bg-gray-100 rounded-md">
                    <router-link to="/my-profile/edit/basic" active-class="bg-white" class="flex-1">
                        <h1 class="p-3 text-lg font-semibold">Basic details</h1>
                    </router-link>
                    <router-link to="/my-profile/edit/preferences" active-class="bg-white" class="flex-1">
                        <h1 class="p-3 text-lg font-semibold">Preferences</h1>
                    </router-link>
                    <router-link to="/my-profile/edit/password" active-class="bg-white" class="flex-1">
                        <h1 class="p-3 text-lg font-semibold">Password</h1>
                    </router-link>
                </div>
            </div>
            <div class="my-6">
                <FlashMessage v-if="alert.type && alert.content" :type="alert.type" :content="alert.content" />
                <router-view :userDetails="userDetails" :preferences="preferences" :categories="categories"
                    @settings-saved="handleSettingsSaved" />
            </div>
            <div class="bg-blue-50 border-2 border-blue-800 p-3 mt-5 rounded-md">
                <h1 class="text-xl font-semibold">Difficulty levels - multiple options</h1>
                <div>
                    <div class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 1</p>
                            <div class="bg-blue-300 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Question skip option available</dd>
                            <dd>- Wrong answers will not end the quiz</dd>
                        </dl>
                    </div>
                    <div class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 2</p>
                            <div class="bg-blue-500 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Question skip option not available</dd>
                            <dd>- Wrong answers will not end the quiz</dd>
                        </dl>
                    </div>
                    <div class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 3</p>
                            <div class="bg-blue-700 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Question skip option available</dd>
                            <dd>- Wrong answers will instantly end the quiz</dd>
                        </dl>
                    </div>
                    <div class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 4</p>
                            <div class="bg-blue-900 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Question skip option not available</dd>
                            <dd>- Wrong answers will instantly end the quiz</dd>
                        </dl>
                    </div>
                </div>
            </div>
            <div class="bg-blue-50 border-2 border-blue-800 p-3 mt-5 rounded-md">
                <h1 class="text-xl font-semibold">Difficulty levels - guess and type</h1>
                <div>
                    <div class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 1</p>
                            <div class="bg-blue-300 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Wild guess option</dd>
                        </dl>
                    </div>
                    <div class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 2</p>
                            <div class="bg-blue-500 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Hint skip option available</dd>
                        </dl>
                    </div>

                    <div class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 3</p>
                            <div class="bg-blue-700 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Need to follow the order strictly</dd>
                        </dl>
                    </div>

                    <div class="mt-3 border-t-2 border-blue-800 py-2">
                        <div class="flex flex-row justify-between">
                            <p class="font-bold">Level 4</p>
                            <div class="bg-blue-900 p-3 rounded-md"></div>
                        </div>
                        <dl class="font-normal">
                            <dd>- Need to enter correct answer</dd>
                        </dl>
                    </div>
                </div>
            </div>
        </section>
    </div>
</template>