<script setup>
import { ref, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useAuthStore } from '../store/authStore'

import ButtonSecondary from '../components/ButtonSecondary.vue'
import ButtonLoader from '../components/ButtonLoader.vue'
import Typewriter from '../components/TypeWriter.vue'

const route = useRoute()
const router = useRouter()
const authStore = useAuthStore()
const isHomePage = ref(route.path === '/')
const showProfileMenu = ref(false)
const showMobileMenu = ref(false)
const searchKeyword = ref('')
const isRandomQuizLoading = ref(false)

const toggleProfileMenu = () => {
    showProfileMenu.value = !showProfileMenu.value
}

const toggleMobileMenu = () => {
    showMobileMenu.value = !showMobileMenu.value
}

const doSearch = () => {
    router.push('/search?keyword=' + searchKeyword.value)
}

const playRandom = async () => {
    isRandomQuizLoading.value = true;
    try {
        const response = await axios.get('/quizzes/random')
        if (response.status === 200 && response.data?.id) {
            router.push('/quiz/play/' + response.data.id + '/' + response.data.title.toString().toLowerCase().trim().replace(/[^a-z0-9\s-]/g, '').replace(/\s+/g, '-').replace(/-+/g, '-'))
        }
    } catch (error) {
        console.error('Random quiz loading failed: ', error)
    }
    isRandomQuizLoading.value = false
}

const doLogout = () => {
    axios.post('/logout')
    authStore.clearUserData()
    router.push('/')
}

watch(
    () => route.path,
    (newPath) => {
        isHomePage.value = newPath === '/'
    }
);
</script>

<template>
    <nav class="bg-gradient-to-b from-blue-900 to-black p-5 md:p-6">
        <div class="flex justify-between items-center gap-3">
            <div class="text-white text-lg font-bold">
                <router-link to="/">
                    <img width="150" src="../assets/images/logo/logo.png" />
                </router-link>
            </div>
            <div v-if="authStore.isLoggedIn" class="hidden md:flex space-x-6 items-center">
                <router-link to="/featured" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-blue-300 font-semibold">
                    Featured quizzes
                </router-link>
                <router-link to="/handpicked?filter=subcategory" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-blue-300 font-semibold">
                    Handpicked quizzes
                </router-link>
            </div>
            <div class="relative w-full md:w-1/3">
                <form @submit.prevent="doSearch">
                    <input type="text" value="" v-model="searchKeyword"
                        class="w-full py-2 px-4 bg-blue-100 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
                        placeholder="Search quizzes...">
                    <button type="submit" class="absolute right-0 top-0 mt-2 mr-4">
                        <svg class="h-6 w-6 text-gray-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                d="M21 21l-4.35-4.35M17 10a7 7 0 11-14 0 7 7 0 0114 0z"></path>
                        </svg>
                    </button>
                </form>
            </div>
            <div v-if="authStore.isLoggedIn" class="hidden md:flex space-x-6 items-center">
                <router-link to="/contributions" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-blue-300 font-semibold">
                    Contributions
                </router-link>
                <router-link to="/participations" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-blue-300 font-semibold">
                    Participations
                </router-link>
                <router-link to="/blog" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-blue-300 font-semibold">Blog</router-link>
                <router-link to="/quiz/create" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-blue-300 font-semibold">
                    Create quiz
                </router-link>
                <div @click="toggleProfileMenu" class="relative inline-block text-left">
                    <img width="40" class="cursor-pointer rounded-full" src="../assets/images/avatars/thumbnails/user.png"
                        alt="">
                    <div v-if="showProfileMenu"
                        class="absolute right-0 mt-2 w-48 bg-white border border-gray-200 rounded-md shadow-lg z-50">
                        <router-link to="/my-profile" class="block px-4 py-2 text-gray-700 hover:bg-gray-100">
                            My profile
                        </router-link>
                        <router-link to="/my-profile/edit/basic" class="block px-4 py-2 text-gray-700 hover:bg-gray-100">
                            Settings
                        </router-link>
                        <button @click="doLogout" class="block px-4 py-2 text-gray-700 hover:bg-gray-100 w-full text-left">
                            Logout
                        </button>
                    </div>
                </div>
            </div>
            <div v-else class="hidden md:flex space-x-6 items-center">
                <router-link to="/featured" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-blue-300 font-semibold">Featured
                    quizzes</router-link>
                <router-link to="/blog" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-blue-300 font-semibold">Blog</router-link>
                <router-link to="/register" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-blue-300 font-semibold">Register</router-link>
                <router-link to="/login" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-blue-300 font-semibold">Login</router-link>
            </div>
            <div class="md:hidden">
                <button @click="toggleMobileMenu" class="text-white focus:outline-none">
                    <img v-if="authStore.isLoggedIn" width="60" class="rounded-full"
                        src="../assets/images/avatars/thumbnails/user.png" alt="">
                    <svg v-else class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16">
                        </path>
                    </svg>
                </button>
            </div>
        </div>
        <div @click="toggleMobileMenu" v-if="showMobileMenu" class="hidden-menu md:hidden">
            <router-link to="/featured" class="block px-4 py-2 text-white">Featured quizzes</router-link>
            <div v-if="authStore.isLoggedIn">
                <router-link to="/handpicked?filter=subcategory" class="block px-4 py-2 text-white">
                    Handpicked quizzes
                </router-link>
                <router-link to="/contributions" class="block px-4 py-2 text-white">Contributions</router-link>
                <router-link to="/participations" class="block px-4 py-2 text-white">Participations</router-link>
            </div>
            <router-link to="/blog" class="block px-4 py-2 text-white">Blog</router-link>
            <div v-if="authStore.isLoggedIn">
                <router-link to="/quiz/create" class="block px-4 py-2 text-white">Create quiz</router-link>
                <router-link to="/my-profile" class="block px-4 py-2 text-white">My profile</router-link>
                <router-link to="/my-profile/edit/basic" class="block px-4 py-2 text-white">Settings</router-link>
                <button @click="doLogout" class="block px-4 py-2 text-white">
                    Logout
                </button>
            </div>
            <div v-else>
                <router-link to="/register" class="block px-4 py-2 text-white">Register</router-link>
                <router-link to="/login" class="block px-4 py-2 text-white">Login</router-link>
            </div>
        </div>
    </nav>
    <div v-if="authStore.isLoggedIn"
        class="flex justify-between items-center w-full p-5 md:p-6 bg-gradient-to-b from-blue-100 to-blue-50">
        <h1 class="text-xl">Welcome, {{ authStore.userData.username }}</h1>
        <ButtonSecondary @click="playRandom" customClass="bg-blue-200">
            <span v-if="!isRandomQuizLoading">Play random quiz</span>
            <ButtonLoader v-else />
        </ButtonSecondary>
    </div>
    <div v-if="isHomePage" class="w-full p-5 md:p-6 bg-black font-mono">
        <h1 class="md:text-5xl text-3xl mt-5 text-white">WELCOME TO QUIZOLV</h1>
        <h1 class="md:text-xl text-white">Your brain's best workout!</h1>
        <hr class="border-t-2 border-dashed border-gray-500 my-4" />
        <h1 class="md:text-3xl text-xl text-white my-5">Dive in and test yourself, or craft your own quizzes focused on
            <Typewriter />
        </h1>
    </div>
    <section class="p-5 md:p-6">
        <router-view />
    </section>
    <footer class="bg-gradient-to-b from-blue-900 to-black p-5 md:p-6">
        <div class="flex flex-row justify-between items-start">
            <div>
                <router-link to="/">
                    <img width="130" src="../assets/images/logo/logo.png" />
                </router-link>
                <p class="mt-2 text-white">Your brain's best workout!</p>
            </div>
            <div class="hidden md:block">
                <div class="grid gap-4 md:grid-cols-5">
                    <!-- categories here -->
                </div>
                <div class="flex justify-center mt-4">
                    <hr class="border-t-2 border-gray-300 w-1/3" />
                </div>
                <p class="text-white text-xs mt-4 text-center">© 2024 Quizolv. All rights reserved.</p>
            </div>
            <div>
                <div class="flex flex-col md:flex-row md:gap-5">
                    <router-link to="/" class="font-semibold text-white hover:text-blue-300"
                        active-class="text-blue-300 font-semibold">Home</router-link>
                    <router-link to="/privacy-policy" class="font-semibold text-white hover:text-blue-300"
                        active-class="text-blue-300 font-semibold">
                        Privacy policy
                    </router-link>
                    <router-link to="/about" class="font-semibold text-white hover:text-blue-300"
                        active-class="text-blue-300 font-semibold">About</router-link>
                    <router-link to="/contact" class="font-semibold text-white hover:text-blue-300"
                        active-class="text-blue-300 font-semibold">Contact</router-link>
                </div>
                <div class="flex flex-col items-center space-y-4 hidden md:block mt-5">
                    <div class="flex items-center gap-5">
                        <a href="" target="_blank">
                            <svg viewBox="0 0 512 512" width="16" height="16" aria-hidden="true" fill="white">
                                <path
                                    d="M256 49.5c67.3 0 75.2.3 101.8 1.5 24.6 1.1 37.9 5.2 46.8 8.7 11.8 4.6 20.2 10 29 18.8s14.3 17.2 18.8 29c3.4 8.9 7.6 22.2 8.7 46.8 1.2 26.6 1.5 34.5 1.5 101.8s-.3 75.2-1.5 101.8c-1.1 24.6-5.2 37.9-8.7 46.8-4.6 11.8-10 20.2-18.8 29s-17.2 14.3-29 18.8c-8.9 3.4-22.2 7.6-46.8 8.7-26.6 1.2-34.5 1.5-101.8 1.5s-75.2-.3-101.8-1.5c-24.6-1.1-37.9-5.2-46.8-8.7-11.8-4.6-20.2-10-29-18.8s-14.3-17.2-18.8-29c-3.4-8.9-7.6-22.2-8.7-46.8-1.2-26.6-1.5-34.5-1.5-101.8s.3-75.2 1.5-101.8c1.1-24.6 5.2-37.9 8.7-46.8 4.6-11.8 10-20.2 18.8-29s17.2-14.3 29-18.8c8.9-3.4 22.2-7.6 46.8-8.7 26.6-1.3 34.5-1.5 101.8-1.5m0-45.4c-68.4 0-77 .3-103.9 1.5C125.3 6.8 107 11.1 91 17.3c-16.6 6.4-30.6 15.1-44.6 29.1S23.8 74.5 17.3 91c-6.2 16-10.5 34.3-11.7 61.2C4.4 179 4.1 187.6 4.1 256s.3 77 1.5 103.9c1.2 26.8 5.5 45.1 11.7 61.2 6.4 16.6 15.1 30.6 29.1 44.6s28.1 22.6 44.6 29.1c16 6.2 34.3 10.5 61.2 11.7s35.4 1.5 103.9 1.5 77-.3 103.9-1.5c26.8-1.2 45.1-5.5 61.2-11.7 16.6-6.4 30.6-15.1 44.6-29.1s22.6-28.1 29.1-44.6c6.2-16 10.5-34.3 11.7-61.2s1.5-35.4 1.5-103.9-.3-77-1.5-103.9c-1.2-26.8-5.5-45.1-11.7-61.2-6.4-16.6-15.1-30.6-29.1-44.6s-28.1-22.6-44.6-29.1C405.2 11 386.9 6.7 360 5.5c-27-1.1-35.6-1.4-104-1.4">
                                </path>
                                <path
                                    d="M256 126.6c-71.4 0-129.4 57.9-129.4 129.4s58 129.4 129.4 129.4 129.4-58 129.4-129.4-58-129.4-129.4-129.4m0 213.4c-46.4 0-84-37.6-84-84s37.6-84 84-84 84 37.6 84 84-37.6 84-84 84">
                                </path>
                                <circle cx="390.5" cy="121.5" r="30.2"></circle>
                            </svg>
                        </a>
                        <a href="" target="_blank">
                            <svg viewBox="0 0 512 512" width="16" height="16" aria-hidden="true" fill="white">
                                <path
                                    d="M501 257.5c0-135.3-109.7-245-245-245S11 122.2 11 257.5c0 122.3 89.6 223.6 206.7 242V328.3h-62.2v-70.8h62.2v-54c0-61.4 36.6-95.3 92.5-95.3 26.8 0 54.8 4.8 54.8 4.8v60.3h-30.9c-30.4 0-39.9 18.9-39.9 38.3v46h67.9l-10.9 70.8h-57.1v171.2C411.4 481.1 501 379.8 501 257.5">
                                </path>
                            </svg>
                        </a>
                        <a href="" target="_blank">
                            <svg viewBox="0 0 512 512" width="16" height="16" aria-hidden="true" fill="white">
                                <path
                                    d="M436.2 436.3h-75.9V317.4c0-28.3-.5-64.8-39.5-64.8-39.5 0-45.6 30.9-45.6 62.7v120.9h-75.9V191.9h72.8v33.4h1c7.3-12.5 17.8-22.7 30.5-29.7 12.7-6.9 27-10.3 41.4-9.8 76.9 0 91.1 50.6 91.1 116.4zM113.9 158.5c-8.7 0-17.2-2.6-24.5-7.4-7.2-4.8-12.9-11.7-16.2-19.8s-4.2-16.9-2.5-25.4 5.9-16.4 12-22.5c6.2-6.2 14-10.4 22.5-12.1s17.4-.8 25.4 2.5 14.9 9 19.8 16.2c4.8 7.2 7.4 15.7 7.4 24.5 0 5.8-1.1 11.5-3.3 16.8s-5.5 10.2-9.5 14.3c-4.1 4.1-8.9 7.3-14.3 9.5-5.3 2.3-11 3.4-16.8 3.4m37.9 277.8H75.9V191.9h75.9zM474.1 0H37.8c-9.9-.1-19.4 3.7-26.5 10.6S.1 27 0 36.9V475c.1 9.9 4.2 19.4 11.2 26.3 7.1 6.9 16.6 10.8 26.5 10.7H474c9.9.1 19.5-3.7 26.6-10.6s11.2-16.4 11.3-26.3V36.9c-.1-9.9-4.2-19.4-11.3-26.3S484-.1 474.1 0">
                                </path>
                            </svg>
                        </a>
                    </div>
                </div>
            </div>
        </div>
        <div class="flex space-x-4 md:hidden">
            <div class="flex items-center gap-5">
                <a href="" target="_blank">
                    <svg viewBox="0 0 512 512" width="16" height="16" aria-hidden="true" fill="white">
                        <path
                            d="M256 49.5c67.3 0 75.2.3 101.8 1.5 24.6 1.1 37.9 5.2 46.8 8.7 11.8 4.6 20.2 10 29 18.8s14.3 17.2 18.8 29c3.4 8.9 7.6 22.2 8.7 46.8 1.2 26.6 1.5 34.5 1.5 101.8s-.3 75.2-1.5 101.8c-1.1 24.6-5.2 37.9-8.7 46.8-4.6 11.8-10 20.2-18.8 29s-17.2 14.3-29 18.8c-8.9 3.4-22.2 7.6-46.8 8.7-26.6 1.2-34.5 1.5-101.8 1.5s-75.2-.3-101.8-1.5c-24.6-1.1-37.9-5.2-46.8-8.7-11.8-4.6-20.2-10-29-18.8s-14.3-17.2-18.8-29c-3.4-8.9-7.6-22.2-8.7-46.8-1.2-26.6-1.5-34.5-1.5-101.8s.3-75.2 1.5-101.8c1.1-24.6 5.2-37.9 8.7-46.8 4.6-11.8 10-20.2 18.8-29s17.2-14.3 29-18.8c8.9-3.4 22.2-7.6 46.8-8.7 26.6-1.3 34.5-1.5 101.8-1.5m0-45.4c-68.4 0-77 .3-103.9 1.5C125.3 6.8 107 11.1 91 17.3c-16.6 6.4-30.6 15.1-44.6 29.1S23.8 74.5 17.3 91c-6.2 16-10.5 34.3-11.7 61.2C4.4 179 4.1 187.6 4.1 256s.3 77 1.5 103.9c1.2 26.8 5.5 45.1 11.7 61.2 6.4 16.6 15.1 30.6 29.1 44.6s28.1 22.6 44.6 29.1c16 6.2 34.3 10.5 61.2 11.7s35.4 1.5 103.9 1.5 77-.3 103.9-1.5c26.8-1.2 45.1-5.5 61.2-11.7 16.6-6.4 30.6-15.1 44.6-29.1s22.6-28.1 29.1-44.6c6.2-16 10.5-34.3 11.7-61.2s1.5-35.4 1.5-103.9-.3-77-1.5-103.9c-1.2-26.8-5.5-45.1-11.7-61.2-6.4-16.6-15.1-30.6-29.1-44.6s-28.1-22.6-44.6-29.1C405.2 11 386.9 6.7 360 5.5c-27-1.1-35.6-1.4-104-1.4">
                        </path>
                        <path
                            d="M256 126.6c-71.4 0-129.4 57.9-129.4 129.4s58 129.4 129.4 129.4 129.4-58 129.4-129.4-58-129.4-129.4-129.4m0 213.4c-46.4 0-84-37.6-84-84s37.6-84 84-84 84 37.6 84 84-37.6 84-84 84">
                        </path>
                        <circle cx="390.5" cy="121.5" r="30.2"></circle>
                    </svg>
                </a>
                <a href="" target="_blank">
                    <svg viewBox="0 0 512 512" width="16" height="16" aria-hidden="true" fill="white">
                        <path
                            d="M501 257.5c0-135.3-109.7-245-245-245S11 122.2 11 257.5c0 122.3 89.6 223.6 206.7 242V328.3h-62.2v-70.8h62.2v-54c0-61.4 36.6-95.3 92.5-95.3 26.8 0 54.8 4.8 54.8 4.8v60.3h-30.9c-30.4 0-39.9 18.9-39.9 38.3v46h67.9l-10.9 70.8h-57.1v171.2C411.4 481.1 501 379.8 501 257.5">
                        </path>
                    </svg>
                </a>
                <a href="" target="_blank">
                    <svg viewBox="0 0 512 512" width="16" height="16" aria-hidden="true" fill="white">
                        <path
                            d="M436.2 436.3h-75.9V317.4c0-28.3-.5-64.8-39.5-64.8-39.5 0-45.6 30.9-45.6 62.7v120.9h-75.9V191.9h72.8v33.4h1c7.3-12.5 17.8-22.7 30.5-29.7 12.7-6.9 27-10.3 41.4-9.8 76.9 0 91.1 50.6 91.1 116.4zM113.9 158.5c-8.7 0-17.2-2.6-24.5-7.4-7.2-4.8-12.9-11.7-16.2-19.8s-4.2-16.9-2.5-25.4 5.9-16.4 12-22.5c6.2-6.2 14-10.4 22.5-12.1s17.4-.8 25.4 2.5 14.9 9 19.8 16.2c4.8 7.2 7.4 15.7 7.4 24.5 0 5.8-1.1 11.5-3.3 16.8s-5.5 10.2-9.5 14.3c-4.1 4.1-8.9 7.3-14.3 9.5-5.3 2.3-11 3.4-16.8 3.4m37.9 277.8H75.9V191.9h75.9zM474.1 0H37.8c-9.9-.1-19.4 3.7-26.5 10.6S.1 27 0 36.9V475c.1 9.9 4.2 19.4 11.2 26.3 7.1 6.9 16.6 10.8 26.5 10.7H474c9.9.1 19.5-3.7 26.6-10.6s11.2-16.4 11.3-26.3V36.9c-.1-9.9-4.2-19.4-11.3-26.3S484-.1 474.1 0">
                        </path>
                    </svg>
                </a>
            </div>
        </div>
    </footer>
</template>