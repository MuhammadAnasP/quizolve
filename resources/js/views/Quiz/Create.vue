<script setup>
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'

import InputField from '../../components/InputField.vue'
import ButtonPrimary from '../../components/ButtonPrimary.vue'
import ButtonLoader from '../../components/ButtonLoader.vue'

const router = useRouter()

const quizData = reactive({
    title: '',
    category_id: '',
    type: '',
    options_count: '',
    mc_rich_question: ''
})
const isLoading = ref(false)
const errors = ref({})

const doCreateQuiz = async () => {
    isLoading.value = true
    try {
        const response = await axios.post('/register', userData)
        if (response.status === 200 && response.data?.user_id) {
            authStore.setUserData(response.data)
            router.push('/')
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors
        } else {
            console.error('Registration failed: ', error)
        }
    }
    isLoading.value = false
};
</script>

<template>
    <section class="md:flex">
        <div class="md:w-3/4 border-black mb-5 sm:pr-5">
            <h1 class="text-3xl">Create a new quiz</h1>
            <div class="mt-5">
                <form @submit.prevent="doCreateQuiz">
                    <InputField label="Title" v-model="quizData.title" :errors="errors.title" />
                    <ButtonPrimary>SAVE</ButtonPrimary>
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