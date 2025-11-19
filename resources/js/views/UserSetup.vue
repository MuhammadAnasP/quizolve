<script setup>
import { ref, reactive, onMounted } from 'vue';
import { getYears, getCountries } from '../utils/utils';
import { useRouter } from 'vue-router';
import { useAuthStore } from '../store/authStore';
import { useMessageStore } from '../store/messageStore';

import InputField from '../components/InputField.vue';
import SelectField from '../components/SelectField.vue';
import RadioField from '../components/RadioField.vue';
import ButtonPrimary from '../components/ButtonPrimary.vue';
import Loader from '../components/Loader.vue';
import ButtonLoader from '../components/ButtonLoader.vue';
import TypeWriter from '../components/TypeWriter.vue';
import Logo from '../components/icons/Logo.vue';

const router = useRouter();
const authStore = useAuthStore();
const messageStore = useMessageStore();

const userDetails = reactive({
    gender: 'male',
    dob_year: '',
    city: '',
    country: '',
    categories: []
});

const categories = ref([]);
const isLoading = ref(true);
const isButtonLoading = ref(false);
const errors = ref({});

const validateForm = () => {
    errors.value = {};

    if (!userDetails.gender) {
        errors.value.gender = ['Gender is required.'];
    }

    if (!userDetails.dob_year) {
        errors.value.dob_year = ['Year of birth is required.'];
    }

    if (!userDetails.city) {
        errors.value.city = ['City is required.'];
    }

    if (!userDetails.country) {
        errors.value.country = ['Country is required.'];
    }

    if (!userDetails.categories || userDetails.categories.length === 0) {
        errors.value.categories = ['Select at least one category.'];
    }

    return Object.keys(errors.value).length === 0;
};

const doSave = async () => {
    if (!validateForm()) return;

    isButtonLoading.value = true;
    try {
        const response = await axios.post('/user-setup', userDetails);
        if (response.status === 200) {
            authStore.updateUserData('registration_completed', true);
            authStore.updateUserData('user_image', response.data.image);
            messageStore.setMessage('Registered successfully');
            messageStore.setType('success');
            router.push('/');
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors;
        } else {
            console.error('User setup failed: ', error);
        }
    }
    isButtonLoading.value = false;
};

onMounted(async () => {
    try {
        const categoryResponse = await axios.get('/categories');
        categories.value = categoryResponse.data;
    } catch (error) {
        console.error('Error fetching categories: ', error);
    }
    isLoading.value = false;
});
</script>

<template>
    <Loader v-if="isLoading" />
    <section v-else class="-m-5 lg:-m-6">
        <div class="relative flex overflow-hidden">
            <div class="w-full">
                <div class="flex items-stretch min-h-screen w-full">
                    <div class="flex flex-col w-full lg:w-6/12 px-3 lg:px-0">
                        <div
                            class="relative my-10 mx-auto shadow-lg p-6 border border-gray-200 max-w-md lg:max-w-lg xl:max-w-xl w-full rounded-md">
                            <div class="p-1 pb-0">
                                <h1 class="text-3xl mb-5">User details</h1>
                            </div>
                            <div class="flex-auto p-1">
                                <form @submit.prevent="doSave">
                                    <RadioField label="Gender" :options="{ male: 'Male', female: 'Female' }"
                                        v-model="userDetails.gender" :errors="errors.gender" />

                                    <SelectField label="Year of birth" :options="getYears()"
                                        v-model="userDetails.dob_year" :errors="errors.dob_year" />

                                    <InputField label="City" v-model="userDetails.city" :errors="errors.city" />

                                    <SelectField label="Country" :options="getCountries()" v-model="userDetails.country"
                                        :errors="errors.country" />

                                    <p class="my-2 font-semibold">Choose at least one category</p>
                                    <div class="flex flex-wrap gap-4">
                                        <span v-for="(category, key) in categories" :key="key">
                                            <input type="checkbox" class="hidden peer" name="categories[]"
                                                v-model="userDetails.categories" :value="category.id"
                                                :id="`category_${category.id}`" />
                                            <label :for="`category_${category.id}`"
                                                class="inline-block px-2 py-1 border-2 rounded-md bg-white cursor-pointer peer-checked:border-blue-800">
                                                {{ category.title }}
                                            </label>
                                        </span>
                                    </div>
                                    <p v-if="errors.categories" class="text-red-500 font-bold text-sm mt-1">
                                        {{ errors.categories[0] }}
                                    </p>

                                    <p class="mt-5 text-sm font-semibold text-gray-600">
                                        NOTE: You can always change these settings from the profile page.
                                    </p>

                                    <ButtonPrimary customClass="mt-4">
                                        <span v-if="!isButtonLoading">Save</span>
                                        <ButtonLoader v-else />
                                    </ButtonPrimary>
                                </form>
                            </div>
                        </div>
                    </div>
                    <div
                        class="hidden lg:flex w-full lg:w-6/12 bg-black items-center justify-center min-h-screen sticky top-0 px-3 lg:px-0">
                        <div class="flex flex-col items-center space-y-6 text-white w-full mx-6">
                            <!-- <img src="../assets/images/logo/logo.png" alt="Logo" class="w-32 h-auto" /> -->
                            <Logo />
                            <TypeWriter mode="informative" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</template>
