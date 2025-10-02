<script setup>
import { ref, reactive, onMounted } from 'vue';
import { getYears, getCountries } from '../../utils/utils';
import { useRoute, useRouter } from 'vue-router';
import { useMessageStore } from '../../store/messageStore';

import InputField from '../../components/InputField.vue';
import SelectField from '../../components/SelectField.vue';
import RadioField from '../../components/RadioField.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import Loader from '../../components/Loader.vue';
import ButtonLoader from '../../components/ButtonLoader.vue';

const route = useRoute();
const router = useRouter();
const messageStore = useMessageStore();

const displayId = Number(route.params.id);

const userDetails = reactive({
    username: '',
    description: '',
    gender: '',
    dob_year: '',
    city: '',
    country: '',
    image: ''
});

const isLoading = ref(true);
const isButtonLoading = ref(false);
const errors = ref({});

const doSave = async () => {
    isButtonLoading.value = true;
    try {
        const response = await axios.post(`dashboard/users/${displayId}/edit`, userDetails);
        if (response.status === 200) {
            messageStore.setMessage('User details updated successfully');
            messageStore.setType('success');
            router.push('/dashboard');
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors;
        } else {
            console.error('User updation failed: ', error);
        }
    }
    isButtonLoading.value = false;
};

onMounted(async () => {
    try {
        const response = await axios.get(`dashboard/users/${displayId}/edit`);
        const user = response.data;

        userDetails.username = user.username;

        if (user.user_detail) {
            userDetails.description = user.user_detail.description;
            userDetails.gender = user.user_detail.gender;
            userDetails.dob_year = user.user_detail.dob_year;
            userDetails.city = user.user_detail.city;
            userDetails.country = user.user_detail.country;
            userDetails.image = user.user_detail.image;
        }
    } catch (error) {
        console.error('Error fetching user details: ', error);
    }
    isLoading.value = false;
});
</script>

<template>
    <Loader v-if="isLoading" />
    <section v-else class="-m-5 lg:-m-6">
        <div class="relative flex overflow-hidden">
            <div class="container">
                <div class="flex flex-wrap">
                    <div
                        class="flex flex-col w-full max-w-full px-3 mx-auto lg:flex-0 shrink-0 lg:w-6/12 lg:w-5/12 xl:w-4/12">
                        <div class="relative min-w-0 my-10 shadow-lg p-6 border border-gray-200">
                            <div class="p-1 pb-0 mb-5 flex justify-between">
                                <h1 class="text-3xl">User details</h1>
                                <img v-if="userDetails.image" width="40" :src="userDetails.image" alt="user_image"
                                    class="rounded-full">
                            </div>
                            <div class="flex-auto p-1">
                                <form @submit.prevent="doSave">
                                    <InputField label="Username" v-model="userDetails.username"
                                        :errors="errors.username" />

                                    <RadioField label="Gender" :options="{ 'male': 'Male', 'female': 'Female' }"
                                        v-model="userDetails.gender" :errors="errors.gender" />

                                    <SelectField label="Year of birth" :options="getYears()"
                                        v-model="userDetails.dob_year" :errors="errors.dob_year" />

                                    <InputField label="City" v-model="userDetails.city" :errors="errors.city" />

                                    <SelectField label="Country" :options="getCountries()" v-model="userDetails.country"
                                        :errors="errors.country" />

                                    <InputField label="Image (/images/avatars/user.png)" v-model="userDetails.image"
                                        :errors="errors.image" />

                                    <ButtonPrimary customClass="mt-2">
                                        <span v-if="!isButtonLoading">Save</span>
                                        <ButtonLoader v-else />
                                    </ButtonPrimary>
                                </form>
                            </div>
                        </div>
                    </div>
                    <div class="w-full max-w-full px-3 lg:flex-0 shrink-0 lg:w-6/12 bg-blue-950">
                    </div>
                </div>
            </div>
        </div>
    </section>
</template>