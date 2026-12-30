<script setup>
import { ref, watch, onMounted, onBeforeUnmount } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useAuthStore } from '../store/authStore';
import { useMessageStore } from '../store/messageStore';

import axios from 'axios';
import ButtonSecondary from '../components/ButtonSecondary.vue';
import ButtonLoader from '../components/ButtonLoader.vue';
import Typewriter from '../components/Typewriter.vue';
import Lens from '../components/icons/Lens.vue';
import Hamburger from '../components/icons/Hamburger.vue';
import FlashMessage from '../components/FlashMessage.vue';
import Instagram from '../components/icons/Instagram.vue';
import Facebook from '../components/icons/Facebook.vue';
import Linkedin from '../components/icons/Linkedin.vue';

import Logo from '../assets/images/logo/logo.png';

const route = useRoute();
const router = useRouter();
const authStore = useAuthStore();
const messageStore = useMessageStore();
const isHomePage = ref(route.path === '/');
const showProfileMenu = ref(false);
const showMobileMenu = ref(false);
const searchKeyword = ref('');
const isRandomQuizLoading = ref(false);

const profileMenuRef = ref(null);
const profileMenuButtonRef = ref(null);
const mobileMenuRef = ref(null);
const mobileMenuToggleButtonRef = ref(null);

const toggleProfileMenu = () => {
    showProfileMenu.value = !showProfileMenu.value;
}

const toggleMobileMenu = () => {
    showMobileMenu.value = !showMobileMenu.value;
}

const doSearch = () => {
    if (!searchKeyword.value || !searchKeyword.value.trim()) {
        return;
    }
    router.push('/search?keyword=' + encodeURIComponent(searchKeyword.value.trim()));
}

const playRandom = async () => {
    isRandomQuizLoading.value = true;
    try {
        const response = await axios.get('/quizzes/random');
        if (response.status === 200 && response.data?.display_id) {
            const slug = response.data.title
                .toString()
                .toLowerCase()
                .trim()
                .replace(/[^a-z0-9\s-]/g, '')
                .replace(/\s+/g, '-')
                .replace(/-+/g, '-');

            router.push(`/quiz/play/${response.data.display_id}/${slug}?t=${Date.now()}`);
        }
    } catch (error) {
        console.error('Random quiz loading failed:', error);
    } finally {
        isRandomQuizLoading.value = false;
    }
}

const doLogout = () => {
    axios.post('/logout');
    authStore.clearUserData();
    messageStore.setMessage('Logged out successfully');
    messageStore.setType('success');
    router.push('/');
}

watch(
    () => route.path,
    (newPath) => {
        isHomePage.value = newPath === '/';
    }
);

watch(
    () => messageStore.message,
    (newMessage) => {
        if (newMessage) {
            setTimeout(() => {
                messageStore.clearMessage();
                messageStore.clearType();
            }, 2000);
        }
    }
);

const handleClickOutside = (event) => {
    const clickedElement = event.target;

    const isMobile = window.innerWidth < 1024;

    if (!isMobile) {
        if (
            showProfileMenu.value &&
            profileMenuRef.value &&
            profileMenuButtonRef.value &&
            !profileMenuRef.value.contains(clickedElement) &&
            !profileMenuButtonRef.value.contains(clickedElement)
        ) {
            showProfileMenu.value = false;
        }
    } else {
        if (showMobileMenu.value) {
            const clickedInsideMobileMenu = mobileMenuRef.value && mobileMenuRef.value.contains(clickedElement);
            const clickedOnToggleButton = mobileMenuToggleButtonRef.value && mobileMenuToggleButtonRef.value.contains(clickedElement);

            const menuItemNodeList = mobileMenuRef.value && mobileMenuRef.value.querySelectorAll('a, button');
            let clickedMenuItem = false;
            if (menuItemNodeList) {
                menuItemNodeList.forEach(el => {
                    if (el.contains(clickedElement) || el === clickedElement) {
                        clickedMenuItem = true;
                    }
                });
            }

            if ((!clickedInsideMobileMenu && !clickedOnToggleButton) || clickedMenuItem) {
                showMobileMenu.value = false;
            }
        }
    }
}

onMounted(() => {
    document.addEventListener('click', handleClickOutside);
});

onBeforeUnmount(() => {
    document.removeEventListener('click', handleClickOutside);
});
</script>

<template>
    <nav class="bg-gradient-to-b from-blue-950 to-black p-5 lg:p-6">
        <div class="flex justify-between items-center gap-3">
            <div class="text-white text-lg font-bold">
                <router-link to="/" aria-label="Go to homepage">
                    <img :src="Logo" width="160" alt="Quizolve logo" loading="lazy" />
                </router-link>
            </div>
            <div v-if="authStore.isLoggedIn" class="hidden lg:flex space-x-6 items-center">
                <router-link to="/explore" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-cyan-300 font-semibold">
                    All quizzes
                </router-link>
                <router-link to="/featured" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-cyan-300 font-semibold">
                    Featured quizzes
                </router-link>
                <router-link to="/handpicked?filter=subcategory" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-cyan-300 font-semibold">
                    Handpicked quizzes
                </router-link>
            </div>
            <div :class="`relative w-full lg:w-1/${authStore.isLoggedIn ? '4' : '3'}`">
                <form @submit.prevent="doSearch" role="search" aria-label="Search quizzes">
                    <input type="text" v-model="searchKeyword" aria-label="Search quizzes"
                        class="w-full py-2 px-4 bg-blue-100 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 placeholder:font-semibold"
                        placeholder="Search quizzes...">
                    <button type="submit" class="absolute right-0 top-0 mt-2 mr-4" aria-label="Search">
                        <Lens class="h-6 w-6 text-gray-500" />
                    </button>
                </form>
            </div>
            <div v-if="authStore.isLoggedIn" class="hidden lg:flex space-x-6 items-center">
                <router-link to="/contributions" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-cyan-300 font-semibold">
                    Contributions
                </router-link>
                <router-link to="/participations" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-cyan-300 font-semibold">
                    Participations
                </router-link>
                <router-link to="/blog" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-cyan-300 font-semibold">Blog</router-link>
                <router-link to="/quiz/create" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-cyan-300 font-semibold">
                    Create quiz
                </router-link>
                <div ref="profileMenuButtonRef" @click="toggleProfileMenu" class="relative inline-block text-left">
                    <img width="40" class="cursor-pointer rounded-full" :src="authStore.userData.user_image"
                        alt="Profile picture" loading="lazy" />
                    <div v-if="showProfileMenu" ref="profileMenuRef"
                        class="absolute right-0 mt-2 w-48 bg-white border border-gray-200 rounded-md shadow-lg z-50">
                        <router-link to="/dashboard" v-if="authStore.isLoggedIn && authStore.userData.is_admin"
                            class="block px-4 py-2 font-semibold text-gray-700 hover:bg-gray-100">
                            Dashboard
                        </router-link>
                        <router-link to="/my-profile"
                            class="block px-4 py-2 font-semibold text-gray-700 hover:bg-gray-100">
                            My profile
                        </router-link>
                        <router-link to="/my-profile/edit/basic"
                            class="block px-4 py-2 font-semibold text-gray-700 hover:bg-gray-100">
                            Settings
                        </router-link>
                        <button @click="doLogout"
                            class="block px-4 py-2 font-semibold text-gray-700 hover:bg-gray-100 w-full text-left">
                            Logout
                        </button>
                    </div>
                </div>
            </div>
            <div v-else class="hidden lg:flex space-x-6 items-center">
                <router-link to="/explore" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-cyan-300 font-semibold">All quizzes</router-link>
                <router-link to="/featured" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-cyan-300 font-semibold">Featured quizzes</router-link>
                <router-link to="/blog" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-cyan-300 font-semibold">Blog</router-link>
                <router-link to="/register" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-cyan-300 font-semibold">Register</router-link>
                <router-link to="/login" class="font-semibold text-white hover:text-blue-300"
                    active-class="text-cyan-300 font-semibold">Login</router-link>
            </div>
            <div class="lg:hidden">
                <button ref="mobileMenuToggleButtonRef" @click="toggleMobileMenu" class="text-white focus:outline-none"
                    aria-label="Toggle mobile menu">
                    <img v-if="authStore.isLoggedIn" width="60" class="rounded-full"
                        :src="authStore.userData.user_image" alt="Profile picture" loading="lazy">
                    <Hamburger v-else class="w-6 h-6" />
                </button>
            </div>
        </div>
        <div v-if="showMobileMenu" ref="mobileMenuRef" class="hidden-menu lg:hidden bg-blue-900 p-4 rounded-md mt-2">
            <router-link @click.native="showMobileMenu = false" to="/explore" class="block px-4 py-2 text-white">All
                quizzes</router-link>
            <router-link @click.native="showMobileMenu = false" to="/featured"
                class="block px-4 py-2 text-white">Featured quizzes</router-link>
            <div v-if="authStore.isLoggedIn">
                <router-link @click.native="showMobileMenu = false" to="/handpicked?filter=subcategory"
                    class="block px-4 py-2 text-white">
                    Handpicked quizzes
                </router-link>
                <router-link @click.native="showMobileMenu = false" to="/contributions"
                    class="block px-4 py-2 text-white">Contributions</router-link>
                <router-link @click.native="showMobileMenu = false" to="/participations"
                    class="block px-4 py-2 text-white">Participations</router-link>
            </div>
            <router-link @click.native="showMobileMenu = false" to="/blog"
                class="block px-4 py-2 text-white">Blog</router-link>
            <div v-if="authStore.isLoggedIn">
                <router-link @click.native="showMobileMenu = false" to="/quiz/create"
                    class="block px-4 py-2 text-white">Create quiz</router-link>
                <router-link v-if="authStore.userData.is_admin" @click.native="showMobileMenu = false" to="/dashboard"
                    class="block px-4 py-2 text-white">Dashboard</router-link>
                <router-link @click.native="showMobileMenu = false" to="/my-profile"
                    class="block px-4 py-2 text-white">My profile</router-link>
                <router-link @click.native="showMobileMenu = false" to="/my-profile/edit/basic"
                    class="block px-4 py-2 text-white">Settings</router-link>
                <button @click="doLogout" class="block px-4 py-2 text-white">
                    Logout
                </button>
            </div>
            <div v-else>
                <router-link @click.native="showMobileMenu = false" to="/register"
                    class="block px-4 py-2 text-white">Register</router-link>
                <router-link @click.native="showMobileMenu = false" to="/login"
                    class="block px-4 py-2 text-white">Login</router-link>
            </div>
        </div>
    </nav>

    <div v-if="authStore.isLoggedIn"
        class="flex justify-between items-center w-full p-5 lg:p-6 bg-gradient-to-b from-blue-100 to-blue-50">
        <h1 class="text-xl">Welcome, <span class="font-bold">{{ authStore.userData.username }}</span></h1>
        <ButtonSecondary @click="playRandom" customClass="bg-blue-200">
            <span v-if="!isRandomQuizLoading">Play random quiz</span>
            <ButtonLoader v-else />
        </ButtonSecondary>
    </div>

    <div v-if="isHomePage" class="w-full p-5 lg:p-6 bg-black font-mono">
        <h1 class="lg:text-5xl text-3xl mt-5 text-white">WELCOME TO QUIZOLVE</h1>
        <h1 class="lg:text-xl text-white">Your brain's best workout!</h1>
        <hr class="border-t-2 border-dashed border-gray-500 my-4" />
        <h1 class="lg:text-3xl text-xl text-white my-5">Dive in and test yourself, or craft your own quizzes focused on
            <Typewriter />
        </h1>
    </div>

    <section class="p-5 lg:p-6">
        <FlashMessage v-if="messageStore.message" :type="messageStore.type" mode="popup"
            :content="messageStore.message" />
        <router-view :key="$route.fullPath" />
    </section>

    <footer class="bg-gradient-to-b from-black to-blue-950 p-5 lg:p-6">
        <div class="flex flex-row justify-between items-start">
            <div>
                <router-link to="/" aria-label="Go to homepage">
                    <img :src="Logo" width="160" alt="Quizolve logo" loading="lazy" />
                </router-link>
                <p class="mt-2 text-white">Your brain's best workout!</p>
            </div>
            <div class="hidden lg:block">
                <div class="grid gap-4 lg:grid-cols-5">
                    <!-- categories here -->
                </div>
                <div class="flex justify-center mt-4">
                    <hr class="border-t-2 border-gray-300 w-1/3" />
                </div>
                <p class="text-white text-xs mt-4 text-center">
                    © {{ new Date().getFullYear() }} Quizolve. All rights reserved.
                </p>
            </div>
            <div>
                <div class="flex flex-col lg:flex-row lg:gap-5">
                    <router-link to="/" class="font-semibold text-white hover:text-blue-300"
                        active-class="text-cyan-300 font-semibold">Home</router-link>
                    <router-link to="/privacy-policy" class="font-semibold text-white hover:text-blue-300"
                        active-class="text-cyan-300 font-semibold">
                        Privacy policy
                    </router-link>
                    <router-link to="/about" class="font-semibold text-white hover:text-blue-300"
                        active-class="text-cyan-300 font-semibold">About</router-link>
                    <router-link to="/contact" class="font-semibold text-white hover:text-blue-300"
                        active-class="text-cyan-300 font-semibold">Contact</router-link>
                </div>
                <div class="flex flex-col items-center space-y-4 hidden lg:block mt-5">
                    <div class="flex items-center gap-5">
                        <!-- <a href="" target="_blank">
                            <Instagram />
                        </a>
                        <a href="" target="_blank">
                            <Facebook />
                        </a>
                        <a href="" target="_blank">
                            <Linkedin />
                        </a> -->
                    </div>
                </div>
            </div>
        </div>
        <div class="flex space-x-4 lg:hidden">
            <div class="flex items-center gap-5">
                <!-- <a href="" target="_blank">
                    <Instagram />
                </a>
                <a href="" target="_blank">
                    <Facebook />
                </a>
                <a href="" target="_blank">
                    <Linkedin />
                </a> -->
            </div>
        </div>
    </footer>
</template>