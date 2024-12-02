<script setup>
import { ref, reactive, watch, onMounted } from 'vue'
import { getYears, getCountries } from '../../utils/utils'

import InputField from '../../components/InputField.vue'
import TextareaField from '../../components/TextareaField.vue'
import SelectField from '../../components/SelectField.vue'
import RadioField from '../../components/RadioField.vue'
import ButtonPrimary from '../../components/ButtonPrimary.vue'
import ButtonLoader from '../../components/ButtonLoader.vue'

const props = defineProps({
    userDetails: Object,
    preferences: Object,
    categories: Object
})

const years = getYears()
const countries = getCountries()

const basicData = reactive({
    description: '',
    gender: '',
    dob_year: '',
    city: '',
    country: '',
    settings_type: 'basic_details'
})

const isLoading = ref(false)
const errors = ref({})

const doSaveBasicDetails = async () => {
    isLoading.value = true
    try {
        const response = await axios.post('/settings', basicData)
        if (response.status === 201) {
            console.log('success');
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors
        } else {
            console.error('Could not save basic details: ', error)
        }
    }
    isLoading.value = false
}

watch(() => props.userDetails, (newUserDetails) => {
    if (newUserDetails) {
        basicData.description = newUserDetails.description || '';
        basicData.gender = newUserDetails.gender || '';
        basicData.dob_year = newUserDetails.dob_year || '';
        basicData.city = newUserDetails.city || '';
        basicData.country = newUserDetails.country || '';
    }
}, { immediate: true })
</script>

<template>
    <h1 class="text-2xl font-semibold mb-5">Basic details</h1>
    <form @submit.prevent="doSaveBasicDetails">
        <TextareaField label="About" v-model="basicData.description" :errors="errors.description" />
        <RadioField label="Gender" name="gender" :options="{ 'male': 'Male', 'female': 'Female' }"
            v-model="basicData.gender" :errors="errors.gender" />
        <SelectField label="Year of birth" :options="years" v-model="basicData.dob_year" :errors="errors.dob_year" />
        <InputField label="City" v-model="basicData.city" :errors="errors.city" />
        <SelectField label="Country" :options="countries" v-model="basicData.country" :errors="errors.country" />
        <ButtonPrimary name="submit" custom_class="mt-3">
            <span v-if="!isLoading">Save</span>
            <ButtonLoader v-else>Saving</ButtonLoader>
        </ButtonPrimary>
    </form>
</template>