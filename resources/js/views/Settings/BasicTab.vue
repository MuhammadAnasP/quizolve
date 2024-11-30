<script setup>
import { ref, reactive } from 'vue'

import InputField from '../../components/InputField.vue'
import TextareaField from '../../components/TextareaField.vue'
import ButtonPrimary from '../../components/ButtonPrimary.vue'
import ButtonLoader from '../../components/ButtonLoader.vue'

const props = defineProps({
    userDetails: Object,
    preferences: Object,
    categories: Object
});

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

const doSaveBasicDetails = () => {
    isLoading.value = true
    try {

    } catch (error) {
        console.log('Error updating basic details ', error);
    }
}

</script>

<template>
    <h1 class="text-2xl font-semibold mb-5">Basic details</h1>
    <form @submit.prevent="doSaveBasicDetails">
        <TextareaField label="About" v-model="basicData.description"
            :errors="errors.description" />
        <ButtonPrimary name="submit" custom_class="mt-3">
            <span v-if="!isLoading">Save</span>
            <ButtonLoader v-else>Saving</ButtonLoader>
        </ButtonPrimary>
    </form>
</template>