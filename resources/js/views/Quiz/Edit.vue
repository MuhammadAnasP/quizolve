<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { getQuizTypes } from '../../utils/utils'

import InputField from '../../components/InputField.vue'
import SelectField from '../../components/SelectField.vue'
import TextareaField from '../../components/TextareaField.vue'
import SingleCheckboxField from '../../components/SingleCheckboxField.vue'
import RichCheckbox from '../../components/RichCheckbox.vue'
import ButtonPrimary from '../../components/ButtonPrimary.vue'
import ButtonSecondary from '../../components/ButtonSecondary.vue'
import Loader from '../../components/Loader.vue'
import ButtonLoader from '../../components/ButtonLoader.vue'

const route = useRoute()
const quizId = Number(route.params.id)

const quizData = reactive({
    title: '',
    category_id: '',
    type: '',
    description: '',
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
    is_answer_hint_visible: '',
    answer_hint_title: '',
    answer_title: '',
    is_answer_extra_hint_visible: '',
    answer_extra_hint_title: ''
})

const quizDetails = ref({})
const gatAnswers = ref({})
const categories = ref({})
const isLoading = ref(true)

const errors = ref({})

onMounted(async () => {
    try {
        const response = await axios.get(`/quizzes/${quizId}/edit`);
        quizDetails.value = response.data.quiz_details;

        if ('guess_and_type' === quizDetails.value.type) {
            gatAnswers.value = JSON.parse(quizDetails.value.question[0].content)

            quizData.is_answer_hint_visible = gatAnswers.value.is_answer_hint_visible ? true : false
            quizData.answer_hint_title = gatAnswers.value.answer_hint_title
            quizData.answer_title = gatAnswers.value.answer_title
            quizData.is_answer_extra_hint_visible = gatAnswers.value.is_answer_extra_hint_visible ? true : false
            quizData.answer_extra_hint_title = gatAnswers.value.answer_extra_hint_title
        }

        quizData.title = quizDetails.value.title
        quizData.category_id = quizDetails.value.category_id
        quizData.type = quizDetails.value.type
        quizData.description = quizDetails.value.description

        quizData.private = quizDetails.value.private ? true : false
        quizData.shuffle_question = quizDetails.value.shuffle_question ? true : false
        quizData.points_eligibility = quizDetails.value.points_eligibility ? true : false
        quizData.max_attempts = quizDetails.value.max_attempts
        quizData.points_drop_percentage = quizDetails.value.points_drop_percentage

        quizData.tags = quizDetails.value.tags

        quizData.easy = quizDetails.value.easy ? true : false
        quizData.medium = quizDetails.value.medium ? true : false
        quizData.hard = quizDetails.value.hard ? true : false
        quizData.expert = quizDetails.value.expert ? true : false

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
                    {{ quizDetails.type }}
                </h2>
            </div>

            <div class="md:flex">
                <InputField class="flex-1 md:flex-none md:w-1/2 md:p-2" label="Quiz title" v-model="quizData.title" />
                <SelectField class="flex-1 md:flex-none md:w-1/4 md:p-2" label="Category" v-model="quizData.category_id"
                    :options="categories" :errors="errors.category_id" />
                <SelectField class="flex-1 md:flex-none md:w-1/4 md:p-2" label="Quiz type" v-model="quizData.type"
                    :options="getQuizTypes()" :errors="errors.type" />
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

            <InputField
                label="Quiz maximum attempts per user (Leave this field blank for unlimited attempts) {max_attempts}"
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
                            <dl class="font-normal">
                                <dd>- Question skip option available</dd>
                                <dd>- Wrong answers will not end the quiz</dd>
                            </dl>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for easy level" v-model="quizData.points_easy" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Medium" id="medium" v-model="quizData.medium">
                            <dl class="font-normal">
                                <dd>- Question skip option not available</dd>
                                <dd>- Wrong answers will not end the quiz</dd>
                            </dl>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for medium level" v-model="quizData.points_medium" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Hard" id="hard" v-model="quizData.hard">
                            <dl class="font-normal">
                                <dd>- Question skip option available</dd>
                                <dd>- Wrong answers will instantly end the quiz</dd>
                            </dl>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for hard level" v-model="quizData.points_hard" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Expert" id="expert" v-model="quizData.expert">
                            <dl class="font-normal">
                                <dd>- Question skip option not available</dd>
                                <dd>- Wrong answers will instantly end the quiz</dd>
                            </dl>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for expert level" v-model="quizData.points_expert" />
                    </div>
                </div>

                <hr class="mb-6 mx-2 border-t-4 border-blue-800">
                <h2 class="text-xl font-bold mb-4 md:pl-2">Questions and answers</h2>

                <!-- <div v-if="'multiple_options' === quizData.type">
                    <div class="quiz-qa-block accordion-block">
                        @php $counter = 1; @endphp
                        @if ($quiz_details->question->isNotEmpty())
                        @foreach ($quiz_details->question as $key => $question)
                        @php $counter = $key + 1; @endphp
                        <input type="hidden" name="question_id[{{ $counter }}]" value="{{ $question->id }}">
                        <x-quiz-qa-block :counter="$counter" :value="$question -> title" :answer_keys="$question -> content"
                            :options_count="$quiz_details -> options_count" />
                        @endforeach
                        @else
                        <x-quiz-qa-block :options_count="$quiz_details -> options_count" />
                        @endif
                    </div>
                    <x-button button_type="custom" id="load-qa-block" :current_cnt="$counter"
                        custom_class="mt-5">+ADD</x-button>
                </div>
                <div v-else>
                    <div class="quiz-ip-block accordion-block">
                        @php $counter = 1; @endphp
                        @if ($quiz_details->question->isNotEmpty())
                        @foreach ($quiz_details->question as $key => $question)
                        @php $counter = $key + 1; @endphp
                        <input type="hidden" name="question_id[{{ $counter }}]" value="{{ $question->id }}">
                        <x-quiz-ip-block :counter="$counter" :value="$question -> title" :answer="$question -> content" />
                        @endforeach
                        @else
                        <x-quiz-ip-block />
                        @endif
                    </div>
                    <x-button button_type="custom" id="load-ip-block" :current_cnt="$counter"
                        custom_class="mt-5">+ADD</x-button>
                </div> -->
            </div>

            <div v-else-if="'guess_and_type' === quizData.type">
                <!-- @php
                $answer_keys = [];
                $answer_hint_title = $answer_title = $answer_extra_hint_title = '';
                $is_answer_hint_visible = $is_answer_extra_hint_visible = false;
                @endphp
                @if (isset($quiz_details->question[0]))
                @php
                $answer_keys = html_entity_decode($quiz_details->question[0]->content);
                $answer_keys = json_decode($answer_keys);

                $answer_hint_title = $answer_keys->answer_hint_title;
                $is_answer_hint_visible = $answer_keys->is_answer_hint_visible;
                $answer_title = $answer_keys->answer_title;
                $answer_extra_hint_title = $answer_keys->answer_extra_hint_title;
                $is_answer_extra_hint_visible = $answer_keys->is_answer_extra_hint_visible;
                @endphp
                @endif -->
                <div class="md:p-2 grid gap-4 sm:grid-cols-1 md:grid-cols-3 lg:grid-cols-3">
                    <div class="flex-col">
                        <RichCheckbox label="Easy" id="easy" v-model="quizData.easy">
                            <dl class="font-normal">
                                <dd>- Wild guess option</dd>
                            </dl>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for easy level" v-model="quizData.points_easy" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Medium" id="medium" v-model="quizData.medium">
                            <dl class="font-normal">
                                <dd>- Hint skip option available</dd>
                            </dl>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for medium level" v-model="quizData.points_medium" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Hard" id="hard" v-model="quizData.hard">
                            <dl class="font-normal">
                                <dd>- Need to follow the order strictly</dd>
                            </dl>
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
                        <InputField label="Hint" v-model="quizData.answer_hint_title" />
                        <SingleCheckboxField label="Make the hints column visible"
                            v-model="quizData.is_answer_hint_visible" />
                    </div>
                    <div class="flex-col">
                        <InputField label="Answer" v-model="quizData.answer_title" />
                    </div>
                    <div class="flex-col">
                        <InputField label="Extra hint" v-model="quizData.answer_extra_hint_title" />
                        <SingleCheckboxField label="Make the extra hint column visible"
                            v-model="quizData.is_answer_extra_hint_visible" />
                    </div>
                </div>

                <div class="quiz-gat-block accordion-block">
                    <hr class="mb-6 mx-2 border-t-4 border-blue-800">
                    <div class="mb-4 md:pl-2">
                        <h1 class="text-xl font-bold">Answer details</h1>
                    </div>

                    <!-- @php $counter = 1; @endphp
                    @if ($answer_keys)
                    <input type="hidden" name="question_id" value="{{ $quiz_details->question[0]->id }}">
                    @if ($answer_keys->answers)
                    @foreach ($answer_keys->answers as $key => $answer)
                    @php $counter = $key + 1; @endphp
                    <x-quiz-gat-block :counter="$counter" :answer_keys="$answer" />
                    @endforeach
                    @endif
                    @else
                    <x-quiz-gat-block counter="1" />
                    @endif -->
                </div>
                <!-- <x-button button_type="custom" id="load-gat-block" :current_cnt="$counter"
                    custom_class="mt-3">+ADD</x-button> -->
            </div>

            <div class="flex justify-end gap-4 mt-5">
                <ButtonSecondary customClass="md:w-auto w-1/3">DRAFT</ButtonSecondary>
                <div class="md:w-1/4 w-2/3">
                    <ButtonPrimary customClass="w-full">SAVE CHANGES</ButtonPrimary>
                </div>
            </div>
            <!-- <div id="hidden-qa-block" class="hidden">
            <x-quiz-qa-block :options_count=" $quiz_details -> options_count " />
        </div>
        <div id="hidden-ip-block" class="hidden">
            <x-quiz-ip-block />
        </div> -->
            <!-- <div id="hidden-gat-block" class="hidden">
            <x-quiz-gat-block />
        </div> -->
            <!-- @if ($quiz_details->mc_rich_question)
    <x-ck-editor edit_module="quiz" />
    @endif -->
        </div>
    </div>
</template>