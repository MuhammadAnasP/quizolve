<script setup>
import { ref, reactive, onMounted } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useAuthStore } from '../../store/authStore';
import { getTimes } from '../../utils/utils';

import InputField from '../../components/InputField.vue';
import SelectField from '../../components/SelectField.vue';
import TextareaField from '../../components/TextareaField.vue';
import SingleCheckboxField from '../../components/SingleCheckboxField.vue';
import SingleRadioField from '../../components/SingleRadioField.vue';
import RichCheckbox from '../../components/RichCheckbox.vue';
import InputSearchField from '../../components/InputSearchField.vue';
import ButtonPrimary from '../../components/ButtonPrimary.vue';
import ButtonSecondary from '../../components/ButtonSecondary.vue';
import Accordion from '../../components/Accordion.vue';
import Loader from '../../components/Loader.vue';
import ButtonLoader from '../../components/ButtonLoader.vue';
import RichTextEditor from '../../components/RichTextEditor.vue';
import Copy from '../../components/icons/Copy.vue';
import Tick from '../../components/icons/Tick.vue';
import Unlock from '../../components/icons/Unlock.vue';
import Lock from '../../components/icons/Lock.vue';

const authStore = useAuthStore();

const router = useRouter();
const route = useRoute();
const quizId = Number(route.params.id);

const quizData = reactive({
    category_id: '',
    title: '',
    description: '',
    type: '',
    options_count: 4,
    max_attempts: '',
    time: '',
    shuffle_question: false,
    level_one: '',
    level_two: '',
    level_three: '',
    level_four: '',
    points_eligibility: false,
    points_level_one: '',
    points_level_two: '',
    points_level_three: '',
    points_level_four: '',
    points_drop_percentage: '',
    featured: false,
    private: false,
    hide_results: false,
    locked: false,
    configuration: {
        locked_message: 'This quiz is currently not available for participation.',
        is_answer_hint_visible: false,
        answer_hint_title: '',
        answer_title: '',
        is_answer_extra_hint_visible: false,
        answer_extra_hint_title: '',
    },
    tags: '',
    gat_data: {
        questions: []
    },
    mto_data: {
        questions: []
    },
    ip_data: {
        questions: []
    }
});

const quizDetails = ref({});
const categories = ref({});
const selectedSubcategories = ref([]);
const prefilledSubcategoryOptions = ref([]);
const isLoading = ref(true);
const isSaveButtonLoading = ref(false);
const isDraftButtonLoading = ref(false);
const isLockButtonLoading = ref(false);
const linkCopied = ref(false);

const errors = ref({});

const titleRef = ref(null);
const categoryRef = ref(null);
const timeRef = ref(null);

const currentDragIndex = ref(null);

const onDragStart = (index) => {
    currentDragIndex.value = index;
};

const onDragOver = (event, index) => {
    event.preventDefault();
};

const onDrop = (event, targetIndex) => {
    event.preventDefault();

    if (currentDragIndex.value === null || currentDragIndex.value === targetIndex) {
        currentDragIndex.value = null;
        return;
    }

    let questionsArray;
    switch (quizData.type) {
        case 'guess_and_type':
            questionsArray = quizData.gat_data.questions;
            break;
        case 'multiple_options':
            questionsArray = quizData.mto_data.questions;
            break;
        case 'items_pick':
            questionsArray = quizData.ip_data.questions;
            break;
        default:
            currentDragIndex.value = null;
            return;
    }

    const itemToMove = questionsArray[currentDragIndex.value];
    questionsArray.splice(currentDragIndex.value, 1);
    questionsArray.splice(targetIndex, 0, itemToMove);

    currentDragIndex.value = null;
};

const onDragEnd = () => {
    currentDragIndex.value = null;
};

const addGatItem = () => {
    quizData.gat_data.questions.push({
        title: '',
        content: {
            hint: '',
            answer: '',
            extra_match: '',
            extra_hint: ''
        }
    });
}

const addMtoItem = () => {
    quizData.mto_data.questions.push({
        title: '',
        content: Array.from({ length: quizData.options_count }, () => ({
            label: '',
            value: '',
            is_correct: false
        }))
    });
}

const addIpItem = () => {
    quizData.ip_data.questions.push({
        title: '',
        content: ''
    });
}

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

const validateForm = () => {
    errors.value = {};

    let firstInvalidField = null;

    if (!quizData.title || !quizData.title.trim()) {
        errors.value.title = ['Title is required.'];
        if (!firstInvalidField) firstInvalidField = titleRef;
    }

    if (!quizData.category_id) {
        errors.value.category_id = ['Category is required.'];
        if (!firstInvalidField) firstInvalidField = categoryRef;
    }

    if (!quizData.time) {
        errors.value.time = ['Time is required.'];
        if (!firstInvalidField) firstInvalidField = timeRef;
    }

    if (firstInvalidField?.value?.focus) {
        const el = firstInvalidField.value;

        el.$el?.scrollIntoView?.({ behavior: 'smooth', block: 'center' });
        setTimeout(() => el.focus(), 200);
    }

    return Object.keys(errors.value).length === 0;
};

const doUpdateQuiz = async (type = 'save') => {
    if (!validateForm()) return;

    let button = isSaveButtonLoading;
    if ('draft' === type) {
        button = isDraftButtonLoading;
        quizData.draft_quiz = true;
    }
    quizData.subcategories = selectedSubcategories.value;
    button.value = true;
    try {
        const response = await axios.post(`/quizzes/${quizId}/edit`, quizData);
        if (response.status === 201) {
            if (authStore.userData.is_admin) {
                router.push(`/dashboard`);
            } else {
                router.push(`/contributions/quiz/${quizId}`);
            }
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors;
        } else {
            console.error('Quiz updation failed: ', error);
        }
    }
    button.value = false;
}

const deleteItem = (key) => {
    switch (quizData.type) {
        case 'guess_and_type':
            quizData.gat_data.questions.splice(key, 1);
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

const createSlug = (text) => {
    return text.toString().toLowerCase().trim().replace(/[^a-z0-9\s-]/g, '').replace(/\s+/g, '-').replace(/-+/g, '-');
}

const getLink = () => {
    return window.location.origin + '/quiz/play/' + quizDetails.value.display_id + '/' + createSlug(quizData.title);
}

const copyLink = async () => {
    try {
        await navigator.clipboard.writeText(getLink());
        linkCopied.value = true;

        setTimeout(() => linkCopied.value = false, 2000);
    } catch (err) {
        console.error('Failed to copy:', err);
    }
}

const lockOrUnlokQuiz = async (flag) => {
    isLockButtonLoading.value = true;
    try {
        await axios.post(`/quizzes/${quizId}/lock-unlock`, { flag });
        quizData.locked = flag;
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors;
        } else {
            console.error('Quiz lock unlock updation failed: ', error);
        }
    }
    isLockButtonLoading.value = false;
}

onMounted(async () => {
    try {
        const response = await axios.get(`/quizzes/${quizId}/edit`);
        quizDetails.value = response.data.quiz_details;

        const selected = quizDetails.value.subcategory.map(item => ({
            id: item.id,
            title: item.title
        }));

        selectedSubcategories.value = selected.map(item => item.id);
        prefilledSubcategoryOptions.value = selected;

        const isNewQuiz = quizDetails.value.time.length === 0;

        if ('guess_and_type' === quizDetails.value.type) {
            quizData.gat_data.questions = quizDetails.value.question
                .sort((a, b) => a.display_order - b.display_order)
                .map((question) => {
                    return {
                        id: question.id,
                        title: question.title,
                        content: JSON.parse(question.content)
                    };
                });
        } else if ('multiple_options' === quizDetails.value.type) {
            quizData.mto_data.questions = quizDetails.value.question
                .sort((a, b) => a.display_order - b.display_order)
                .map((question) => {
                    return {
                        id: question.id,
                        title: question.title,
                        content: JSON.parse(question.content)
                    };
                });
        } else if ('items_pick' === quizDetails.value.type) {
            quizData.ip_data.questions = quizDetails.value.question
                .sort((a, b) => a.display_order - b.display_order)
                .map((question) => {
                    return {
                        id: question.id,
                        title: question.title,
                        content: JSON.parse(question.content)
                    };
                });
        }

        quizData.category_id = quizDetails.value.category_id;
        quizData.title = quizDetails.value.title;
        quizData.description = quizDetails.value.description;
        quizData.type = quizDetails.value.type;
        quizData.options_count = quizDetails.value.options_count;
        quizData.max_attempts = -1 !== quizDetails.value.max_attempts ? quizDetails.value.max_attempts : '';
        quizData.time = quizDetails.value.time;
        quizData.shuffle_question = quizDetails.value.shuffle_question ? true : false;

        quizData.level_one = quizDetails.value.level_one || isNewQuiz ? true : false;
        quizData.level_two = quizDetails.value.level_two || isNewQuiz ? true : false;
        quizData.level_three = quizDetails.value.level_three || isNewQuiz ? true : false;
        quizData.level_four = quizDetails.value.level_four || isNewQuiz ? true : false;

        quizData.points_eligibility = quizDetails.value.points_eligibility ? true : false;

        quizData.points_level_one = quizDetails.value.points_level_one;
        quizData.points_level_two = quizDetails.value.points_level_two;
        quizData.points_level_three = quizDetails.value.points_level_three;
        quizData.points_level_four = quizDetails.value.points_level_four;

        quizData.points_drop_percentage = quizDetails.value.points_drop_percentage;

        quizData.featured = quizDetails.value.featured ? true : false;
        quizData.private = quizDetails.value.private ? true : false;
        quizData.hide_results = quizDetails.value.hide_results ? true : false;
        quizData.locked = quizDetails.value.locked ? true : false;

        if (quizDetails.value.configuration !== null) {
            quizData.configuration = JSON.parse(quizDetails.value.configuration);
            if (!quizData.configuration.locked_message) {
                quizData.configuration.locked_message = 'This quiz is currently not available for participation.';
            }
        }

        quizData.tags = quizDetails.value.tags;

        categories.value = response.data.categories.reduce((acc, item) => {
            acc[item.id] = item.title;
            return acc;
        }, {});

        isLoading.value = false;
    } catch (error) {
        console.error('Error fetching quiz data: ', error);
    }
});
</script>

<template>
    <Loader v-if="isLoading" />
    <div v-else>
        <h1 class="text-3xl mb-5">
            {{ 'draft' === quizDetails.status ? 'Setup' : 'Edit' }} quiz
        </h1>
        <div class="bg-gray-50 border-2 border-blue-800 px-2 py-5 rounded-md">
            <div class="lg:flex justify-between">
                <h2 class="text-xl font-bold lg:mb-4 lg:pl-2">General information</h2>
                <h2 class="text-sm font-semibold mb-4 lg:pr-2">
                    {{ quizDetails.type.toUpperCase().replace(/_/g, ' ') }}
                </h2>
            </div>

            <div class="lg:flex">
                <InputField class="flex-1 lg:flex-none lg:w-1/2 lg:p-2" label="Title" v-model="quizData.title"
                    ref="titleRef" :errors="errors.title" />
                <SelectField class="flex-1 lg:flex-none lg:w-1/4 lg:p-2" label="Category" v-model="quizData.category_id"
                    ref="categoryRef" :options="categories" :errors="errors.category_id" />
                <SelectField class="flex-1 lg:flex-none lg:w-1/4 lg:p-2" label="Time" v-model="quizData.time"
                    ref="timeRef" :options="getTimes()" :errors="errors.time" />
            </div>

            <TextareaField class="flex-1 lg:flex-none lg:w-full lg:p-2" label="Description (maximum 1000 characters)"
                v-model="quizData.description" />

            <div v-if="authStore.userData.is_admin" class="lg:pl-2">
                <SingleCheckboxField label="Make this quiz as featured"
                    extraLabel="Quiz will be displayed in the featured list." v-model="quizData.featured" />
            </div>

            <div class="lg:pl-2">
                <div
                    class="my-3 lg:mr-2 flex flex-col lg:flex-row lg:items-center border-2 border-blue-800 p-5 rounded-md">
                    <p class="text-blue-700 font-bold text-xs lg:text-lg break-all w-full">
                        {{ getLink() }}
                    </p>
                    <div class="flex gap-3 mt-3 lg:mt-0 lg:ml-auto">
                        <Tick v-if="linkCopied" />
                        <Copy v-else @click="copyLink" class="cursor-pointer" />
                    </div>
                </div>
            </div>

            <hr class="mb-6 lg:mx-2 border-t-4 border-blue-800">
            <div class="mb-4 lg:pl-2">
                <h1 class="text-xl font-bold">Advanced settings</h1>
            </div>

            <div class="lg:pl-2">
                <SingleCheckboxField label="Shuffle questions for each plays"
                    extraLabel="The order of questions will be randomized each time a user starts the quiz."
                    v-model="quizData.shuffle_question" />

                <p class="mb-3 text-sm font-semibold text-slate-400">NOTE:
                    "Shuffle questions for each plays" setting is ignored for Guess and Type quizzes if no hint or extra
                    hint is provided.</p>

                <SingleCheckboxField label="Make this quiz eligble for points"
                    extraLabel="Players will earn points for completing this quiz, based on their performance."
                    v-model="quizData.points_eligibility" />
            </div>

            <div class="lg:flex">
                <InputField label="Quiz maximum attempts per user (Leave this field blank for unlimited attempts)"
                    class="flex-1 lg:flex-none lg:w-1/4 lg:p-2" v-model="quizData.max_attempts" />

                <p class="mb-3 text-sm font-semibold text-slate-400 lg:hidden">NOTE: For private quizzes, set
                    "Quiz maximum attempts per user" to 1 to allow only a single attempt per user.</p>

                <SelectField class="flex-1 lg:flex-none lg:w-1/4 lg:p-2 mb-3"
                    label="Points drop percentage per attempts (Set to 0% to award full points on all attempts)"
                    :options="{ 100: '100%', 75: '75%', 50: '50%', 25: '25%', 0: '0%' }"
                    v-model="quizData.points_drop_percentage" />
            </div>

            <p class="px-2 mb-3 text-sm font-semibold text-slate-400 hidden lg:block">NOTE: For private quizzes, set
                "Quiz maximum attempts per user" to 1 to allow only a single attempt per user.</p>

            <div class="lg:pl-2">
                <div v-if="'draft' === quizDetails.status"
                    class="my-3 lg:mr-2 lg:flex lg:flex-row items-center justify-between border-2 border-blue-800 p-5 rounded-md">
                    <div>
                        <p v-if="quizData.locked"
                            class="flex items-center gap-1 text-blue-700 text-xs lg:text-lg font-bold">
                            Status:
                            <Lock /> Locked —
                            <span class="text-red-500">
                                Publish the quiz to manage this option.
                            </span>
                        </p>
                        <p v-else class="flex items-center gap-1 text-blue-700 text-xs lg:text-lg font-bold">
                            Status:
                            <Unlock /> Unlocked —
                            <span class="text-red-500">
                                Publish the quiz to manage this option.
                            </span>
                        </p>
                    </div>
                </div>
                <div v-else
                    class="my-3 lg:mr-2 lg:flex lg:flex-row items-center justify-between border-2 border-blue-800 p-5 rounded-md">
                    <div>
                        <p v-if="quizData.locked"
                            class="flex items-center gap-1 text-blue-700 text-xs lg:text-lg font-bold">
                            Status:
                            <Lock /> Locked — <span class="text-red-500">Users cannot take this quiz.</span>
                            <span class="hidden lg:block">Click "Unlock" to enable access</span>
                        </p>
                        <p v-else class="flex items-center gap-1 text-blue-700 text-xs lg:text-lg font-bold">
                            Status:
                            <Unlock /> Unlocked — <span class="text-green-500">Users can take this quiz.</span>
                            <span class="hidden lg:block">Click "Lock" to disable access</span>
                        </p>
                        <p class="text-sm font-semibold text-slate-400">
                            NOTE: This setting allows you to restrict quiz access as needed.
                            For private quizzes, participants' attempts will remain hidden from their participation
                            history until the quiz is locked (concluded). This prevents users from reviewing and sharing
                            answers before the quiz officially ends.
                        </p>
                    </div>
                    <div class="mt-4 lg:mt-0">
                        <ButtonSecondary @click="lockOrUnlokQuiz(!quizData.locked)"
                            :customClass="`text-${quizData.locked ? 'green' : 'red'}-500`">
                            <span v-if="!isLockButtonLoading">{{ quizData.locked ? 'Unlock' : 'Lock' }} quiz?</span>
                            <ButtonLoader size="5" v-else />
                        </ButtonSecondary>
                    </div>
                </div>
                <TextareaField class="lg:mr-2" label="Locked quiz message (Visible to participants)"
                    v-model="quizData.configuration.locked_message" />
            </div>

            <hr class="mb-6 lg:mx-2 border-t-4 border-blue-800">
            <div class="mb-4 lg:pl-2">
                <h1 class="text-xl font-bold">Private quiz settings</h1>
            </div>

            <div class="lg:pl-2">
                <SingleCheckboxField label="Mark this as a private quiz"
                    extraLabel="A link will be provided to access private quizzes. You can share this link to the players/contestants."
                    v-model="quizData.private" />
                <SingleCheckboxField label="Hide all quiz results and feedback"
                    extraLabel="Hides scores and correct answers during and after the quiz. Results are shown only after official publishing. Recommended to discourage answer sharing."
                    v-model="quizData.hide_results" />
            </div>

            <hr class="mb-6 lg:mx-2 border-t-4 border-blue-800">
            <div class="mb-4 lg:pl-2">
                <h1 class="text-xl font-bold">Quiz subcategories</h1>
            </div>

            <div class="lg:p-2">
                <InputSearchField v-model="selectedSubcategories" :prefill-options="prefilledSubcategoryOptions"
                    api-endpoint="/api/subcategories" placeholder="Search subcategories"
                    inputClass="subcategory-search-input" />
            </div>

            <hr class="mb-6 lg:mx-2 border-t-4 border-blue-800">
            <div class="mb-4 lg:pl-2">
                <h1 class="text-xl font-bold">Quiz tags and keywords</h1>
                <p class="font-semibold text-sm text-slate-400">Use "|" to separate items (maximum 400 characters).</p>
            </div>

            <div class="lg:p-2">
                <TextareaField v-model="quizData.tags" />
            </div>

            <hr class="mb-6 lg:mx-2 border-t-4 border-blue-800">
            <div class="mb-4 lg:pl-2">
                <h1 class="text-xl font-bold">Difficulty levels</h1>
                <p class="font-semibold text-sm text-slate-400">
                    Click to select or unselect. Atleast one difficulty level required.
                </p>
            </div>

            <div v-if="'multiple_options' === quizDetails.type || 'items_pick' === quizDetails.type">
                <div class="lg:p-2 grid gap-4 sm:grid-cols-1 lg:grid-cols-2 lg:grid-cols-4">
                    <div class="flex-col">
                        <RichCheckbox label="Level 1" id="level_one" v-model="quizData.level_one">
                            <div class="flex justify-between items-center">
                                <dl class="font-normal">
                                    <dd>- Question skip option <span class="font-bold text-green-500">available</span>
                                    </dd>
                                    <dd>- Wrong answers <span class="font-bold text-green-500">will not end</span> the
                                        quiz
                                    </dd>
                                </dl>
                                <p class="p-3 bg-blue-300 rounded-md"></p>
                            </div>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for level 1" v-model="quizData.points_level_one" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Level 2" id="level_two" v-model="quizData.level_two">
                            <div class="flex justify-between items-center">
                                <dl class="font-normal">
                                    <dd>- Question skip option <span class="font-bold text-red-500">not available</span>
                                    </dd>
                                    <dd>- Wrong answers <span class="font-bold text-green-500">will not end</span> the
                                        quiz
                                    </dd>
                                </dl>
                                <p class="p-3 bg-blue-500 rounded-md"></p>
                            </div>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for level 2" v-model="quizData.points_level_two" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Level 3" id="level_three" v-model="quizData.level_three">
                            <div class="flex justify-between items-center">
                                <dl class="font-normal">
                                    <dd>- Question skip option <span class="font-bold text-green-500">available</span>
                                    </dd>
                                    <dd>- Wrong answers <span class="font-bold text-red-500">will end</span> the quiz
                                    </dd>
                                </dl>
                                <p class="p-3 bg-blue-700 rounded-md"></p>
                            </div>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for level 3"
                            v-model="quizData.points_level_three" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Level 4" id="level_four" v-model="quizData.level_four">
                            <div class="flex justify-between items-center">
                                <dl class="font-normal">
                                    <dd>- Question skip option <span class="font-bold text-red-500">not available</span>
                                    </dd>
                                    <dd>- Wrong answers <span class="font-bold text-red-500">will end</span> the quiz
                                    </dd>
                                </dl>
                                <p class="p-3 bg-blue-900 rounded-md"></p>
                            </div>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for level 4" v-model="quizData.points_level_four" />
                    </div>
                </div>

                <hr class="mb-6 lg:mx-2 border-t-4 border-blue-800">

                <div v-if="'multiple_options' === quizDetails.type">
                    <h2 class="text-xl font-bold mb-4 lg:pl-2">Questions and answers</h2>
                    <Accordion v-for="(mtoQuestion, key) in quizData.mto_data.questions" :key="key"
                        :title="generateAccordionTitle(mtoQuestion.title, key)" :isOpen="'' === mtoQuestion.title"
                        @delete-icon-clicked="deleteItem(key)" @drag-start="onDragStart(key)"
                        @drag-over="(event) => onDragOver(event, key)" @drag-end="onDragEnd"
                        @drop="(event) => onDrop(event, key)">
                        <div>
                            <RichTextEditor v-if="quizDetails.rich_question" v-model="mtoQuestion.title" />
                            <TextareaField v-else class="w-full" label="Question" v-model="mtoQuestion.title" />
                            <div v-for="(mtoQuestionOption, optionKey) in mtoQuestion.content" class="flex"
                                :key="optionKey">
                                <InputField class="flex-1" :placeholder="'Answer ' + (optionKey + 1)"
                                    v-model="mtoQuestionOption.label" />
                                <SingleRadioField class="w-1/6 p-2" v-model="mtoQuestionOption.is_correct"
                                    :name="'is_correct' + key" :value="true"
                                    label="<span class='hidden lg:inline'>Mark as correct option</span>"
                                    @update:is_correct="updateMtoCorrectAnswer(mtoQuestion, optionKey)" />
                            </div>
                        </div>
                    </Accordion>
                    <ButtonSecondary @click="addMtoItem" class="lg:mx-2 my-2">+ADD</ButtonSecondary>
                </div>

                <div v-else>
                    <div class="quiz-ip-block accordion-block">
                        <h2 class="text-xl font-bold mb-4 lg:pl-2">Questions and answers</h2>
                        <Accordion v-for="(ipQuestion, key) in quizData.ip_data.questions" :key="key"
                            :title="generateAccordionTitle(ipQuestion.title, key)" :isOpen="'' === ipQuestion.title"
                            @delete-icon-clicked="deleteItem(key)" @drag-start="onDragStart(key)"
                            @drag-over="(event) => onDragOver(event, key)" @drag-end="onDragEnd"
                            @drop="(event) => onDrop(event, key)">
                            <TextareaField class="w-full" label="Question" v-model="ipQuestion.title" />
                            <TextareaField class="w-full" label='Answers (Use "|" to separate items)'
                                v-model="ipQuestion.content" />
                        </Accordion>
                    </div>
                    <ButtonSecondary @click="addIpItem" class="lg:mx-2 my-2">+ADD</ButtonSecondary>
                </div>
            </div>

            <div v-else-if="'guess_and_type' === quizData.type">
                <div class="lg:p-2 grid gap-4 sm:grid-cols-1 lg:grid-cols-2 lg:grid-cols-4">
                    <div class="flex-col">
                        <RichCheckbox label="Level 1" id="level_one" v-model="quizData.level_one">
                            <div class="flex justify-between">
                                <dl class="font-normal">
                                    <dd>- Wild guess option</dd>
                                </dl>
                                <p class="p-3 bg-blue-300 rounded-md"></p>
                            </div>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for level 1" v-model="quizData.points_level_one" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Level 2" id="level_two" v-model="quizData.level_two">
                            <div class="flex justify-between">
                                <dl class="font-normal">
                                    <dd>- Hint skip option available</dd>
                                </dl>
                                <p class="p-3 bg-blue-500 rounded-md"></p>
                            </div>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for level 2" v-model="quizData.points_level_two" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Level 3" id="level_three" v-model="quizData.level_three">
                            <div class="flex justify-between">
                                <dl class="font-normal">
                                    <dd>- Need to follow the order strictly</dd>
                                </dl>
                                <p class="p-3 bg-blue-700 rounded-md"></p>
                            </div>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for level 3"
                            v-model="quizData.points_level_three" />
                    </div>
                    <div class="flex-col">
                        <RichCheckbox label="Level 4" id="level_four" v-model="quizData.level_four">
                            <div class="flex justify-between">
                                <dl class="font-normal">
                                    <dd>- Need to submit correct answer</dd>
                                </dl>
                                <p class="p-3 bg-blue-900 rounded-md"></p>
                            </div>
                        </RichCheckbox>
                        <InputField type="number" label="Max points for level 4" v-model="quizData.points_level_four" />
                    </div>
                </div>

                <hr class="mb-6 lg:mx-2 border-t-4 border-blue-800">
                <div class="mb-4 lg:pl-2">
                    <h1 class="text-xl font-bold">Heading settings</h1>
                </div>

                <div class="lg:p-2 grid gap-4 sm:grid-cols-1 lg:grid-cols-3 lg:grid-cols-3">
                    <div class="flex-col">
                        <InputField label="Hint" v-model="quizData.configuration.answer_hint_title" />
                        <SingleCheckboxField label="Make the hints column visible"
                            v-model="quizData.configuration.is_answer_hint_visible" />
                    </div>
                    <div class="flex-col">
                        <InputField label="Answer" v-model="quizData.configuration.answer_title" />
                    </div>
                    <div class="flex-col">
                        <InputField label="Extra hint" v-model="quizData.configuration.answer_extra_hint_title" />
                        <SingleCheckboxField label="Make the extra hint column visible"
                            v-model="quizData.configuration.is_answer_extra_hint_visible" />
                    </div>
                </div>

                <div class="quiz-gat-block accordion-block">
                    <hr class="mb-6 lg:mx-2 border-t-4 border-blue-800">
                    <div class="mb-4 lg:pl-2">
                        <h1 class="text-xl font-bold">Answer details</h1>
                    </div>

                    <Accordion v-for="(gatAnswer, key) in quizData.gat_data.questions" :key="key"
                        :title="generateAccordionTitle(gatAnswer.content.answer, key)"
                        :isOpen="'' === gatAnswer.content.answer" @delete-icon-clicked="deleteItem(key)"
                        @drag-start="onDragStart(key)" @drag-over="(event) => onDragOver(event, key)"
                        @drag-end="onDragEnd" @drop="(event) => onDrop(event, key)">
                        <div class="lg:flex">
                            <InputField class="flex-1 lg:flex-none lg:w-1/4 lg:p-2" label="Hint"
                                v-model="gatAnswer.content.hint" />
                            <InputField class="flex-1 lg:flex-none lg:w-1/4 lg:p-2" label="Answer"
                                v-model="gatAnswer.content.answer"
                                @input="gatAnswer.title = gatAnswer.content.answer" />
                            <InputField class="flex-1 lg:flex-none lg:w-1/4 lg:p-2" label="Extra match"
                                v-model="gatAnswer.content.extra_match" />
                            <InputField class="flex-1 lg:flex-none lg:w-1/4 lg:p-2" label="Extra hint"
                                v-model="gatAnswer.content.extra_hint" />
                        </div>
                    </Accordion>
                    <ButtonSecondary @click="addGatItem" class="lg:mx-2 my-2">+ADD</ButtonSecondary>
                </div>
            </div>

            <div class="flex justify-end gap-4 mt-5 lg:px-2">
                <ButtonSecondary @click="doUpdateQuiz('draft')" customClass="lg:w-auto w-1/3">
                    <span v-if="!isDraftButtonLoading">Draft</span>
                    <ButtonLoader v-else />
                </ButtonSecondary>
                <div class="lg:w-1/4 w-2/3">
                    <ButtonPrimary @click="doUpdateQuiz()" customClass="w-full">
                        <span v-if="!isSaveButtonLoading">
                            {{ 'draft' === quizDetails.status ? 'Publish' : 'Save changes' }}
                        </span>
                        <ButtonLoader v-else />
                    </ButtonPrimary>
                </div>
            </div>
        </div>
    </div>
</template>