<script setup>
import { ref, reactive, computed, onBeforeUnmount, onMounted } from 'vue';
import { useAuthStore } from '../../store/authStore';

import InputField from '../../components/InputField.vue';
import ButtonSecondary from '../../components/ButtonSecondary.vue';
import LoginModal from '../../components/LoginModal.vue';
import SettingsModal from '../../components/SettingsModal.vue';

const emits = defineEmits()
const authStore = useAuthStore();

const props = defineProps({
    quizDetails: Object,
    userPreferences: String,
    maxAttempted: Boolean
})

const quizData = ref({})
const difficultyLevel = ref('')

const stickyHeader = ref(null);
const isSticky = ref(false);
const stickyTop = ref(0);

const userInput = ref('')
const selectedRows = ref([])
const remainingRows = ref([])
const currentRowIndex = ref(0)
const userScore = ref(0)
const indicatorClass = ref('bg-black')

const showLoginModal = ref(false)
const showSettingsModal = ref(false);

const quizStatus = reactive({
    notStarted: true,
    onGoing: false,
    concluded: false
})

const changeSettings = () => {
    if (authStore.isLoggedIn) {
        showSettingsModal.value = true;
    } else {
        showLoginModal.value = true
    }
}

const updateTime = (time) => {
    props.quizDetails.time = time;
}

const handleInputChange = () => {
    if (difficultyLevel.value === 'easy') {
        checkMatchesForAllRows()
    } else {
        checkMatchForSpecificRow()
    }
}

const checkMatchForSpecificRow = () => {
    if (selectedRows.value.includes(currentRowIndex.value)) return;

    const answer = quizData.value.answers[currentRowIndex.value];
    if (isMatching(answer, currentRowIndex.value)) {
        selectedRows.value.push(currentRowIndex.value);
        userScore.value++;
        userInput.value = ''
        indicatorClass.value = 'bg-green-500'
        setTimeout(() => {
            indicatorClass.value = 'bg-black'
        }, 250);
        nextRow()
    }
}

const checkMatchesForAllRows = () => {
    let matchFound = false;
    quizData.value.answers.forEach((answer, index) => {
        if (selectedRows.value.includes(index)) return;

        if (isMatching(answer, index)) {
            selectedRows.value.push(index);
            userScore.value++;
            matchFound = true;
        }
    });
    if (matchFound) {
        userInput.value = ''
        indicatorClass.value = 'bg-green-500'
        setTimeout(() => {
            indicatorClass.value = 'bg-black'
        }, 250);
    }
}

const isMatching = (answer, key) => {
    const normalizedInput = userInput.value.toLowerCase().trim();
    return (normalizedInput && (normalizedInput === answer.answer.toLowerCase().trim() ||
        normalizedInput === answer.extra_match.toLowerCase().trim()));
}

const nextRow = () => {
    do {
        currentRowIndex.value = (currentRowIndex.value + 1) % quizData.value.answers.length;
    } while (selectedRows.value.includes(currentRowIndex.value));
    checkMatchForSpecificRow();
}

const previousRow = () => {
    do {
        currentRowIndex.value = (currentRowIndex.value - 1 + quizData.value.answers.length) % quizData.value.answers.length;
    } while (selectedRows.value.includes(currentRowIndex.value));
    checkMatchForSpecificRow();
}

const quizTime = props.quizDetails.time * 1000;
let timer = null;
let endTime = ref(0);

const timeRemaining = ref(quizTime);

const startCountDown = () => {
    endTime.value = new Date().getTime() + quizTime;
    timeRemaining.value = endTime.value - new Date().getTime();
    timer = setInterval(updateCountdown, 100);
};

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
        submitQuizResults();
        return;
    }
};

const startQuiz = () => {
    quizStatus.notStarted = false
    quizStatus.onGoing = true
    emits('quiz-started')
    startCountDown()
}

const selectRow = (index) => {
    if (difficultyLevel.value === 'medium') {
        if (!selectedRows.value.includes(index)) {
            currentRowIndex.value = index;
        }
    }
}

const submitQuizResults = async () => {
    quizStatus.onGoing = false
    quizStatus.concluded = true

    const result = {}
    quizData.value.answers.forEach((item, index) => {
        if (selectedRows.value.includes(index)) {
            result[item.answer] = 'true';
        } else {
            result[item.answer] = 'false';
            remainingRows.value.push(index)
        }
    });

    const quizResults = {
        quiz_id: props.quizDetails.id,
        difficulty_level: difficultyLevel.value,
        user_score: userScore.value,
        total_score: quizData.value.answers.length,
        user_time: Math.floor(timeRemaining.value / 1000),
        total_time: props.quizDetails.time,
        result: result
    }

    try {
        const response = await axios.post(`/quizzes/${props.quizDetails.id}/submit`, quizResults)
        if (response.status === 201) {
            emits('quiz-submitted')
            // User levelup modal and other updates here.
        }
    } catch (error) {
        console.error('quiz submission failed: ', error)
    }
};

const formattedTime = computed(() => {
    const minutes = Math.floor(timeRemaining.value / (1000 * 60));
    const seconds = Math.floor((timeRemaining.value % (1000 * 60)) / 1000);
    return `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
});

const timerStyle = computed(() => {
    const minutes = Math.floor(timeRemaining.value / (1000 * 60));
    const seconds = Math.floor((timeRemaining.value % (1000 * 60)) / 1000);
    return {
        color: (minutes === 0 && seconds < 10) ? 'red' : 'black'
    };
});

const shuffleArray = (array) => {
    if (array) {
        for (let i = array.length - 1; i > 0; i--) {
            const j = Math.floor(Math.random() * (i + 1));
            [array[i], array[j]] = [array[j], array[i]];
        }
    }
}

const onScroll = () => {
    if (window.scrollY > stickyTop.value) {
        isSticky.value = true;
    } else {
        isSticky.value = false;
    }
};

onBeforeUnmount(() => {
    window.removeEventListener('scroll', onScroll);
});

onMounted(async () => {
    quizData.value = JSON.parse(props.quizDetails.question[0].content)

    difficultyLevel.value = authStore.isLoggedIn ? JSON.parse(props.userPreferences).default_difficulty_level : 'easy'

    if (!props.quizDetails[difficultyLevel.value]) {
        const levelList = ['easy', 'medium', 'hard'];
        difficultyLevel.value = levelList.find(item => props.quizDetails[item] === 1) || null;
    }
    if (props.quizDetails.shuffle_question) {
        shuffleArray(quizData.value.answers)
    }
    if (stickyHeader.value) {
        stickyTop.value = stickyHeader.value.offsetTop;
        window.addEventListener('scroll', onScroll);
    }
})
</script>

<template>
    <div class="border-t-2 border-blue-100">
        <LoginModal v-model:display="showLoginModal" />
        <SettingsModal v-model:display="showSettingsModal" :quizTime="quizDetails.time" @time-updated="updateTime" />
        <div v-if="(authStore.isLoggedIn && authStore.userData.user_id === quizDetails.user.id) || !maxAttempted"
            id="sticky-header" ref="stickyHeader"
            :class="['md:flex items-center justify-between my-3', { 'sticky-top': isSticky }]">
            <div v-if="quizStatus.notStarted" class="flex items-center md:w-2/3 gap-3">
                <select v-model="difficultyLevel" class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer">
                    <option v-if="quizDetails.easy" value="easy">Easy</option>
                    <option v-if="quizDetails.medium" value="medium">Medium</option>
                    <option v-if="quizDetails.hard" value="hard">Hard</option>
                </select>
                <ButtonSecondary @click="startQuiz" customClass="bg-blue-100 text-2xl w-full md:w-1/2">
                    PLAY QUIZ
                </ButtonSecondary>
            </div>

            <div v-if="quizStatus.onGoing" class="flex items-center gap-1">
                <ButtonSecondary v-if="difficultyLevel === 'medium'" @click="previousRow">PREV</ButtonSecondary>
                <p :class="['py-4 px-2', indicatorClass]"></p>
                <InputField @input="handleInputChange" v-model="userInput" placeholder="Type here..." divClass="mb-0"
                    :inline="true" inputClass="border-2" />
                <p :class="['py-4 px-2', indicatorClass]"></p>
                <ButtonSecondary v-if="difficultyLevel === 'medium'" @click="nextRow">NEXT</ButtonSecondary>
            </div>

            <div v-if="quizStatus.onGoing" class="flex gap-4">
                <ButtonSecondary @click="submitQuizResults" customClass="mt-5 md:mt-0">GIVE UP</ButtonSecondary>
            </div>

            <div v-if="quizStatus.concluded" class="flex flex-wrap gap-4 items-center">
                <h1 class="text-2xl font-bold text-blue-800">Quiz completed</h1>
                <ButtonSecondary @click="emits('view-stats', difficultyLevel)">VIEW STATS</ButtonSecondary>
            </div>

            <div class="flex gap-4 mt-5 md:mt-0 items-center">
                <h1 v-if="quizStatus.notStarted" @click="changeSettings"
                    class="font-semibold text-red-700 text-sm cursor-pointer">SETTINGS</h1>
                &nbsp;
                <svg v-if="quizDetails.shuffle_question" width="18" height="18" class="text-blue-900 mt-1"
                    viewBox="0 0 25 25" fill="white">
                    <path
                        d="M18 15L21 18M21 18L18 21M21 18H18.5689C17.6297 18 17.1601 18 16.7338 17.8705C16.3564 17.7559 16.0054 17.5681 15.7007 17.3176C15.3565 17.0348 15.096 16.644 14.575 15.8626L14.3333 15.5M18 3L21 6M21 6L18 9M21 6H18.5689C17.6297 6 17.1601 6 16.7338 6.12945C16.3564 6.24406 16.0054 6.43194 15.7007 6.68236C15.3565 6.96523 15.096 7.35597 14.575 8.13744L9.42496 15.8626C8.90398 16.644 8.64349 17.0348 8.29933 17.3176C7.99464 17.5681 7.64357 17.7559 7.2662 17.8705C6.83994 18 6.37033 18 5.43112 18H3M3 6H5.43112C6.37033 6 6.83994 6 7.2662 6.12945C7.64357 6.24406 7.99464 6.43194 8.29933 6.68236C8.64349 6.96523 8.90398 7.35597 9.42496 8.13744L9.66667 8.5"
                        stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
                </svg>&nbsp;
                <h1 :style="timerStyle" class="text-3xl font-bold min-w-[100px]">{{ formattedTime }}</h1>
                <h1 v-if="quizData.answers" class="text-3xl font-bold">{{ userScore + '/' + quizData.answers.length }}</h1>
            </div>
        </div>
        <p v-if="authStore.isLoggedIn && authStore.userData.user_id === quizDetails.user.id"
            class="text-green-600 font-semibold mb-2">
            <span class="font-bold">NOTE:</span>
            As this quiz was created by you, please be advised that the results will not be recorded.
            <router-link :to="`/contributions/quiz/${quizDetails.id}`" class="hover:underline text-blue-700"
                target="_blank">VIEW</router-link> or
            <router-link :to="`/quiz/edit/${quizDetails.id}`" class="hover:underline text-blue-700"
                target="_blank">EDIT</router-link>
        </p>
        <p v-else-if="maxAttempted" class="text-orange-600 font-semibold mb-2">
            <span class="font-bold">NOTE:</span>
            You have reached the maximum number of attempts allowed for this quiz.
        </p>
        <table v-if="!quizStatus.notStarted" class="w-full text-left text-md border border-black">
            <thead class="text-gray-700 bg-gray-200">
                <tr class="border border-2">
                    <th v-if="quizData.is_answer_hint_visible" class="p-3">{{ quizData.answer_hint_title }}</th>
                    <th class="p-3">{{ quizData.answer_title }}</th>
                    <th v-if="quizData.is_answer_extra_hint_visible" class="p-3">{{ quizData.answer_extra_hint_title }}</th>
                </tr>
            </thead>
            <tbody>
                <tr v-for="(answer, key) in quizData.answers" :key="key" class="border border-2">
                    <td v-if="quizData.is_answer_hint_visible" class="p-3">{{ answer.hint }}</td>
                    <td @click="selectRow(key)" :class="['p-3', currentRowIndex === key && difficultyLevel !== 'easy' ? 'bg-green-200' : '',
                        difficultyLevel === 'medium' ? 'cursor-pointer' : '']">
                        <span v-if="selectedRows.includes(key)" class="text-green-600 font-bold">{{ answer.answer }}</span>
                        <span v-else-if="remainingRows.includes(key)" class="text-red-600 font-bold">{{ answer.answer
                        }}</span>
                    </td>
                    <td v-if="quizData.is_answer_extra_hint_visible" class="p-3">{{ answer.extra_hint }}</td>
                </tr>
            </tbody>
        </table>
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
    z-index: 50;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}

@media (max-width: 768px) {
    .sticky-top {
        width: 100%;
    }
}
</style>