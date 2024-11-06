import { createRouter, createWebHistory } from 'vue-router'

import Home from '../views/Home.vue'
import Featured from '../views/Featured.vue'
import Blog from '../views/Blog.vue'
import Login from '../views/Login.vue'
import Register from '../views/Register.vue'
import PrivacyPolicy from '../views/PrivacyPolicy.vue'
import About from '../views/About.vue'
import Contact from '../views/Contact.vue'
import PlayQuiz from '../views/PlayQuiz.vue'
import Profile from '../views/Profile.vue'
import Search from '../views/Search.vue'

const routes = [
    {
        path: '/',
        name: 'home',
        component: Home,
        meta: { requiresAuth: false }
    },
    {
        path: '/featured',
        name: 'featured',
        component: Featured,
        meta: { requiresAuth: false }
    },
    {
        path: '/blog',
        name: 'blog',
        component: Blog,
        meta: { requiresAuth: false }
    },
    {
        path: '/login',
        name: 'login',
        component: Login,
        meta: { requiresAuth: false }
    },
    {
        path: '/register',
        name: 'register',
        component: Register,
        meta: { requiresAuth: false }
    },
    {
        path: '/privacy-policy',
        name: 'privacy-policy',
        component: PrivacyPolicy,
        meta: { requiresAuth: false }
    },
    {
        path: '/about',
        name: 'about',
        component: About,
        meta: { requiresAuth: false }
    },
    {
        path: '/contact',
        name: 'contact',
        component: Contact,
        meta: { requiresAuth: false }
    },
    {
        path: '/quiz/play/:id/:slug',
        name: 'play-quiz',
        component: PlayQuiz,
        meta: { requiresAuth: false }
    },
    {
        path: '/profile/:id/:slug',
        name: 'profile',
        component: Profile,
        meta: { requiresAuth: false }
    },
    {
        path: '/search',
        name: 'search',
        component: Search,
        meta: { requiresAuth: false }
    },
]

const router = createRouter({
    history: createWebHistory(),
    routes
})

export default router