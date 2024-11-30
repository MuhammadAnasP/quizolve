<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { getQuizTypes } from '../../utils/utils'

import InputField from '../../components/InputField.vue'
import SelectField from '../../components/SelectField.vue'
import SingleCheckboxField from '../../components/SingleCheckboxField.vue'
import ButtonPrimary from '../../components/ButtonPrimary.vue'
import Loader from '../../components/Loader.vue'
import ButtonLoader from '../../components/ButtonLoader.vue'

const router = useRouter()

const quizData = reactive({
    title: '',
    category_id: '',
    type: '',
    options_count: '',
    mc_rich_question: ''
})
const categories = ref({})
const quizTypes = getQuizTypes();
const optionsCount = ref({})
const isLoading = ref(true)
const isButtonLoading = ref(false)
const errors = ref({})

const doCreateQuiz = async () => {
    isButtonLoading.value = true
    try {
        const response = await axios.post('/quiz/create', quizData)
        if (response.status === 201 && response.data?.quiz_id) {
            const quizId = response.data.quiz_id
            router.push(`/quiz/edit/${quizId}`)
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors
        } else {
            console.error('Quiz creation failed: ', error)
        }
    }
    isButtonLoading.value = false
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
        isLoading.value = false
    } catch (error) {
        console.error('Error fetching categories: ', error);
    }
});
</script>

<template>
    <Loader v-if="isLoading" />
    <section v-else class="md:flex">
        <div class="md:w-3/4 border-black mb-5 sm:pr-5">
            <h1 class="text-3xl">Create a new quiz</h1>
            <div class="mt-5">
                <form @submit.prevent="doCreateQuiz">
                    <InputField label="Title" v-model="quizData.title" :errors="errors.title" />
                    <SelectField label="Category" v-model="quizData.category_id" :options="categories"
                        :errors="errors.category_id" />
                    <SelectField label="Type" v-model="quizData.type" :options="quizTypes" :errors="errors.type" />
                    <SelectField v-if="'multiple_options' === quizData.type" label="Options count"
                        v-model="quizData.options_count" :options="optionsCount" :errors="errors.options_count" />
                    <SingleCheckboxField v-if="'multiple_options' === quizData.type || 'items_pick' === quizData.type"
                        label="Use rich text editor for questions. Enable this if you need to use images or text formatting in your questions."
                        v-model="quizData.mc_rich_question" />
                    <ButtonPrimary>
                        <span v-if="!isButtonLoading">Save</span>
                        <ButtonLoader v-else>Saving</ButtonLoader>
                    </ButtonPrimary>
                </form>
            </div>
        </div>
        <div class="md:w-1/4">
            <div class="bg-blue-50 border border-blue-300 p-3 mt-5">
                <h1 class="text-xl font-semibold">Quiz types</h1>
                <div class="mt-3 border-t-2 border-blue-300 py-2">
                    <div class="flex justify-between">
                        <p class="font-bold">Guess and type</p>
                        <a href="" class="text-blue-700 hover:underline" target="_blank">
                            <a href="" class="text-blue-700 hover:underline" target="_blank">
                                <svg viewBox="0 0 24 24" width="24" height="24">
                                    <polygon points="8,5 8,19 19,12" fill="black" />
                                </svg>
                            </a>
                        </a>
                    </div>
                    <dl class="font-normal">
                        <dd>- Type the answers in the corresponding field</dd>
                    </dl>
                </div>
                <div class="mt-3 border-t-2 border-blue-300 py-2">
                    <div class="flex justify-between">
                        <p class="font-bold">Items pick</p>
                        <a href="" class="text-blue-700 hover:underline" target="_blank">
                            <svg viewBox="0 0 24 24" width="24" height="24">
                                <polygon points="8,5 8,19 19,12" fill="black" />
                            </svg>
                        </a>
                    </div>
                    <dl class="font-normal">
                        <dd>- Pick the answers from set of given items</dd>
                    </dl>
                </div>
                <div class="mt-3 border-t-2 border-blue-300 py-2">
                    <div class="flex justify-between">
                        <p class="font-bold">Multiple options</p>
                        <a href="" class="text-blue-700 hover:underline" target="_blank">
                            <a href="" class="text-blue-700 hover:underline" target="_blank">
                                <svg viewBox="0 0 24 24" width="24" height="24">
                                    <polygon points="8,5 8,19 19,12" fill="black" />
                                </svg>
                            </a>
                        </a>
                    </div>
                    <dl class="font-normal">
                        <dd>- Find the answer from given mulitple options</dd>
                    </dl>
                </div>
            </div>
            <!-- <x-quiz-quick-list heading="Latest quizzes" :quizzes="$latest_quizzes" /> -->
        </div>
    </section>
</template>