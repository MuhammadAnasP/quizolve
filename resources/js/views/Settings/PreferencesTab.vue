<script setup>
import { ref, reactive, watch, onMounted } from 'vue'
import { getDifficultyLevels } from '../../utils/utils'

import SelectField from '../../components/SelectField.vue'
import SingleCheckboxField from '../../components/SingleCheckboxField.vue'
import ButtonPrimary from '../../components/ButtonPrimary.vue'
import ButtonLoader from '../../components/ButtonLoader.vue'

const props = defineProps({
    userDetails: Object,
    preferences: Object,
    categories: Object
})

const preferencesData = reactive({
    default_difficulty_level: '',
    contribution_stats: '',
    user_categories: [],
    user_subcategories: [],
    settings_type: 'preferences'
})

const isLoading = ref(false)
const errors = ref({})

const doSavePreferencesDetails = async () => {
    isLoading.value = true
    try {
        const response = await axios.post('/settings', preferencesData)
        if (response.status === 201) {
            console.log('success');
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors
        } else {
            console.error('Could not save preferences details: ', error)
        }
    }
    isLoading.value = false
}

watch(() => props.preferences, (newPreferences) => {
    if (newPreferences) {
        preferencesData.default_difficulty_level = newPreferences.default_difficulty_level || '';
        preferencesData.contribution_stats = newPreferences.contribution_stats || '';
        preferencesData.user_categories = newPreferences.user_categories || [];
        preferencesData.user_subcategories = newPreferences.user_subcategories || [];
    }
}, { immediate: true })
</script>

<template>
    <h1 class="text-2xl font-semibold mb-5">User preferences</h1>
    <form @submit.prevent="doSavePreferencesDetails">
        <SelectField label="Default difficulty level" :options="getDifficultyLevels()"
            v-model="preferencesData.default_difficulty_level" :errors="errors.default_difficulty_level" />
        <SingleCheckboxField label="Show contribution stats in profile page" v-model="preferencesData.contribution_stats" />
        <h1 class="text-md font-semibold my-3">Categories</h1>
        <div class="flex flex-wrap gap-4">
            <span v-for="(category, key) in categories" :key="key">
                <input type="checkbox" class="hidden peer" name="categories[]" v-model="preferencesData.user_categories"
                    :value="category.id" :id="`category_${category.id}`" />
                <label :for="`category_${category.id}`"
                    class="inline-block p-2 border-2 rounded-md bg-blue-100 cursor-pointer peer-checked:border-blue-800">
                    {{ category.title }}
                </label>
            </span>
        </div>
        <ButtonPrimary name="submit" custom_class="mt-3">
            <span v-if="!isLoading">Save</span>
            <ButtonLoader v-else>Saving</ButtonLoader>
        </ButtonPrimary>
    </form>
</template>