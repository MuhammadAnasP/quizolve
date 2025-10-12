<script setup>
import { ref, reactive } from 'vue';

import InputField from '../../components/InputField.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import ButtonLoader from '../../components/ButtonLoader.vue';

const emits = defineEmits(['settings-saved']);

const props = defineProps({
    userDetails: Object,
    preferences: Object,
    categories: Object
});

const passwordData = reactive({
    current_password: '',
    new_password: '',
    new_password_confirmation: '',
    settings_type: 'password_reset'
});

const isLoading = ref(false);
const errors = ref({});

const doUpdatePassword = async () => {
    isLoading.value = true;
    try {
        const response = await axios.post('/settings', passwordData);
        if (response.status === 201) {
            passwordData.current_password = '';
            passwordData.new_password = '';
            passwordData.new_password_confirmation = '';
            errors.value = {};
            emits('settings-saved', 'success', 'Password updated successfully');
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors;
        } else {
            emits('settings-saved', 'error', 'Could not update password');
            console.error('Could not update password: ', error);
        }
    }
    isLoading.value = false;
}
</script>

<template>
    <h1 class="text-2xl font-semibold mt-1 mb-5">Password reset</h1>
    <form @submit.prevent="doUpdatePassword">
        <InputField label="Current Password" type="password" v-model="passwordData.current_password"
            :errors="errors.current_password" />
        <InputField label="New Password" type="password" v-model="passwordData.new_password"
            :errors="errors.new_password" />
        <InputField label="Confirm Password" type="password" v-model="passwordData.new_password_confirmation"
            :errors="errors.new_password_confirmation" />
        <ButtonPrimary customClass="mt-2">
            <span v-if="!isLoading">Save</span>
            <ButtonLoader v-else />
        </ButtonPrimary>
    </form>
</template>