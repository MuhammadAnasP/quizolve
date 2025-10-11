<script setup>
import { ref, reactive, computed, nextTick, onBeforeUnmount, onMounted } from 'vue';
import { useAuthStore } from '../../store/authStore';

import InputField from '../../components/InputField.vue';
import ButtonSecondary from '../../components/ButtonSecondary.vue';
import LoginModal from '../../components/LoginModal.vue';
import SettingsModal from '../../components/SettingsModal.vue';
import Shuffle from '../../components//icons/Shuffle.vue';
import Loader from '../../components/Loader.vue';
import SubmissionModal from '../../components/SubmissionModal.vue';

const emits = defineEmits();
const authStore = useAuthStore();

const props = defineProps({
    quizDetails: Object,
    userPreferences: String,
    maxAttempted: Boolean
});

const quizData = ref([]);
const quizConfiguration = ref({});
const answerData = ref([]);
const difficultyLevel = ref('');
const quizTotalTime = ref(props.quizDetails.time);
const isTimeIncreased = ref(false);

const stickyHeader = ref(null);
const isSticky = ref(false);
const stickyTop = ref(0);

const userInput = ref('');
const selectedRows = ref([]);
const remainingRows = ref([]);
const currentRowIndex = ref(0);
const userScore = ref(0);
const indicatorClass = ref('bg-black');

const answerRef = ref(null);

const levelUpInfo = ref({});
const submissionType = ref('completed_all');
const isSubmissionLoading = ref(false);
const showSubmissionModal = ref(false);

const showLoginModal = ref(false);
const showSettingsModal = ref(false);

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

const handleInputChange = () => {
    if (difficultyLevel.value === 'level_one') {
        checkMatchesForAllRows();
    } else if (difficultyLevel.value !== 'level_four') {
        checkMatchForSpecificRow();
    }
}

const handleEnterKey = () => {
    if (difficultyLevel.value === 'level_four' && userInput.value.length !== 0) {
        checkMatchForSpecificRow();
    }
}

const checkMatchForSpecificRow = () => {
    if (selectedRows.value.includes(currentRowIndex.value)) return;

    const answer = quizData.value[currentRowIndex.value];
    if (isMatching(answer, currentRowIndex.value)) {
        selectedRows.value.push(currentRowIndex.value);
        userScore.value++;
        userInput.value = '';
        indicatorClass.value = 'bg-green-500';
        setTimeout(() => {
            indicatorClass.value = 'bg-black';
        }, 250);

        if (selectedRows.value.length === quizData.value.length) {
            submitQuizResults();
            return;
        }
        nextRow();
    } else if (difficultyLevel.value === 'level_four') {
        submitQuizResults('wrong_answer');
        return;
    }
}

const checkMatchesForAllRows = () => {
    let matchFound = false;
    quizData.value.forEach((answer, index) => {
        if (selectedRows.value.includes(index)) return;

        if (isMatching(answer, index)) {
            selectedRows.value.push(index);
            userScore.value++;
            matchFound = true;
        }
    });
    if (matchFound) {
        userInput.value = '';
        indicatorClass.value = 'bg-green-500';
        setTimeout(() => {
            indicatorClass.value = 'bg-black';
        }, 250);

        if (selectedRows.value.length === quizData.value.length) {
            submitQuizResults();
            return;
        }
    }
}

const isMatching = (question, key) => {
    const normalizedInput = userInput.value.toLowerCase().trim();
    let content = JSON.parse(question.content);
    return (normalizedInput && (normalizedInput === content.answer.toLowerCase().trim() ||
        (null !== content.extra_match && normalizedInput === content.extra_match.toLowerCase().trim())));
}

const nextRow = () => {
    do {
        currentRowIndex.value = (currentRowIndex.value + 1) % quizData.value.length;
    } while (selectedRows.value.includes(currentRowIndex.value));
    if (difficultyLevel.value !== 'level_four') {
        checkMatchForSpecificRow();
    }
}

const previousRow = () => {
    do {
        currentRowIndex.value = (currentRowIndex.value - 1 + quizData.value.length) % quizData.value.length;
    } while (selectedRows.value.includes(currentRowIndex.value));
    if (difficultyLevel.value !== 'level_four') {
        checkMatchForSpecificRow();
    }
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

const startQuiz = () => {
    quizStatus.notStarted = false;
    quizStatus.onGoing = true;
    emits('quiz-started');
    startCountDown();

    nextTick(() => {
        answerRef.value?.focus?.();
    });
}

const selectRow = (index) => {
    if (difficultyLevel.value === 'level_two') {
        if (!selectedRows.value.includes(index)) {
            currentRowIndex.value = index;
        }
    }
}

const submitQuizResults = async (type = 'completed_all') => {
    submissionType.value = type;

    quizStatus.onGoing = false;
    isSubmissionLoading.value = true;

    const result = {};
    quizData.value.forEach((item, index) => {
        if (selectedRows.value.includes(index)) {
            result[item.id] = 'true';
        } else {
            result[item.id] = 'false';
            remainingRows.value.push(index);
        }
    });

    const quizResults = {
        quiz_id: props.quizDetails.id,
        difficulty_level: difficultyLevel.value,
        user_score: userScore.value,
        total_score: quizData.value.length,
        user_time: quizTotalTime.value - Math.floor(timeRemaining.value / 1000),
        user_time_ms: quizTotalTime.value * 1000 - timeRemaining.value,
        total_time: quizTotalTime.value,
        time_increased: isTimeIncreased.value,
        result: result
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

const shuffleArraysInSync = (primaryArray, ...otherArrays) => {
    if (!primaryArray) return;

    const indices = Array.from({ length: primaryArray.length }, (_, i) => i);

    for (let i = indices.length - 1; i > 0; i--) {
        const j = Math.floor(Math.random() * (i + 1));
        [indices[i], indices[j]] = [indices[j], indices[i]];
    }

    const reorderArray = (array) => {
        return indices.map(index => array[index]);
    };

    const shuffledArrays = [reorderArray(primaryArray)];
    otherArrays.forEach(array => {
        shuffledArrays.push(reorderArray(array));
    });

    return shuffledArrays;
}

const onScroll = () => {
    if (window.scrollY > stickyTop.value) {
        isSticky.value = true;
    } else {
        isSticky.value = false;
    }
}

onBeforeUnmount(() => {
    window.removeEventListener('scroll', onScroll);
});

onMounted(async () => {
    quizData.value = props.quizDetails.question;

    quizData.value.forEach((question, index) => {
        answerData.value[index] = JSON.parse(question.content);
    });

    quizConfiguration.value = JSON.parse(props.quizDetails.configuration);

    difficultyLevel.value = authStore.isLoggedIn ? JSON.parse(props.userPreferences).default_difficulty_level : 'level_one';

    if (!props.quizDetails[difficultyLevel.value]) {
        const levelList = ['level_one', 'level_two', 'level_three', 'level_four'];
        difficultyLevel.value = levelList.find(item => props.quizDetails[item] === 1) || null;
    }

    if (props.quizDetails.shuffle_question && (quizConfiguration.value.is_answer_hint_visible || quizConfiguration.value.is_answer_extra_hint_visible)) {
        const [shuffledQuizData, shuffledAnswerData] = shuffleArraysInSync(quizData.value, answerData.value);
        quizData.value = shuffledQuizData;
        answerData.value = shuffledAnswerData;
    }

    if (stickyHeader.value) {
        stickyTop.value = stickyHeader.value.offsetTop;
        window.addEventListener('scroll', onScroll);
    }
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
                :hideResults="quizDetails.hide_results" :levelUpInfo="levelUpInfo" quizType="guess_and_type" />
            <SettingsModal v-model:display="showSettingsModal" :quizTime="quizTotalTime" @time-updated="updateTime" />
            <div v-if="(authStore.isLoggedIn && authStore.userData.user_id === quizDetails.user.id)
                || (!quizDetails.private && !maxAttempted)
                || (authStore.isLoggedIn && quizDetails.private && !quizDetails.locked && !maxAttempted)"
                id="sticky-header" ref="stickyHeader"
                :class="['lg:flex items-center justify-between my-3', { 'sticky-top': isSticky }]">
                <div v-if="quizStatus.notStarted" class="flex items-center lg:w-2/3 gap-3">
                    <select v-model="difficultyLevel"
                        class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer">
                        <option v-if="quizDetails.level_one" value="level_one">Level 1</option>
                        <option v-if="quizDetails.level_two" value="level_two">Level 2</option>
                        <option v-if="quizDetails.level_three" value="level_three">Level 3</option>
                        <option v-if="quizDetails.level_four" value="level_four">Level 4</option>
                    </select>
                    <ButtonSecondary @click="startQuiz" customClass="bg-blue-100 text-2xl w-full lg:w-1/2">
                        PLAY QUIZ
                    </ButtonSecondary>
                </div>

                <div v-if="quizStatus.onGoing" class="flex items-center gap-1">
                    <ButtonSecondary v-if="difficultyLevel === 'level_two'" @click="previousRow">PREV</ButtonSecondary>
                    <p :class="['py-4 px-2', indicatorClass]"></p>
                    <InputField @input="handleInputChange" @enter="handleEnterKey" v-model="userInput" ref="answerRef"
                        placeholder="Type here..." divClass="mb-0" :inline="true" inputClass="border-2" />
                    <p :class="['py-4 px-2', indicatorClass]"></p>
                    <ButtonSecondary v-if="difficultyLevel === 'level_four'" @click="checkMatchForSpecificRow">
                        ENTER
                    </ButtonSecondary>
                    <ButtonSecondary v-if="difficultyLevel === 'level_two'" @click="nextRow">NEXT</ButtonSecondary>
                </div>

                <div v-if="quizStatus.onGoing" class="flex gap-4">
                    <ButtonSecondary @click="submitQuizResults('give_up')" customClass="mt-5 lg:mt-0">GIVE UP
                    </ButtonSecondary>
                </div>

                <div v-if="quizStatus.concluded" class="flex flex-wrap gap-4 items-center">
                    <h1 class="text-2xl font-bold text-blue-800">Quiz completed</h1>
                    <ButtonSecondary v-if="!quizDetails.hide_results" @click="emits('view-stats', difficultyLevel)">
                        VIEW STATS
                    </ButtonSecondary>
                    <router-link
                        :to="`/quiz/play/${quizDetails.display_id}/${$createSlug(quizDetails.title)}?t=${Date.now()}`">
                        <ButtonSecondary>RETAKE QUIZ</ButtonSecondary>
                    </router-link>
                </div>

                <div class="flex gap-4 mt-5 lg:mt-0 items-center">
                    <h1 v-if="quizStatus.notStarted" @click="changeSettings"
                        class="font-semibold text-red-700 text-sm cursor-pointer">SETTINGS</h1>
                    &nbsp;
                    <Shuffle v-if="quizDetails.shuffle_question" class="text-blue-900 mt-1" />
                    &nbsp;
                    <h1 :style="timerStyle"
                        :class="`text-3xl font-bold ${!quizDetails.hide_results ? 'min-w-[100px]' : ''}`">
                        {{ formattedTime }}
                    </h1>
                    <h1 v-if="quizData && !quizDetails.hide_results" class="text-3xl font-bold">
                        {{ userScore + '/' + quizData.length }}
                    </h1>
                </div>
            </div>
            <p v-if="authStore.isLoggedIn && authStore.userData.user_id === quizDetails.user.id"
                class="text-green-600 font-semibold mb-2">
                <span class="font-bold">NOTE:</span>
                As this quiz was created by you, please be advised that the results will not be recorded.
                <router-link :to="`/contributions/quiz/${quizDetails.display_id}`" class="hover:underline text-blue-700"
                    target="_blank">VIEW</router-link> or
                <router-link :to="`/quiz/edit/${quizDetails.display_id}`" class="hover:underline text-blue-700"
                    target="_blank">EDIT</router-link>
            </p>
            <p v-else-if="authStore.isLoggedIn && quizDetails.private && quizDetails.locked"
                class="text-red-500 font-semibold my-2 demo-quiz-msg">
                <span class="font-bold">NOTE:</span> {{ quizConfiguration.locked_message ?
                    quizConfiguration.locked_message
                    : 'This quiz is currently not available for participation.' }}
            </p>
            <p v-else-if="maxAttempted" class="text-orange-500 font-semibold my-2 demo-quiz-msg">
                <span class="font-bold">NOTE:</span> You have reached the maximum number of attempts allowed for this
                quiz.
            </p>
            <p v-else-if="!authStore.isLoggedIn && quizDetails.private"
                class="text-red-500 font-semibold my-2 demo-quiz-msg">
                <span class="font-bold">NOTE:</span> This is a private quiz. You must be logged in to attend this quiz.
                <span @click="showLoginModal = true" class="underline cursor-pointer">Click to login</span>.
            </p>
            <table v-if="!quizStatus.notStarted" class="w-full text-left text-md border border-black">
                <thead v-if="quizStatus.onGoing || !quizDetails.hide_results" class="text-gray-700 bg-gray-200">
                    <tr class="border border-2">
                        <th v-if="quizConfiguration.is_answer_hint_visible" class="p-3">{{
                            quizConfiguration.answer_hint_title }}</th>
                        <th class="p-3">{{ quizConfiguration.answer_title }}</th>
                        <th v-if="quizConfiguration.is_answer_extra_hint_visible" class="p-3">{{
                            quizConfiguration.answer_extra_hint_title }}</th>
                    </tr>
                </thead>
                <tbody v-if="quizStatus.onGoing || !quizDetails.hide_results">
                    <tr v-for="(answer, key) in answerData" :key="key" class="border border-2">
                        <td v-if="quizConfiguration.is_answer_hint_visible" class="p-3">{{ answer.hint }}</td>
                        <td @click="selectRow(key)" :class="['p-3', currentRowIndex === key && difficultyLevel !== 'level_one' ? 'bg-green-200' : '',
                            difficultyLevel === 'level_two' ? 'cursor-pointer' : '']">
                            <span v-if="selectedRows.includes(key)" class="text-green-600 font-bold">
                                {{ answer.answer }}
                            </span>
                            <span v-else-if="remainingRows.includes(key)" class="text-red-600 font-bold">
                                {{ answer.answer }}
                            </span>
                        </td>
                        <td v-if="quizConfiguration.is_answer_extra_hint_visible" class="p-3">{{ answer.extra_hint }}
                        </td>
                    </tr>
                </tbody>
            </table>
            <p v-if="quizStatus.concluded && quizDetails.hide_results" class="font-semibold">
                Your answers has been submitted. Thank you for your participation.
            </p>
        </div>
    </div>
</template>

<style setup>
.sticky-top {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    padding: 20px;
    width: 73%;
    background-color: white;
    z-index: 40;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}

@media (max-width: 768px) {
    .sticky-top {
        width: 100%;
    }
}
</style>