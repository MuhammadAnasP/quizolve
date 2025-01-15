<script setup>
import { ref, reactive, computed, onMounted } from 'vue';
import { useAuthStore } from '../../store/authStore';

import ButtonSecondary from '../../components/ButtonSecondary.vue';
import LoginModal from '../../components/LoginModal.vue';

const emits = defineEmits()
const authStore = useAuthStore();

const props = defineProps({
    quizDetails: Object,
    userPreferences: String,
    maxAttempted: Boolean
})

const difficultyLevel = ref('')
const questionCount = ref(0)

const attended = ref([])
const userResult = ref({})
const currentIndex = ref(0)
const currentItem = ref({})
const itemsList = ref([])
const addedItems = ref([])
const userScore = ref(0)
const remainingGuesses = ref(0);
const guessAlertPoint = ref(0);
const itemColor = ref([]);

const showLoginModal = ref(false)

const quizStatus = reactive({
    notStarted: true,
    onGoing: false,
    concluded: false
})

const changeSettings = () => {
    if (authStore.isLoggedIn) {
        // Change settings
    } else {
        showLoginModal.value = true
    }
}

const startQuiz = () => {
    quizStatus.notStarted = false
    quizStatus.onGoing = true
    emits('quiz-started')
    startCountDown()
    setupQuestion()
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

const pickItem = (item) => {
    remainingGuesses.value--;
    if (remainingGuesses.value <= 0) {
        submitQuizResults();
    }

    if (currentItem.value.content.includes(item)) {
        let currentItemList = currentItem.value.content.split('|').map(item => item.trim())

        userResult.value[item] = 'true';
        userScore.value++;

        if (!addedItems.value.includes(item)) {
            itemColor.value[item] = 'bg-green-500';
            addedItems.value.push(item)
        } else {
            itemColor.value[item] = 'bg-orange-500';
        }

        if (currentItemList.every(item => addedItems.value.includes(item))) {
            attended.value.push(currentIndex.value)
            nextQuestion();
        }
    } else {
        itemColor.value[item] = 'bg-red-500';
    }

    setTimeout(() => {
        itemColor.value[item] = 'bg-gray-300';
    }, 200);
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

}

const nextQuestionResult = () => {

}

const setupQuestion = (type = 'question') => {
    currentItem.value = props.quizDetails.question[currentIndex.value]
}

const submitQuizResults = async () => {
    quizStatus.onGoing = false
    quizStatus.concluded = true

    const quizResults = {
        quiz_id: props.quizDetails.id,
        difficulty_level: difficultyLevel.value,
        user_score: userScore.value,
        total_score: questionCount.value,
        user_time: Math.floor(timeRemaining.value / 1000),
        total_time: props.quizDetails.time,
        result: userResult.value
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
    clearInterval(timer);
}

onMounted(async () => {
    difficultyLevel.value = authStore.isLoggedIn ? JSON.parse(props.userPreferences).default_difficulty_level : 'easy'

    if (!props.quizDetails[difficultyLevel.value]) {
        const levelList = ['easy', 'medium', 'hard'];
        difficultyLevel.value = levelList.find(item => props.quizDetails[item] === 1) || null;
    }

    questionCount.value = remainingGuesses.value = props.quizDetails.question.length;

    guessAlertPoint.value = Math.round(remainingGuesses.value / 5);

    itemsList.value = props.quizDetails.question.map(item => {
        return item.content.split('|').map(contentItem => contentItem.trim());
    }).flat();

    for (let i = itemsList.value.length - 1; i > 0; i--) {
        const j = Math.floor(Math.random() * (i + 1));
        [itemsList.value[i], itemsList.value[j]] = [itemsList.value[j], itemsList.value[i]];
    }

    userResult.value = itemsList.value.reduce((acc, key) => {
        acc[key] = 'false';
        return acc;
    }, {});

});
</script>

<template>
    <div class="border-t-2 border-blue-100">
        <LoginModal v-model:display="showLoginModal" />
        <div v-if="(authStore.isLoggedIn && authStore.userData.user_id === quizDetails.user.id) || !maxAttempted"
            class="md:flex items-center justify-between my-3">
            <div v-if="quizStatus.notStarted" class="flex items-center md:w-2/3 gap-3">
                <select v-model="difficultyLevel" class="rounded-md border border-solid border-gray-500 p-2 cursor-pointer">
                    <option v-if="quizDetails.easy" value="easy">Easy</option>
                    <option v-if="quizDetails.medium" value="medium">Medium</option>
                    <option v-if="quizDetails.hard" value="hard">Hard</option>
                    <option v-if="quizDetails.expert" value="expert">Expert</option>
                </select>
                <ButtonSecondary @click="startQuiz" customClass="bg-blue-100 text-2xl w-full md:w-1/2">
                    PLAY QUIZ
                </ButtonSecondary>
            </div>

            <div v-if="quizStatus.onGoing" class="flex items-center gap-4">
                <ButtonSecondary v-if="difficultyLevel === 'easy' || difficultyLevel === 'hard'" @click="previousQuestion">
                    PREV</ButtonSecondary>
                <ButtonSecondary v-if="difficultyLevel === 'easy' || difficultyLevel === 'hard'" @click="nextQuestion">NEXT
                </ButtonSecondary>
            </div>

            <div v-if="quizStatus.onGoing">
                <ButtonSecondary @click="submitQuizResults" customClass="mt-5 md:mt-0">GIVE UP</ButtonSecondary>
            </div>

            <div v-if="quizStatus.concluded" class="flex flex-wrap gap-4 items-center">
                <h1 class="text-2xl font-bold text-blue-800">Quiz completed</h1>
                <div class="flex items-center gap-4">
                    <ButtonSecondary @click="previousQuestionResult">PREV</ButtonSecondary>
                    <ButtonSecondary @click="nextQuestionResult">NEXT</ButtonSecondary>
                </div>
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
                <h1 class="text-3xl font-bold text-white text-center mr-3 min-w-[100px] rounded-md" :class="{
                    'bg-black': remainingGuesses > guessAlertPoint,
                    'bg-red-500': remainingGuesses <= guessAlertPoint
                }">{{ remainingGuesses }}</h1>
                <h1 class="text-3xl font-bold">{{ userScore + '/' + questionCount }}</h1>
            </div>
        </div>

        <p v-if="authStore.isLoggedIn && authStore.userData.user_id === quizDetails.user.id"
            class="text-green-600 font-semibold mb-2 demo-quiz-msg">
            <span class="font-bold">NOTE:</span> As this quiz was created by you, please be advised that the results will
            not be recorded.
            <router-link :to="`/contributions/quiz/${quizDetails.id}`" class="hover:underline text-blue-700"
                target="_blank">VIEW</router-link> or
            <router-link :to="`/quiz/edit/${quizDetails.id}`" class="hover:underline text-blue-700"
                target="_blank">EDIT</router-link>
        </p>

        <p v-else-if="maxAttempted" class="text-orange-600 font-semibold mb-2 demo-quiz-msg">
            <span class="font-bold">NOTE:</span> You have reached the maximum number of attempts allowed for this quiz.
        </p>

        <div v-if="!quizStatus.notStarted" class="pt-3 mt-5 border-t-4 border-blue-800">
            <div class="py-3">
                <div v-if="quizDetails.mc_rich_question">
                    <h1 class="mb-3 text-green-600">Question {{ (currentIndex + 1) }}</h1>
                    <h1 v-html="currentItem.title" class="text-2xl mb-3"></h1>
                </div>
                <h1 v-else v-html="(currentIndex + 1) + '. ' + currentItem.title" class="text-2xl mb-3"></h1>
            </div>
            <div class="flex flex-wrap gap-4 justify-center mt-3">
                <span v-for="(item, key) in itemsList" @click="pickItem(item)" class="bg-gray-300 p-3 cursor-pointer"
                    :class="itemColor[item]" :key="key">
                    {{ item }}
                </span>
            </div>
        </div>
    </div>
</template>