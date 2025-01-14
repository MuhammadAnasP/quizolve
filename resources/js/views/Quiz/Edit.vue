<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { getTimes } from '../../utils/utils'

import InputField from '../../components/InputField.vue'
import SelectField from '../../components/SelectField.vue'
import TextareaField from '../../components/TextareaField.vue'
import SingleCheckboxField from '../../components/SingleCheckboxField.vue'
import SingleRadioField from '../../components/SingleRadioField.vue'
import RichCheckbox from '../../components/RichCheckbox.vue'
import ButtonPrimary from '../../components/ButtonPrimary.vue'
import ButtonSecondary from '../../components/ButtonSecondary.vue'
import Accordion from '../../components/Accordion.vue'
import Loader from '../../components/Loader.vue'
import ButtonLoader from '../../components/ButtonLoader.vue'

const router = useRouter()
const route = useRoute()
const quizId = Number(route.params.id)

const quizData = reactive({
    title: '',
    category_id: '',
    type: '',
    description: '',
    options_count: 4,
    time: '',
    private: false,
    shuffle_question: false,
    points_eligibility: false,
    max_attempts: '',
    points_drop_percentage: '',
    tags: '',
    easy: '',
    medium: '',
    hard: '',
    expert: '',
    points_easy: '',
    points_medium: '',
    points_hard: '',
    points_expert: '',
    gat_data: {
        is_answer_hint_visible: '',
        answer_hint_title: '',
        answer_title: '',
        is_answer_extra_hint_visible: '',
        answer_extra_hint_title: '',
        question_id: '',
        answers: []
    },
    mto_data: {
        questions: []
    },
    ip_data: {
        questions: []
    }
})

const quizDetails = ref({})
const gatAnswers = ref({})
const mtoAnswers = ref({})
const categories = ref({})
const isLoading = ref(true)
const isSaveButtonLoading = ref(false)
const isDraftButtonLoading = ref(false)

const errors = ref({})

const addGatItem = () => {
    quizData.gat_data.answers.push({
        hint: '',
        answer: '',
        extra_match: '',
        extra_hint: ''
    });
};

const addMtoItem = () => {
    quizData.mto_data.questions.push({
        title: '',
        content: Array.from({ length: quizData.options_count }, () => ({
            label: '',
            value: '',
            is_correct: false
        }))
    });
};

const addIpItem = () => {
    quizData.ip_data.questions.push({
        title: '',
        content: ''
    });
};

const generateAccordionTitle = (answer, key) => {
    const beforeColon = ('guess_and_type' === quizData.type ? 'Answer' : 'Question') + ' #' + (key + 1);
    const afterColon = ' : ' + answer;
    return `${beforeColon}<span class="text-green-600 ml-2 text-sm">${afterColon}</span>`;
}

const updateMtoCorrectAnswer = (mtoQuestion, selectedIndex) => {
    mtoQuestion.content.forEach((option, index) => {
        option.is_correct = index === selectedIndex;
    });
}

const doUpdateQuiz = async (type = 'save') => {
    let button = isSaveButtonLoading;
    if ('draft' === type) {
        button = isDraftButtonLoading;
        quizData.draft_quiz = true;
    }
    button.value = true
    try {
        const response = await axios.post(`/quizzes/${quizId}/edit`, quizData)
        if (response.status === 201 && response.data?.quiz_id) {
            console.log('success 1');
            // const quizId = response.data.quiz_id
            // router.push(`/quiz/edit/${quizId}`)
        }
        console.log('success 2');
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors
        } else {
            console.error('Quiz updation failed: ', error)
        }
    }
    button.value = false
}

const deleteItem = (key) => {
    switch (quizData.type) {
        case 'guess_and_type':
            quizData.gat_data.answers.splice(key, 1);
            break;
        case 'multiple_options':
            quizData.mto_data.questions.splice(key, 1);
            break;
        case 'items_pick':
            quizData.ip_data.questions.splice(key, 1);
            break;
        default:
            break;
    }
}

onMounted(async () => {
    try {
        const response = await axios.get(`/quizzes/${quizId}/edit`);
        quizDetails.value = response.data.quiz_details;

        const isNewQuiz = quizDetails.value.time.length === 0

        if ('guess_and_type' === quizDetails.value.type) {
            gatAnswers.value = quizDetails.value.question.length ? JSON.parse(quizDetails.value.question[0].content) : {}

            quizData.gat_data.is_answer_hint_visible = gatAnswers.value.is_answer_hint_visible ? true : false
            quizData.gat_data.answer_hint_title = gatAnswers.value.answer_hint_title
            quizData.gat_data.answer_title = gatAnswers.value.answer_title
            quizData.gat_data.is_answer_extra_hint_visible = gatAnswers.value.is_answer_extra_hint_visible ? true : false
            quizData.gat_data.answer_extra_hint_title = gatAnswers.value.answer_extra_hint_title
            quizData.gat_data.question_id = quizDetails.value.question[0].id

            quizData.gat_data.answers = undefined !== gatAnswers.value.answers ? gatAnswers.value.answers : [];
        } else if ('multiple_options' === quizDetails.value.type) {
            quizData.mto_data.questions = quizDetails.value.question.map((question) => {
                return {
                    id: question.id,
                    title: question.title,
                    content: JSON.parse(question.content)
                };
            });
        } else if ('items_pick' === quizDetails.value.type) {
            quizData.ip_data.questions = quizDetails.value.question.map((question) => {
                return {
                    id: question.id,
                    title: question.title,
                    content: question.content
                };
            });
        }

        quizData.title = quizDetails.value.title
        quizData.category_id = quizDetails.value.category_id
        quizData.type = quizDetails.value.type
        quizData.description = quizDetails.value.description
        quizData.time = quizDetails.value.time

        quizData.options_count = quizDetails.value.options_count

        quizData.private = quizDetails.value.private ? true : false
        quizData.shuffle_question = quizDetails.value.shuffle_question ? true : false
        quizData.points_eligibility = quizDetails.value.points_eligibility ? true : false
        quizData.max_attempts = quizDetails.value.max_attempts
        quizData.points_drop_percentage = quizDetails.value.points_drop_percentage

        quizData.tags = quizDetails.value.tags

        quizData.easy = quizDetails.value.easy || isNewQuiz ? true : false
        quizData.medium = quizDetails.value.medium || isNewQuiz ? true : false
        quizData.hard = quizDetails.value.hard || isNewQuiz ? true : false
        quizData.expert = quizDetails.value.expert || isNewQuiz ? true : false

        quizData.points_easy = quizDetails.value.points_easy
        quizData.points_medium = quizDetails.value.points_medium
        quizData.points_hard = quizDetails.value.points_hard
        quizData.points_expert = quizDetails.value.points_expert

        categories.value = response.data.categories.reduce((acc, item) => {
            acc[item.id] = item.title;
            return acc;
        }, {});

        isLoading.value = false
    } catch (error) {
        console.error('Error fetching categories: ', error);
    }
});
</script>

<template>
    <Loader v-if="isLoading" />
    <div v-else>
        <h1 class="text-3xl mb-5">
            {{ 'draft' === quizDetails.status ? 'Setup' : 'Edit' }} quiz
        </h1>
        <div class="quiz-creation-section bg-gray-50 border border-gray-300 px-2 py-5">
            <div class="md:flex justify-between">
                <h2 class="text-xl font-bold md:mb-4 md:pl-2">General information</h2>
                <h2 class="text-sm font-semibold mb-4 md:pr-2">
                    {{ quizDetails.type.toUpperCase().replace(/_/g, ' ') }}
                </h2>
            </div>

            <div class="md:flex">
                <InputField class="flex-1 md:flex-none md:w-1/2 md:p-2" label="Quiz title" v-model="quizData.title" />
                <SelectField class="flex-1 md:flex-none md:w-1/4 md:p-2" label="Category" v-model="quizData.category_id"
                    :options="categories" :errors="errors.category_id" />
                <SelectField class="flex-1 md:flex-none md:w-1/4 md:p-2" label="Quiz time" v-model="quizData.time"
                    :options="getTimes()" :errors="errors.time" />
            </div>

            <TextareaField class="flex-1 md:flex-none md:w-full md:p-2" label="Quiz description (maximum 1000 characters)"
                v-model="quizData.description" />

            <hr class="mb-6 mx-2 border-t-4 border-blue-800">
            <div class="mb-4 md:pl-2">
                <h1 class="text-xl font-bold">Advanced settings</h1>
            </div>

            <div class="md:pl-2">
                <SingleCheckboxField label="Mark this as a private quiz"
                    extraLabel="A link will be provided to access private quizzes. You can share this link to the players/contestants."
                    v-model="quizData.private" />
                <SingleCheckboxField label="Shuffle questions for each plays" v-model="quizData.shuffle_question" />
                <SingleCheckboxField label="Make this quiz eligble for points" v-model="quizData.points_eligibility" />
            </div>

            <InputField label="Quiz maximum attempts per user (Leave this field blank for unlimited attempts)"
                class="flex-1 md:flex-none md:w-1/4 md:p-2" v-model="quizData.max_attempts" />

            <SelectField class="flex-1 md:flex-none md:w-1/4 md:p-2 mb-3" label="Points drop percentage per attempts"
                :options="{ 100: 100, 75: 75, 50: 50, 25: 25, 0: 0 }" v-model="quizData.points_drop_percentage" />

            <hr class="mb-6 mx-2 border-t-4 border-blue-800">
            <div class="mb-4 md:pl-2">
                <h1 class="text-xl font-bold">Quiz subcategories</h1>
            </div>

            <!-- <div class="md:p-2">
                <x-form-field type="input_search" input_class="subcategory-search-input"
                    placeholder="Search subcategories" />
                <div id="dropdownContent"
                    class="bg-white border border-gray-300 rounded-md w-full max-h-60 overflow-y-auto hidden">
                </div>
                <div class="selected-subcategories flex flex-wrap gap-4 mt-3">
                    @if ($quiz_details->subcategory->isNotEmpty())
                    @foreach ($quiz_details->subcategory as $quiz_subcategory)
                    <span class="subcategory-item mb-3">
                        <input type="checkbox" class="hidden peer subcategory-input" name="subcategories[]"
                            value="{{ $quiz_subcategory->id }}" id="subcategory-input-{{ $quiz_subcategory->id }}"
                            checked />
                        <label for="subcategory-input-{{ $quiz_subcategory->id }}"
                            class="inline-block p-2 border-2 rounded-md bg-blue-100 cursor-pointer peer-checked:border-blue-800">{{
                            $quiz_subcategory->title }}</label>
                    </span>
                    @endforeach
                    @endif
                </div>
            </div> -->

            <hr class="mb-6 mx-2 border-t-4 border-blue-800">
            <div class="mb-4 md:pl-2">
                <h1 class="text-xl font-bold">Quiz tags and keywords</h1>
                <p class="font-semibold text-sm text-slate-700">Use "|" to separate items (maximum 400 characters).</p>
            </div>

            <div class="md:p-2">
                <TextareaField v-model="quizData.tags" />
            </div>

            <hr class="mb-6 mx-2 border-t-4 border-blue-800">
            <div class="mb-4 md:pl-2">
                <h1 class="text-xl font-bold">Difficulty levels</h1>
                <p class="font-semibold text-sm text-slate-700">
                    Click to select or unselect. Atleast one difficulty level required.</p>
                <p class="font-semibold text-sm text-slate-700">We recommend to select them all.</p>
            </div>

            <div v-if="'multiple_options' === quizDetails.type || 'items_pick' === quizDetails.type">
                <div class="md:p-2 grid gap-4 sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-4">
                    <div class="flex-col">
                        <RichCheckbox label="Easy" id="easy" v-model="quizData.easy">
                            <div class="flex justify-between items-center">
                                <dl class="font-normal">
                                    <dd>- Question skip option <span class="font-bold text-green-500">available</span></dd>
                                    <dd>- Wrong answers <span class="font-bold text-green-500">will not end</span> the quiz
                                    </dd>
                                </dl>
                                <p class="p-3 bg-blue-300"></p>
                            </div>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for easy level" v-model="quizData.points_easy" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Medium" id="medium" v-model="quizData.medium">
                            <div class="flex justify-between items-center">
                                <dl class="font-normal">
                                    <dd>- Question skip option <span class="font-bold text-red-500">not available</span>
                                    </dd>
                                    <dd>- Wrong answers <span class="font-bold text-green-500">will not end</span> the quiz
                                    </dd>
                                </dl>
                                <p class="p-3 bg-blue-500"></p>
                            </div>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for medium level" v-model="quizData.points_medium" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Hard" id="hard" v-model="quizData.hard">
                            <div class="flex justify-between items-center">
                                <dl class="font-normal">
                                    <dd>- Question skip option <span class="font-bold text-green-500">available</span></dd>
                                    <dd>- Wrong answers <span class="font-bold text-red-500">will end</span> the quiz</dd>
                                </dl>
                                <p class="p-3 bg-blue-700"></p>
                            </div>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for hard level" v-model="quizData.points_hard" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Expert" id="expert" v-model="quizData.expert">
                            <div class="flex justify-between items-center">
                                <dl class="font-normal">
                                    <dd>- Question skip option <span class="font-bold text-red-500">not available</span>
                                    </dd>
                                    <dd>- Wrong answers <span class="font-bold text-red-500">will end</span> the quiz</dd>
                                </dl>
                                <p class="p-3 bg-blue-900"></p>
                            </div>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for expert level" v-model="quizData.points_expert" />
                    </div>
                </div>

                <hr class="mb-6 mx-2 border-t-4 border-blue-800">

                <div v-if="'multiple_options' === quizDetails.type">
                    <h2 class="text-xl font-bold mb-4 md:pl-2">Questions and answers</h2>
                    <Accordion v-for="(mtoQuestion, key) in quizData.mto_data.questions" :key="key"
                        :title="generateAccordionTitle(mtoQuestion.title, key)" :isOpen="'' === mtoQuestion.title"
                        @delete-icon-clicked="deleteItem(key)">
                        <div>
                            <TextareaField class="w-full" label="Question" v-model="mtoQuestion.title" />
                            <div v-for="(mtoQuestionOption, optionKey) in mtoQuestion.content" class="flex"
                                :key="optionKey">
                                <InputField class="flex-1" :placeholder="'Answer ' + (optionKey + 1)"
                                    v-model="mtoQuestionOption.label" />
                                <SingleRadioField class="w-1/6 p-2" v-model="mtoQuestionOption.is_correct"
                                    :name="'is_correct' + key" :value="true" label="Mark as correct option"
                                    @update:is_correct="updateMtoCorrectAnswer(mtoQuestion, optionKey)" />
                            </div>
                        </div>
                    </Accordion>
                    <ButtonSecondary @click="addMtoItem" class="mt-3">+ADD</ButtonSecondary>
                </div>

                <div v-else>
                    <div class="quiz-ip-block accordion-block">
                        <h2 class="text-xl font-bold mb-4 md:pl-2">Questions and answers</h2>
                        <Accordion v-for="(ipQuestion, key) in quizData.ip_data.questions" :key="key"
                            :title="generateAccordionTitle(ipQuestion.title, key)" :isOpen="'' === ipQuestion.title"
                            @delete-icon-clicked="deleteItem(key)">
                            <TextareaField class="w-full" label="Question" v-model="ipQuestion.title" />
                            <TextareaField class="w-full" label='Answers (Use "|" to separate items)'
                                v-model="ipQuestion.content" />
                        </Accordion>
                    </div>
                    <ButtonSecondary @click="addIpItem" class="mt-3">+ADD</ButtonSecondary>
                </div>
            </div>

            <div v-else-if="'guess_and_type' === quizData.type">
                <div class="md:p-2 grid gap-4 sm:grid-cols-1 md:grid-cols-3 lg:grid-cols-3">
                    <div class="flex-col">
                        <RichCheckbox label="Easy" id="easy" v-model="quizData.easy">
                            <div class="flex justify-between">
                                <dl class="font-normal">
                                    <dd>- Wild guess option</dd>
                                </dl>
                                <p class="p-3 bg-blue-300"></p>
                            </div>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for easy level" v-model="quizData.points_easy" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Medium" id="medium" v-model="quizData.medium">
                            <div class="flex justify-between">
                                <dl class="font-normal">
                                    <dd>- Hint skip option available</dd>
                                </dl>
                                <p class="p-3 bg-blue-500"></p>
                            </div>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for medium level" v-model="quizData.points_medium" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Hard" id="hard" v-model="quizData.hard">
                            <div class="flex justify-between">
                                <dl class="font-normal">
                                    <dd>- Need to follow the order strictly</dd>
                                </dl>
                                <p class="p-3 bg-blue-700"></p>
                            </div>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for hard level" v-model="quizData.points_hard" />
                    </div>
                </div>
                <input type="hidden" name="expert" value="0">

                <hr class="mb-6 mx-2 border-t-4 border-blue-800">
                <div class="mb-4 md:pl-2">
                    <h1 class="text-xl font-bold">Heading settings</h1>
                </div>

                <div class="md:p-2 grid gap-4 sm:grid-cols-1 md:grid-cols-3 lg:grid-cols-3">
                    <div class="flex-col">
                        <InputField label="Hint" v-model="quizData.gat_data.answer_hint_title" />
                        <SingleCheckboxField label="Make the hints column visible"
                            v-model="quizData.gat_data.is_answer_hint_visible" />
                    </div>
                    <div class="flex-col">
                        <InputField label="Answer" v-model="quizData.gat_data.answer_title" />
                    </div>
                    <div class="flex-col">
                        <InputField label="Extra hint" v-model="quizData.gat_data.answer_extra_hint_title" />
                        <SingleCheckboxField label="Make the extra hint column visible"
                            v-model="quizData.gat_data.is_answer_extra_hint_visible" />
                    </div>
                </div>

                <div class="quiz-gat-block accordion-block">
                    <hr class="mb-6 mx-2 border-t-4 border-blue-800">
                    <div class="mb-4 md:pl-2">
                        <h1 class="text-xl font-bold">Answer details</h1>
                    </div>

                    <Accordion v-for="(gatAnswer, key) in quizData.gat_data.answers" :key="key"
                        :title="generateAccordionTitle(gatAnswer.answer, key)" :isOpen="'' === gatAnswer.answer"
                        @delete-icon-clicked="deleteItem(key)">
                        <div class="md:flex">
                            <InputField class="flex-1 md:flex-none md:w-1/4 md:p-2" label="Hint" v-model="gatAnswer.hint" />
                            <InputField class="flex-1 md:flex-none md:w-1/4 md:p-2" label="Answer"
                                v-model="gatAnswer.answer" />
                            <InputField class="flex-1 md:flex-none md:w-1/4 md:p-2" label="Extra match"
                                v-model="gatAnswer.extra_match" />
                            <InputField class="flex-1 md:flex-none md:w-1/4 md:p-2" label="Extra hint"
                                v-model="gatAnswer.extra_hint" />
                        </div>
                    </Accordion>
                    <ButtonSecondary @click="addGatItem" class="mt-3">+ADD</ButtonSecondary>
                </div>
            </div>

            <div class="flex justify-end gap-4 mt-5">
                <ButtonSecondary @click="doUpdateQuiz('draft')" customClass="md:w-auto w-1/3">
                    <span v-if="!isDraftButtonLoading">Draft</span>
                    <ButtonLoader v-else />
                </ButtonSecondary>
                <div class="md:w-1/4 w-2/3">
                    <ButtonPrimary @click="doUpdateQuiz()" customClass="w-full">
                        <span v-if="!isSaveButtonLoading">Save changes</span>
                        <ButtonLoader v-else />
                    </ButtonPrimary>
                </div>
            </div>
        </div>
    </div>
</template>