<script setup>
import { ref, reactive } from 'vue';
import { getDifficultyLevels } from '../../utils/utils';

import SelectField from '../../components/SelectField.vue';
import SingleCheckboxField from '../../components/SingleCheckboxField.vue';
import InputSearchField from '../../components/InputSearchField.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import ButtonLoader from '../../components/ButtonLoader.vue';

const emits = defineEmits(['settings-saved']);

const props = defineProps({
    userDetails: Object,
    preferences: Object,
    categories: Object
});

const preferencesData = reactive({
    default_difficulty_level: props.preferences.default_difficulty_level,
    contribution_stats: props.preferences.contribution_stats,
    participation_stats: props.preferences.participation_stats,
    user_categories: props.preferences.user_categories,
    user_subcategories: props.preferences.user_subcategories,
    settings_type: 'preferences'
});

const selectedSubcategories = ref([]);
const prefilledSubcategoryOptions = ref([]);

const selected = preferencesData.user_subcategories.map(item => ({
    id: item.id,
    title: item.title
}));

selectedSubcategories.value = selected.map(item => item.id);
prefilledSubcategoryOptions.value = selected;

const isLoading = ref(false);
const errors = ref({});

const doSavePreferencesDetails = async () => {
    isLoading.value = true;
    try {
        preferencesData.user_subcategories = selectedSubcategories.value;
        const response = await axios.post('/settings', preferencesData);
        if (response.status === 201) {
            emits('settings-saved', 'success', 'User preferences saved successfully');
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors;
        } else {
            emits('settings-saved', 'error', 'Could not save preferences details');
            console.error('Could not save preferences details: ', error);
        }
    }
    isLoading.value = false;
}
</script>

<template>
    <h1 class="text-2xl font-semibold mb-5">User preferences</h1>
    <form @submit.prevent="doSavePreferencesDetails">
        <SelectField label="Default difficulty level" :options="getDifficultyLevels()"
            v-model="preferencesData.default_difficulty_level" :errors="errors.default_difficulty_level" />
        <SingleCheckboxField label="Show contribution stats in profile page"
            extra-label="Stats for your contribution in the app: quizzes, plays, likes, dislikes, comments, and ratings."
            v-model="preferencesData.contribution_stats" />
        <SingleCheckboxField label="Show participation stats in profile page"
            extra-label="Stats for your participation in the app: plays, points, activity points, reactions, comments, and ratings."
            v-model="preferencesData.participation_stats" />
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

        <h1 class="text-md font-semibold my-3">Subcategories</h1>
        <InputSearchField v-model="selectedSubcategories" :prefill-options="prefilledSubcategoryOptions"
            api-endpoint="/api/subcategories" placeholder="Search subcategories"
            inputClass="subcategory-search-input" />
        <ButtonPrimary customClass="mt-2">
            <span v-if="!isLoading">Save</span>
            <ButtonLoader v-else />
        </ButtonPrimary>
    </form>
</template>