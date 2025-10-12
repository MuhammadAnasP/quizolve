<script setup>
import { ref, reactive } from 'vue';
import { getYears, getCountries } from '../../utils/utils';

import InputField from '../../components/InputField.vue';
import TextareaField from '../../components/TextareaField.vue';
import SelectField from '../../components/SelectField.vue';
import RadioField from '../../components/RadioField.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import ButtonLoader from '../../components/ButtonLoader.vue';

const emits = defineEmits(['settings-saved']);

const props = defineProps({
    userDetails: Object,
    preferences: Object,
    categories: Object
});

const basicData = reactive({
    description: props.userDetails.description,
    gender: props.userDetails.gender,
    dob_year: props.userDetails.dob_year,
    city: props.userDetails.city,
    country: props.userDetails.country,
    settings_type: 'basic_details'
});

const isLoading = ref(false);
const errors = ref({});

const doSaveBasicDetails = async () => {
    isLoading.value = true;
    try {
        const response = await axios.post('/settings', basicData);
        if (response.status === 201) {
            emits('settings-saved', 'success', 'Basic details saved successfully');
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors;
        } else {
            emits('settings-saved', 'error', 'Could not save basic details');
            console.error('Could not save basic details: ', error);
        }
    }
    isLoading.value = false;
}
</script>

<template>
    <h1 class="text-2xl font-semibold mt-1 mb-5">Basic details</h1>
    <form @submit.prevent="doSaveBasicDetails">
        <TextareaField label="About" v-model="basicData.description" :errors="errors.description" />
        <RadioField label="Gender" :options="{ 'male': 'Male', 'female': 'Female' }" v-model="basicData.gender"
            :errors="errors.gender" />
        <SelectField label="Year of birth" :options="getYears()" v-model="basicData.dob_year" :errors="errors.dob_year" />
        <InputField label="City" v-model="basicData.city" :errors="errors.city" />
        <SelectField label="Country" :options="getCountries()" v-model="basicData.country" :errors="errors.country" />
        <ButtonPrimary customClass="mt-2">
            <span v-if="!isLoading">Save</span>
            <ButtonLoader v-else />
        </ButtonPrimary>
    </form>
</template>