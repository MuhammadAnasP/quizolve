<script setup>
import { ref, reactive, onMounted } from 'vue';
import { useAuthStore } from '../store/authStore';
import { getTimeElapsedString } from '../utils/utils';

import TextareaField from './TextareaField.vue';
import ButtonSecondary from '../components/ButtonSecondary.vue';
import FlashMessage from '../components/FlashMessage.vue';
import Loader from './Loader.vue';
import LoginModal from './LoginModal.vue';
import Trash from '../components/icons/Trash.vue';

const props = defineProps({
    module: String,
    id: Number
});

const authStore = useAuthStore();

const commentsCount = ref(0);
const comments = ref([]);
const showAddCommentBlock = ref(false);
const isLoading = ref(false);
const commentsLoaded = ref(false);
const commentSuccess = ref('');
const showLoginModal = ref(false);
const errors = ref({});

const commentData = reactive({
    comment: ''
});

const showComments = async () => {
    isLoading.value = true;
    const commentsResponse = await axios.get(`/${props.module}/${props.id}/comments`);
    comments.value = commentsResponse.data;
    isLoading.value = false;
    commentsLoaded.value = true;
}

const addComment = () => {
    if (authStore.isLoggedIn) {
        errors.value = '';
        showAddCommentBlock.value = true;
    } else {
        showLoginModal.value = true;
    }
}

const validateForm = () => {
    errors.value = {};

    if (!commentData.comment.trim()) {
        errors.value.comment = ['Comment is required.'];
    }

    return Object.keys(errors.value).length === 0;
};

const saveComment = async () => {
    if (!validateForm()) return;

    isLoading.value = true;
    try {
        const response = await axios.post(`/${props.module}/${props.id}/comments`, commentData);
        if (response.status === 201 && response.data.comment.id) {
            commentsCount.value++;
            commentSuccess.value = response.data.message;
            commentData.comment = '';
            showComments();
            showAddCommentBlock.value = false;
            setTimeout(() => {
                commentSuccess.value = null;
            }, 2000);
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors;
        } else {
            console.error('Commenting failed: ', error);
        }
    }
    isLoading.value = false;
}

const deleteComment = async (commentId) => {
    isLoading.value = true;
    try {
        const response = await axios.delete(`${props.module}/${props.id}/comments/${commentId}`);
        if (response.status === 200 && response.data.message) {
            commentsCount.value--;
            commentSuccess.value = response.data.message;
            showAddCommentBlock.value = false;
            showComments();
            setTimeout(() => {
                commentSuccess.value = null;
            }, 2000);
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors;
        } else {
            console.error('Comment deletion failed: ', error);
        }
    }
    isLoading.value = false;
}

onMounted(async () => {
    try {
        const commentsCountResponse = await axios.get(`/${props.module}/${props.id}/comments/count`);
        commentsCount.value = commentsCountResponse.data;
    } catch (error) {
        console.error('Error fetching comments count: ', error);
    }
});
</script>

<template>
    <LoginModal v-model:display="showLoginModal" />
    <div class="flex gap-3 justify-between items-center mt-5">
        <h1 class="text-2xl font-semibold"><span class=blog-comments-count>{{ $formatNumber(commentsCount) }}</span>
            {{ 1 === commentsCount ? 'Comment' : 'Comments' }}
        </h1>
        <div class="flex gap-3">
            <ButtonSecondary @click="showComments">SHOW</ButtonSecondary>
            <ButtonSecondary @click="addComment">ADD</ButtonSecondary>
        </div>
    </div>
    <FlashMessage v-if="commentSuccess" class="mt-5" type="success" :content="commentSuccess" />
    <div v-if="showAddCommentBlock" class="mt-5 blog-add-comment-block">
        <TextareaField v-model="commentData.comment" :errors="errors.comment" />
        <div class="flex gap-3">
            <ButtonSecondary @click="saveComment">SAVE</ButtonSecondary>
            <ButtonSecondary @click="showAddCommentBlock = false">CANCEL</ButtonSecondary>
        </div>
    </div>
    <div class="blog-comments mt-5">
        <Loader v-if="isLoading" :size="10" />
        <div v-else>
            <div v-if="!comments.length && commentsLoaded"
                class="flex flex-col gap-4 p-4 border border-gray-100 shadow-sm rounded-md">
                <p class="mt-2">No comments found</p>
            </div>
            <div v-else v-for="(comment, key) in comments" :key="key"
                class="flex flex-col gap-4 p-4 border border-gray-100 shadow-sm rounded-md">
                <div class="flex gap-5 items-start">
                    <img width="40" :src="comment.user.user_detail.image" alt="comment_user_image" class="rounded-full">
                    <div class="flex-1">
                        <h1 class="text-md font-semibold mb-1">
                            <router-link :to="`/profile/${comment.user.display_id}/${comment.user.username}`"
                                class="hover:underline">
                                {{ comment.user.username }}
                            </router-link>
                        </h1>
                        <p class="text-xs text-gray-400">{{ getTimeElapsedString(comment.created_at) }}</p>
                        <p class="mt-2">{{ comment.content }}</p>
                    </div>
                    <div>
                        <span
                            v-if="authStore.isLoggedIn && (authStore.userData.user_id === comment.user_id || authStore.userData.is_admin)"
                            class="delete-icon cursor-pointer" title="Delete" @click="deleteComment(comment.id)">
                            <Trash class="w-5 fill-red-600" />
                        </span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>