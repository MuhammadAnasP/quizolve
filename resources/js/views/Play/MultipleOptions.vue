<script setup>
import { ref, reactive, computed, onMounted } from 'vue';
import { useAuthStore } from '../../store/authStore';

import ButtonSecondary from '../../components/ButtonSecondary.vue';
import LoginModal from '../../components/LoginModal.vue';
import Shuffle from '../../components/icons/Shuffle.vue';
import Settings from '../../components/icons/Settings.vue';
import Loader from '../../components/Loader.vue';
import SubmissionModal from '../../components/SubmissionModal.vue';
import SettingsModal from '../../components/SettingsModal.vue';
import GiveUpModal from '../../components/GiveUpModal.vue';

const emits = defineEmits();
const authStore = useAuthStore();

const props = defineProps({
    quizDetails: Object,
    userPreferences: String,
    maxAttempted: Boolean
});

const quizConfiguration = ref({});
const difficultyLevel = ref('');
const questionCount = ref(0);
const quizTotalTime = ref(props.quizDetails.time);
const isTimeIncreased = ref(false);

const attended = ref([]);
const userResult = ref({});
const currentIndex = ref(0);
const currentItem = ref({});
const currentItemOptions = ref({});
const currentSelectedValue = ref('');
const userScore = ref(0);
const userSelections = ref({});
const userAnswers = ref({});
const questionIdOrder = ref([]);

const levelUpInfo = ref({});
const submissionType = ref('completed_all');
const isSubmissionLoading = ref(false);
const showSubmissionModal = ref(false);

const showLoginModal = ref(false);
const showSettingsModal = ref(false);
const showGiveUpModal = ref(false);

const quizStatus = reactive({
    notStarted: true,
    onGoing: false,
    concluded: false
});

const changeSettings = () => {
    if (authStore.isLoggedIn) {
        showSettingsModal.value = true;
    } else {
        showLoginModal.value = true;
    }
}

const updateTime = (time) => {
    quizTotalTime.value = time;
    timeRemaining.value = time * 1000;

    isTimeIncreased.value = Number(quizTotalTime.value) > Number(props.quizDetails.time);
}

const startQuiz = () => {
    quizStatus.notStarted = false;
    quizStatus.onGoing = true;
    emits('quiz-started');
    startCountDown();
    setupQuestion();
}

let timer = null;
let endTime = ref(0);

const timeRemaining = ref(quizTotalTime.value * 1000);

const startCountDown = () => {
    endTime.value = new Date().getTime() + (quizTotalTime.value * 1000);
    timeRemaining.value = endTime.value - new Date().getTime();
    timer = setInterval(updateCountdown, 100);
}

const updateCountdown = () => {
    const now = new Date().getTime();
    timeRemaining.value = endTime.value - now;

    if (quizStatus.concluded) {
        clearInterval(timer);
        return;
    }

    if (timeRemaining.value <= 0) {
        timeRemaining.value = 0;
        clearInterval(timer);
        submitQuizResults('timeout');
        return;
    }
}

const formattedTime = computed(() => {
    const minutes = Math.floor(timeRemaining.value / (1000 * 60));
    const seconds = Math.floor((timeRemaining.value % (1000 * 60)) / 1000);
    return `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
});

const timerStyle = computed(() => {
    const minutes = Math.floor(timeRemaining.value / (1000 * 60));
    const seconds = Math.floor((timeRemaining.value % (1000 * 60)) / 1000);
    return {
        color: (minutes === 0 && seconds < 10) ? 'red' : (isTimeIncreased.value ? 'orange' : 'black')
    };
});

const shouldHideResults = computed(() => {
    // Temp fix for initial release.
    return false;

    if (authStore.isLoggedIn) {
        return props.quizDetails.hide_results;
    }

    if (props.quizDetails.hide_results) {
        return true;
    }

    return props.quizDetails.points_eligibility === 1;
});

const selectOption = (option) => {
    currentSelectedValue.value = option.value;
    attended.value.push(currentIndex.value);
    userSelections.value[currentIndex.value] = option.value;
    userAnswers.value[currentItem.value.id] = option.value;

    if (option.is_correct) {
        userScore.value++;
        userResult.value[currentItem.value.id] = 'true';
    } else {
        userResult.value[currentItem.value.id] = 'false';
        if (difficultyLevel.value === 'level_three' || difficultyLevel.value === 'level_four') {
            setTimeout(() => {
                submitQuizResults('wrong_answer');
            }, 500);
            return;
        }
    }

    if (attended.value.length === questionCount.value) {
        setTimeout(() => {
            submitQuizResults();
        }, 500);
        return;
    }
    setTimeout(() => {
        nextQuestion();
    }, 500);
}

const isSelected = (option) => {
    return currentSelectedValue.value === option.value;
}

const previousQuestion = () => {
    do {
        currentIndex.value = (currentIndex.value - 1 + questionCount.value) % questionCount.value;
    } while (attended.value.includes(currentIndex.value));
    setupQuestion();
}

const nextQuestion = () => {
    do {
        currentIndex.value = (currentIndex.value + 1) % questionCount.value;
    } while (attended.value.includes(currentIndex.value));
    setupQuestion();
}

const previousQuestionResult = () => {
    currentIndex.value = (currentIndex.value - 1 + questionCount.value) % questionCount.value;
    setupQuestion();
}

const nextQuestionResult = () => {
    currentIndex.value = (currentIndex.value + 1) % questionCount.value;
    setupQuestion();
}

const getOptionClass = (option) => {
    const selected = userSelections.value[currentIndex.value];

    if (!selected) {
        return option.is_correct ? 'bg-red-500 text-white' : 'bg-gray-200';
    }

    if (option.value === selected) {
        return option.is_correct ? 'bg-green-500 text-white' : 'bg-red-500 text-white';
    }

    return option.is_correct ? 'bg-green-500 text-white' : 'bg-gray-200';
}

const setupQuestion = () => {
    currentItem.value = props.quizDetails.question[currentIndex.value];
    currentItemOptions.value = JSON.parse(currentItem.value.content);
}

const submitQuizResults = async (type = 'completed_all') => {
    showGiveUpModal.value = false;
    submissionType.value = type;

    quizStatus.onGoing = false;
    isSubmissionLoading.value = true;

    const quizResults = {
        quiz_id: props.quizDetails.id,
        difficulty_level: difficultyLevel.value,
        user_score: userScore.value,
        total_score: questionCount.value,
        user_time: quizTotalTime.value - Math.floor(timeRemaining.value / 1000),
        user_time_ms: quizTotalTime.value * 1000 - timeRemaining.value,
        total_time: quizTotalTime.value,
        time_increased: isTimeIncreased.value,
        result: userResult.value,
        answers: userAnswers.value,
        display_order: questionIdOrder.value
    };

    try {
        const response = await axios.post(`/quizzes/${props.quizDetails.display_id}/submit`, quizResults);
        if (response.status === 201) {
            emits('quiz-submitted');
            levelUpInfo.value = response.data.data;
        }
    } catch (error) {
        console.error('quiz submission failed: ', error);
    }

    isSubmissionLoading.value = false;
    quizStatus.concluded = true;
    showSubmissionModal.value = true;
}

const shuffleArray = (array) => {
    for (let i = array.length - 1; i > 0; i--) {
        const j = Math.floor(Math.random() * (i + 1));
        [array[i], array[j]] = [array[j], array[i]];
    }
    return array;
}

onMounted(async () => {
    quizConfiguration.value = JSON.parse(props.quizDetails.configuration);

    difficultyLevel.value = authStore.isLoggedIn ? JSON.parse(props.userPreferences).default_difficulty_level : 'level_one';

    if (!props.quizDetails[difficultyLevel.value]) {
        const levelList = ['level_one', 'level_two', 'level_three', 'level_four'];
        difficultyLevel.value = levelList.find(item => props.quizDetails[item] === 1) || null;
    }

    questionCount.value = props.quizDetails.question.length;

    const workingQuestions = [...props.quizDetails.question]
        .sort((a, b) => a.display_order - b.display_order);

    if (props.quizDetails.shuffle_question) {
        shuffleArray(workingQuestions);
    }

    props.quizDetails.question = workingQuestions;

    workingQuestions.forEach((question) => {
        userResult.value[question.id] = 'false';
    });

    questionIdOrder.value = workingQuestions.map(question => question.id);
});
</script>

<template>
    <div class="relative">
        <div v-if="isSubmissionLoading"
            class="fixed inset-0 bg-white bg-opacity-80 flex items-center justify-center z-50">
            <Loader />
        </div>
        <div class="border-t-2 border-blue-100">
            <LoginModal v-model:display="showLoginModal" />

            <SubmissionModal v-model:display="showSubmissionModal" :submissionType="submissionType"
                :hideResults="shouldHideResults" :levelUpInfo="levelUpInfo" quizType="multiple_options" />

            <SettingsModal v-model:display="showSettingsModal" :quizTime="quizTotalTime" @time-updated="updateTime" />

            <GiveUpModal v-model:display="showGiveUpModal" @give-up="submitQuizResults('give_up')" />

            <div v-if="(authStore.isLoggedIn && authStore.userData.user_id === quizDetails.user.id)
                || (!quizDetails.private && !quizDetails.locked && !maxAttempted)
                || (authStore.isLoggedIn && quizDetails.private && !quizDetails.locked && !maxAttempted)"
                class="lg:flex items-center justify-between my-3">

                <div v-if="quizStatus.notStarted" class="flex flex-row items-center lg:w-2/3 gap-3">
                    <select v-model="difficultyLevel"
                        class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer sm:w-auto lg:w-auto">
                        <option v-if="quizDetails.level_one" value="level_one">Level 1</option>
                        <option v-if="quizDetails.level_two" value="level_two">Level 2</option>
                        <option v-if="quizDetails.level_three" value="level_three">Level 3</option>
                        <option v-if="quizDetails.level_four" value="level_four">Level 4</option>
                    </select>
                    <ButtonSecondary @click="startQuiz"
                        customClass="bg-blue-100 text-xl lg:text-xl w-full sm:w-auto lg:w-1/2 py-2">
                        PLAY QUIZ
                    </ButtonSecondary>
                </div>

                <div v-if="quizStatus.onGoing" class="space-y-4 lg:space-y-0 lg:flex lg:items-center lg:gap-3">
                    <div v-if="difficultyLevel === 'level_one' || difficultyLevel === 'level_three'"
                        class="flex justify-center gap-3 lg:justify-start">
                        <ButtonSecondary @click="previousQuestion" customClass="w-full lg:w-auto">
                            PREV
                        </ButtonSecondary>
                        <ButtonSecondary @click="nextQuestion" customClass="w-full lg:w-auto">
                            NEXT
                        </ButtonSecondary>
                    </div>
                    <div class="flex justify-center lg:mx-auto">
                        <ButtonSecondary @click="showGiveUpModal = true"
                            customClass="w-full lg:w-auto bg-red-100 text-red-700">
                            GIVE UP
                        </ButtonSecondary>
                    </div>
                </div>

                <div v-if="quizStatus.concluded" class="space-y-4 lg:space-y-0 lg:flex lg:items-center lg:gap-3">
                    <h1 class="text-2xl font-bold text-blue-800 lg:text-left">Quiz completed</h1>
                    <div v-if="!shouldHideResults" class="flex gap-2 w-full lg:w-auto justify-center">
                        <ButtonSecondary @click="previousQuestionResult" customClass="flex-1 lg:flex-none">PREV
                        </ButtonSecondary>
                        <ButtonSecondary @click="nextQuestionResult" customClass="flex-1 lg:flex-none">NEXT
                        </ButtonSecondary>
                    </div>
                    <div class="flex flex-col lg:flex-row gap-3 w-full lg:w-auto">
                        <div class="flex gap-2 w-full lg:w-auto">
                            <ButtonSecondary v-if="!shouldHideResults" @click="emits('view-stats', difficultyLevel)"
                                customClass="lg:flex-none w-1/2 lg:w-auto">
                                VIEW STATS
                            </ButtonSecondary>
                            <router-link
                                :to="`/quiz/play/${quizDetails.display_id}/${$createSlug(quizDetails.title)}?t=${Date.now()}`"
                                class="lg:flex-none w-1/2 lg:w-auto">
                                <ButtonSecondary customClass="w-full">RETAKE QUIZ</ButtonSecondary>
                            </router-link>
                        </div>
                    </div>
                </div>

                <div class="lg:flex lg:items-center lg:gap-3 lg:mt-0">
                    <div class="flex justify-between items-center w-full mt-5 lg:hidden">
                        <h1 :style="timerStyle" :class="`text-2xl font-bold min-w-[80px]`">
                            {{ formattedTime }}
                        </h1>
                        <div class="flex items-center gap-2">
                            <Shuffle v-if="quizDetails.shuffle_question" class="text-blue-900 text-2xl" />
                            <h1 v-if="quizStatus.notStarted" @click="changeSettings"
                                class="font-semibold text-red-700 text-sm cursor-pointer">
                                <Settings />
                            </h1>
                        </div>
                        <h1 v-if="!shouldHideResults" class="text-2xl font-bold min-w-[80px] text-right">
                            {{ userScore + '/' + questionCount }}
                        </h1>
                    </div>

                    <div class="hidden lg:flex items-center justify-end gap-3 w-full px-0 mx-0">
                        <h1 v-if="quizStatus.notStarted" @click="changeSettings"
                            class="font-semibold text-red-700 text-sm cursor-pointer flex items-center m-0 p-0">
                            <Settings />
                        </h1>
                        <Shuffle v-if="quizDetails.shuffle_question" class="text-blue-900 m-0 p-0" />
                        <h1 :style="timerStyle"
                            :class="`text-3xl font-bold m-0 p-0 ${!shouldHideResults ? 'min-w-[100px]' : ''}`">
                            {{ formattedTime }}
                        </h1>
                        <h1 v-if="!shouldHideResults" class="text-3xl font-bold text-right m-0 p-0">
                            {{ userScore + '/' + questionCount }}
                        </h1>
                    </div>
                </div>
            </div>
            <p v-if="authStore.isLoggedIn && authStore.userData.user_id === quizDetails.user.id"
                class="text-green-600 font-semibold my-2">
                <span class="font-bold">NOTE:</span>
                As this quiz was created by you, please be advised that the results will not be recorded. Click to
                <router-link :to="`/contributions/quiz/${quizDetails.display_id}`" class="hover:underline text-blue-700"
                    target="_blank">view</router-link> or
                <router-link :to="`/quiz/edit/${quizDetails.display_id}`" class="hover:underline text-blue-700"
                    target="_blank">edit</router-link> the quiz.
            </p>
            <p v-else-if="quizDetails.locked" class="text-red-500 font-semibold my-2">
                <span class="font-bold">NOTE:</span> {{ quizConfiguration.locked_message ?
                    quizConfiguration.locked_message
                    : 'This quiz is currently not available for participation.' }}
            </p>
            <p v-else-if="maxAttempted" class="text-orange-500 font-semibold my-2">
                <span class="font-bold">NOTE:</span> You have reached the maximum number of attempts allowed for this
                quiz.
            </p>
            <p v-else-if="!authStore.isLoggedIn && quizDetails.private" class="text-red-500 font-semibold my-2">
                <span class="font-bold">NOTE:</span> This is a private quiz. You must be logged in to attend this quiz.
                <span @click="showLoginModal = true" class="underline cursor-pointer">Click to login</span>.
            </p>
            <div v-if="!quizStatus.notStarted" class="pt-3 mt-5 border-t-4 border-blue-800">
                <div v-if="quizStatus.onGoing || !shouldHideResults" class="py-3">
                    <div v-if="quizDetails.rich_question">
                        <h1 class="mb-3 text-green-600">Question {{ (currentIndex + 1) }}</h1>
                        <h1 v-html="currentItem.title"
                            class="text-sm lg:text-xl mb-3 whitespace-pre-wrap break-words overflow-x-auto max-w-full">
                        </h1>
                    </div>
                    <h1 v-else v-html="`<span class='text-green-500'>${currentIndex + 1}.</span> ${currentItem.title}`"
                        class="text-2xl mb-3">
                    </h1>
                </div>
                <div v-if="quizStatus.onGoing">
                    <div v-for="(currentItemOption, key) in currentItemOptions" :key="key"
                        @click="selectOption(currentItemOption)" :class="{
                            'bg-gray-200': !isSelected(currentItemOption),
                            'bg-blue-300': shouldHideResults && isSelected(currentItemOption),
                            'bg-green-500 text-white': !shouldHideResults && isSelected(currentItemOption) && currentItemOption.is_correct,
                            'bg-red-500 text-white': !shouldHideResults && isSelected(currentItemOption) && !currentItemOption.is_correct
                        }" class="my-3 p-5 cursor-pointer border-2 border-blue-800 rounded-md">
                        <div v-if="quizDetails.rich_question" v-html="currentItemOption.label"></div>
                        <p v-else>{{ currentItemOption.label }}</p>
                    </div>
                </div>
                <div v-else-if="quizStatus.concluded">
                    <div v-if="shouldHideResults" class="font-semibold">
                        Your answers has been submitted. Thank you for your participation.
                        <p v-if="!authStore.isLoggedIn">
                            <span @click="showLoginModal = true"
                                class="font-semibold underline text-blue-700 cursor-pointer">Login</span>
                            and play to check the correct answers and quiz stats.
                        </p>
                    </div>
                    <div v-else>
                        <div v-for="(currentItemOption, key) in currentItemOptions" :key="key"
                            :class="getOptionClass(currentItemOption)"
                            class="my-3 p-5 rounded-md border-2 border-blue-800">
                            <div v-if="quizDetails.rich_question" v-html="currentItemOption.label"></div>
                            <p v-else>{{ currentItemOption.label }}</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>