<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useAuthStore } from '../store/authStore';
import { getTimeElapsedString } from '../utils/utils'

import TextareaField from './TextareaField.vue';
import ButtonSecondary from '../components/ButtonSecondary.vue';
import FlashMessage from '../components/FlashMessage.vue'
import Loader from './Loader.vue';
import LoginModal from './LoginModal.vue';

const props = defineProps({
    module: String,
    id: Number
});

const authStore = useAuthStore()

const commentsCount = ref(0)
const comments = ref([])
const showAddCommentBlock = ref(false)
const isLoading = ref(false)
const commentsLoaded = ref(false)
const commentSuccess = ref('')
const showLoginModal = ref(false)
const errors = ref({})

const commentData = reactive({
    comment: ''
});

const showComments = async () => {
    isLoading.value = true
    const commentsResponse = await axios.get(`/${props.module}/${props.id}/comments`)
    comments.value = commentsResponse.data;
    isLoading.value = false
    commentsLoaded.value = true
}

const addComment = () => {
    if (authStore.isLoggedIn) {
        showAddCommentBlock.value = true
    } else {
        showLoginModal.value = true
    }
}

const saveComment = async () => {
    try {
        const response = await axios.post(`/${props.module}/${props.id}/comments`, commentData)
        if (response.status === 201 && response.data.comment.id) {
            commentsCount.value++;
            commentSuccess.value = response.data.message
            commentData.comment = ''
            showAddCommentBlock.value = false
            showComments()
            setTimeout(() => {
                commentSuccess.value = null;
            }, 2000);
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors
        } else {
            console.error('Commenting failed: ', error)
        }
    }
}

const deleteComment = async (commentId) => {
    try {
        const response = await axios.delete(`${props.module}/${props.id}/comments/${commentId}`)
        if (response.status === 200 && response.data.message) {
            commentsCount.value--;
            commentSuccess.value = response.data.message
            showAddCommentBlock.value = false
            showComments()
            setTimeout(() => {
                commentSuccess.value = null;
            }, 2000);
        }
    } catch (error) {
        if (error.response && error.response.status === 422) {
            errors.value = error.response.data.errors
        } else {
            console.error('Comment deletion failed: ', error)
        }
    }
}

onMounted(async () => {
    try {
        const commentsCountResponse = await axios.get(`/${props.module}/${props.id}/comments/count`)
        commentsCount.value = commentsCountResponse.data
    } catch (error) {
        console.error('Error fetching comments count: ', error);
    }
});
</script>

<template>
    <LoginModal v-model:display="showLoginModal" />
    <div class="flex gap-3 justify-content mt-5">
        <h1 class="text-2xl font-semibold"><span class=blog-comments-count>{{ commentsCount }}</span> {{ 1 === commentsCount
            ? 'Comment' :
            'Comments' }}
        </h1>
        <ButtonSecondary @click="showComments">SHOW</ButtonSecondary>
        <ButtonSecondary @click="addComment">ADD</ButtonSecondary>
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
            <div v-if="!comments.length && commentsLoaded" class="flex flex-col gap-4 p-4 border border-gray-100 shadow-sm">
                <p class="mt-2">No comments found</p>
            </div>
            <div v-else v-for="(comment, key) in comments" :key="key"
                class="flex flex-col gap-4 p-4 border border-gray-100 shadow-sm">
                <div class="flex gap-5 items-start">
                    <img width="40" :src="comment.user.user_detail.image" alt="comment_user_image" class="rounded-full">
                    <div class="flex-1">
                        <h1 class="text-md font-semibold mb-1">
                            <router-link :to="`/profile/${comment.user_id}/${comment.user.username}`">{{
                                comment.user.username }}</router-link>
                        </h1>
                        <p class="text-xs text-gray-400">{{ getTimeElapsedString(comment.created_at) }}</p>
                        <p class="mt-2">{{ comment.content }}</p>
                    </div>
                    <div>
                        <span v-if="authStore.isLoggedIn && authStore.userData.user_id === comment.user_id"
                            class="delete-icon cursor-pointer" title="Delete" @click="deleteComment(comment.id)">
                            <svg class="w-5 fill-red-600 delete-comment" viewBox="0 0 20 20">
                                <path fill-rule="evenodd"
                                    d="M9 2a1 1 0 00-.894.553L7.382 4H4a1 1 0 000 2v10a2 2 0 002 2h8a2 2 0 002-2V6a1 1 0 100-2h-3.382l-.724-1.447A1 1 0 0011 2H9zM7 8a1 1 0 012 0v6a1 1 0 11-2 0V8zm5-1a1 1 0 00-1 1v6a1 1 0 102 0V8a1 1 0 00-1-1z"
                                    clip-rule="evenodd"></path>
                            </svg>
                        </span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>