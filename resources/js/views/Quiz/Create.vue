<script setup>
import { ref, reactive, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { getQuizTypes, getSampleQuizzes } from '../../utils/utils';

import InputField from '../../components/InputField.vue';
import SelectField from '../../components/SelectField.vue';
import SingleCheckboxField from '../../components/SingleCheckboxField.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import Loader from '../../components/Loader.vue';
import ButtonLoader from '../../components/ButtonLoader.vue';
import Play from '../../components/icons/Play.vue';

const router = useRouter();

const quizData = reactive({
    title: '',
    category_id: '',
    type: '',
    options_count: '4',
    rich_question: false,
});

const categories = ref({});
const quizTypes = getQuizTypes();
const optionsCount = ref({});
const isLoading = ref(true);
const isButtonLoading = ref(false);
const errors = ref({});

const validateForm = () => {
    errors.value = {};

    if (!quizData.title.trim()) {
        errors.value.title = ['Title is required.'];
    }

    if (!quizData.category_id) {
        errors.value.category_id = ['Category is required.'];
    }

    if (!quizData.type) {
        errors.value.type = ['Quiz type is required.'];
    }

    if (quizData.type === 'multiple_options' && !quizData.options_count) {
        errors.value.options_count = ['Options count is required for multiple options type.'];
    }

    return Object.keys(errors.value).length === 0;
};

const doCreateQuiz = async () => {
    if (!validateForm()) return;

    isButtonLoading.value = true;
    try {
        const response = await axios.post('/quizzes/create', quizData);
        if (response.status === 201 && response.data?.quiz_id) {
            const quizId = response.data.quiz_id;
            router.push(`/quiz/edit/${quizId}`);
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors;
        } else {
            console.error('Quiz creation failed: ', error);
        }
    }
    isButtonLoading.value = false;
};

onMounted(async () => {
    try {
        const response = await axios.get('/categories');
        categories.value = response.data.reduce((acc, item) => {
            acc[item.id] = item.title;
            return acc;
        }, {});
        for (let i = 1; i <= 10; i++) {
            optionsCount.value[i] = i;
        }
        isLoading.value = false;
    } catch (error) {
        console.error('Error fetching categories: ', error);
    }
});
</script>

<template>
    <Loader v-if="isLoading" />
    <section v-else class="lg:flex">
        <div class="lg:w-3/4 border-black mb-5 sm:pr-5">
            <h1 class="text-3xl">Create a new quiz</h1>
            <div class="mt-5">
                <form @submit.prevent="doCreateQuiz">
                    <InputField label="Title" v-model="quizData.title" :errors="errors.title" />

                    <SelectField label="Category" v-model="quizData.category_id" :options="categories"
                        :errors="errors.category_id" />

                    <SelectField label="Type" v-model="quizData.type" :options="quizTypes" :errors="errors.type" />

                    <SelectField v-if="quizData.type === 'multiple_options'" label="Options count"
                        v-model="quizData.options_count" :options="optionsCount" :errors="errors.options_count" />

                    <SingleCheckboxField v-if="['multiple_options', 'items_pick'].includes(quizData.type)"
                        label="Use rich text editor for questions. Enable this if you need to use images or text formatting in your questions."
                        v-model="quizData.rich_question" />

                    <div class="flex flex-col sm:flex-row justify-end gap-3 mt-6">
                        <ButtonPrimary class="w-full sm:w-1/3">
                            <span v-if="!isButtonLoading">Save & Continue</span>
                            <ButtonLoader v-else />
                        </ButtonPrimary>
                    </div>
                </form>
            </div>
        </div>

        <aside class="lg:w-1/4">
            <div class="bg-blue-50 border-2 border-blue-800 rounded-md p-3 mt-5">
                <h1 class="text-xl font-semibold">Quiz types</h1>

                <div class="mt-3 border-t-2 border-blue-800 py-2">
                    <div class="flex justify-between">
                        <p class="font-bold">Guess and type</p>
                        <a :href="getSampleQuizzes('guess_and_type')" target="_blank">
                            <Play />
                        </a>
                    </div>
                    <dl class="font-normal">
                        <dd>- Type the answers in the corresponding field</dd>
                    </dl>
                </div>

                <div class="mt-3 border-t-2 border-blue-800 py-2">
                    <div class="flex justify-between">
                        <p class="font-bold">Multiple options</p>
                        <a :href="getSampleQuizzes('multiple_options')" target="_blank">
                            <Play />
                        </a>
                    </div>
                    <dl class="font-normal">
                        <dd>- Find the answer from given multiple options</dd>
                    </dl>
                </div>
            </div>
        </aside>
    </section>
</template>
