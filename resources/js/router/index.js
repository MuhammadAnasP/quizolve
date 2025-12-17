import { createRouter, createWebHistory } from 'vue-router';

import Home from '../views/Home.vue';
import Explore from '../views/Explore.vue';
import Featured from '../views/Featured.vue';
import Search from '../views/Search.vue';

import Blog from '../views/Blog/Main.vue';
import BlogDetail from '../views/Blog/Detail.vue';
import ManageBlog from '../views/Blog/Manage.vue';

import Login from '../views/Auth/Login.vue';
import Register from '../views/Auth/Register.vue';
import UserSetup from '../views/UserSetup.vue';
import ForgotPassword from '../views/Auth/ForgotPassword.vue';
import ResetPassword from '../views/Auth/ResetPassword.vue';

import Handpicked from '../views/Handpicked.vue';

import CreateQuiz from '../views/Quiz/Create.vue';
import EditQuiz from '../views/Quiz/Edit.vue';

import Contributions from '../views/Contributions/Main.vue';
import ContributionsQuizList from '../views/Contributions/QuizList.vue';
import ContributionsQuizDetails from '../views/Contributions/QuizDetail.vue';
import ContributionsQuizPlayList from '../views/Contributions/PlayList.vue';
import ContributionsQuizPlayDetails from '../views/Contributions/PlayDetail.vue';
import ContributionsBlogList from '../views/Contributions/BlogList.vue';

import Participations from '../views/Participations/Main.vue';
import ParticipationsPlayList from '../views/Participations/PlayList.vue';
import ParticipationsPlayDetails from '../views/Participations/PlayDetail.vue';

import PrivacyPolicy from '../views/PrivacyPolicy.vue';
import About from '../views/About.vue';
import Contact from '../views/Contact.vue';

import PlayQuiz from '../views/PlayQuiz.vue';

import Profile from '../views/Profile.vue';
import MyProfile from '../views/MyProfile.vue';
import Settings from '../views/Settings/Main.vue';
import BasicTab from '../views/Settings/BasicTab.vue';
import PreferencesTab from '../views/Settings/PreferencesTab.vue';
import PasswordTab from '../views/Settings/PasswordTab.vue';

import Dashboard from '../views/Dashboard/Main.vue';
import DashboardQuizList from '../views/Dashboard/QuizList.vue';
import DashboardFeaturedList from '../views/Dashboard/FeaturedList.vue';
import DashboardUserList from '../views/Dashboard/UserList.vue';
import DashboardUserEdit from '../views/Dashboard/UserEdit.vue';
import DashboardContactList from '../views/Dashboard/ContactList.vue';
import DashboardBlogList from '../views/Dashboard/BlogList.vue';

import NotFound from '../views/NotFound.vue';

const routes = [
    {
        path: '/',
        name: 'home',
        component: Home,
        meta: { requiresAuth: false }
    },
    {
        path: '/explore',
        name: 'explore',
        component: Explore,
        props: route => ({ page: parseInt(route.query.page) || 1 }),
        meta: { requiresAuth: false }
    },
    {
        path: '/featured',
        name: 'featured',
        component: Featured,
        props: route => ({ page: parseInt(route.query.page) || 1 }),
        meta: { requiresAuth: false }
    },
    {
        path: '/search',
        name: 'search',
        component: Search,
        props: route => ({ page: parseInt(route.query.page) || 1 }),
        meta: { requiresAuth: false }
    },
    {
        path: '/blog',
        name: 'blog',
        component: Blog,
        meta: { requiresAuth: false }
    },
    {
        path: '/blog/:id/:slug',
        name: 'blog-detail',
        component: BlogDetail,
        meta: { requiresAuth: false }
    },
    {
        path: '/blog/create',
        name: 'create-blog',
        component: ManageBlog,
        meta: { requiresAuth: true }
    },
    {
        path: '/blog/edit/:id',
        name: 'edit-blog',
        component: ManageBlog,
        meta: { requiresAuth: true }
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
        path: '/user-setup',
        name: 'user-setup',
        component: UserSetup,
        meta: { requiresAuth: true }
    },
    {
        path: '/forgot-password',
        name: 'forgot-password',
        component: ForgotPassword,
        meta: { requiresAuth: false }
    },
    {
        path: '/reset-password',
        name: 'reset-password',
        component: ResetPassword,
        meta: { requiresAuth: false }
    },
    {
        path: '/handpicked',
        name: 'handpicked',
        component: Handpicked,
        meta: { requiresAuth: true }
    },
    {
        path: '/contributions',
        name: 'contributions',
        component: Contributions,
        meta: { requiresAuth: true }
    },
    {
        path: '/contributions/quiz',
        name: 'contributions-quiz-list',
        component: ContributionsQuizList,
        props: route => ({ page: parseInt(route.query.page) || 1 }),
        meta: { requiresAuth: true }
    },
    {
        path: '/contributions/quiz/:id',
        name: 'contributions-quiz-details',
        component: ContributionsQuizDetails,
        meta: { requiresAuth: true }
    },
    {
        path: '/contributions/quiz/:id/plays',
        name: 'contributions-quiz-play-list',
        component: ContributionsQuizPlayList,
        meta: { requiresAuth: true }
    },
    {
        path: '/contributions/quiz/plays/:id',
        name: 'contributions-quiz-play-details',
        component: ContributionsQuizPlayDetails,
        meta: { requiresAuth: true }
    },
    {
        path: '/contributions/blog',
        name: 'contributions-blog-list',
        component: ContributionsBlogList,
        props: route => ({ page: parseInt(route.query.page) || 1 }),
        meta: { requiresAuth: true }
    },
    {
        path: '/participations',
        name: 'participations',
        component: Participations,
        meta: { requiresAuth: true }
    },
    {
        path: '/participations/plays',
        name: 'participations-play-list',
        component: ParticipationsPlayList,
        props: route => ({ page: parseInt(route.query.page) || 1 }),
        meta: { requiresAuth: true }
    },
    {
        path: '/participations/plays/:id',
        name: 'participations-play-details',
        component: ParticipationsPlayDetails,
        meta: { requiresAuth: true }
    },
    {
        path: '/quiz/create',
        name: 'create-quiz',
        component: CreateQuiz,
        meta: { requiresAuth: true }
    },
    {
        path: '/quiz/edit/:id',
        name: 'edit-quiz',
        component: EditQuiz,
        meta: { requiresAuth: true }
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
        meta: { requiresAuth: true }
    },
    {
        path: '/my-profile',
        name: 'my-profile',
        component: MyProfile,
        meta: { requiresAuth: true }
    },
    {
        path: '/my-profile/edit',
        name: 'edit-profile',
        component: Settings,
        meta: { requiresAuth: true },
        children: [
            {
                path: 'basic',
                name: 'basic',
                component: BasicTab
            },
            {
                path: 'preferences',
                name: 'preferences',
                component: PreferencesTab
            },
            {
                path: 'password',
                name: 'password',
                component: PasswordTab
            }
        ]
    },
    {
        path: '/dashboard',
        name: 'dashboard',
        component: Dashboard,
        meta: { requiresAuth: true }
    },
    {
        path: '/dashboard/quiz',
        name: 'dashboard-quiz-list',
        component: DashboardQuizList,
        props: route => ({ page: parseInt(route.query.page) || 1 }),
        meta: { requiresAuth: true }
    },
    {
        path: '/dashboard/quiz/:id',
        name: 'dashboard-quiz-details',
        component: ContributionsQuizDetails,
        meta: { requiresAuth: true }
    },
    {
        path: '/dashboard/featured',
        name: 'dashboard-featured-list',
        component: DashboardFeaturedList,
        props: route => ({ page: parseInt(route.query.page) || 1 }),
        meta: { requiresAuth: true }
    },
    {
        path: '/dashboard/user',
        name: 'dashboard-user-list',
        component: DashboardUserList,
        props: route => ({ page: parseInt(route.query.page) || 1 }),
        meta: { requiresAuth: true }
    },
    {
        path: '/dashboard/user/edit/:id',
        name: 'dashboard-user-edit',
        component: DashboardUserEdit,
        meta: { requiresAuth: true }
    },
    {
        path: '/dashboard/contact',
        name: 'dashboard-contact-list',
        component: DashboardContactList,
        props: route => ({ page: parseInt(route.query.page) || 1 }),
        meta: { requiresAuth: true }
    },
    {
        path: '/dashboard/blog',
        name: 'dashboard-blog-list',
        component: DashboardBlogList,
        props: route => ({ page: parseInt(route.query.page) || 1 }),
        meta: { requiresAuth: true }
    },
    {
        path: '/:pathMatch(.*)*',
        name: 'NotFound',
        component: NotFound
    }
];

const router = createRouter({
    history: createWebHistory(),
    routes
});

export default router;