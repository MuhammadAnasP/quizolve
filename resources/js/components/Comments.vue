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
    [`${props.module}_id`]: props.id,
    comment: ''
});

const showComments = async () => {
    isLoading.value = true
    const commentsResponse = await axios.get(`/${props.module}/comments/${props.id}`)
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
        const response = await axios.post(`/${props.module}/comment`, commentData)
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
        const response = await axios.delete(`${props.module}/comment/${commentId}`)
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
        const commentsCountResponse = await axios.get(`/${props.module}/comments/count/${props.id}`)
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
    <div class="text-center blog-comments-loader p-5 hidden">
        <div role="status">
            <svg aria-hidden="true" class="inline w-10 h-10 text-gray-200 animate-spin dark:text-gray-600 fill-blue-600"
                viewBox="0 0 100 101" fill="none">
                <path
                    d="M100 50.5908C100 78.2051 77.6142 100.591 50 100.591C22.3858 100.591 0 78.2051 0 50.5908C0 22.9766 22.3858 0.59082 50 0.59082C77.6142 0.59082 100 22.9766 100 50.5908ZM9.08144 50.5908C9.08144 73.1895 27.4013 91.5094 50 91.5094C72.5987 91.5094 90.9186 73.1895 90.9186 50.5908C90.9186 27.9921 72.5987 9.67226 50 9.67226C27.4013 9.67226 9.08144 27.9921 9.08144 50.5908Z"
                    fill="currentColor" />
                <path
                    d="M93.9676 39.0409C96.393 38.4038 97.8624 35.9116 97.0079 33.5539C95.2932 28.8227 92.871 24.3692 89.8167 20.348C85.8452 15.1192 80.8826 10.7238 75.2124 7.41289C69.5422 4.10194 63.2754 1.94025 56.7698 1.05124C51.7666 0.367541 46.6976 0.446843 41.7345 1.27873C39.2613 1.69328 37.813 4.19778 38.4501 6.62326C39.0873 9.04874 41.5694 10.4717 44.0505 10.1071C47.8511 9.54855 51.7191 9.52689 55.5402 10.0491C60.8642 10.7766 65.9928 12.5457 70.6331 15.2552C75.2735 17.9648 79.3347 21.5619 82.5849 25.841C84.9175 28.9121 86.7997 32.2913 88.1811 35.8758C89.083 38.2158 91.5421 39.6781 93.9676 39.0409Z"
                    fill="currentFill" />
            </svg>
            <span class="sr-only">Loading...</span>
        </div>
    </div>
</template>