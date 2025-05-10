<script setup>
import { ref, reactive, nextTick } from 'vue';
import { useAuthStore } from '../store/authStore';
import VueCropper from 'vue-cropperjs';
import axios from 'axios';

import ButtonSecondary from './ButtonSecondary.vue';
import Pencil from './icons/Pencil.vue';
import Close from './icons/Close.vue';
import FlashMessage from './FlashMessage.vue';

const authStore = useAuthStore();
const emits = defineEmits();

const props = defineProps({
    imageName: String,
    type: String,
    mode: {
        default: 'edit',
        type: String
    },
    id: {
        default: 0,
        type: Number
    }
});

const imageName = ref(props.imageName);
const mimeType = ref('');
const cropedImage = ref('');
const selectedFile = ref('');
const dialog = ref(false);
const alert = reactive({
    type: '',
    content: ''
});

const cropperRef = ref(null);
const fileInput = ref(null);

const triggerFileInput = () => {
    if (fileInput.value) {
        fileInput.value.click();
    }
};

const saveImage = () => {
    if (cropperRef.value) {
        cropedImage.value = cropperRef.value.getCroppedCanvas().toDataURL();
        cropperRef.value.getCroppedCanvas().toBlob((blob) => {
            const formData = new FormData();

            var endPoint = '';
            if ('profile' === props.type) {
                formData.append('profile_photo', blob, 'name.jpeg');
                endPoint = '/avatar';
            } else if ('blog' === props.type) {
                formData.append('image', blob, 'name.jpeg');
                if (props.id !== 0 && props.id !== '') {
                    formData.append('id', props.id);
                }
                endPoint = '/blogs/image';
            }

            if (endPoint !== '') {
                axios
                    .post(endPoint, formData)
                    .then((response) => {
                        response = response.data;
                        if (response.status === 'success') {
                            imageName.value = response.path;
                            if ('profile' === props.type) {
                                authStore.updateUserData('user_image', imageName.value);
                            } else {
                                emits('item-image', imageName.value);
                            }
                        }
                        alert.type = response.status;
                        alert.content = response.message;
                        setTimeout(() => {
                            alert.type = '';
                            alert.content = '';
                        }, 2000);
                    })
                    .catch((error) => {
                        console.error(error);
                    });
            }

        }, mimeType.value);
    }
};

const onFileSelect = (e) => {
    const file = e.target.files[0];
    mimeType.value = file.type;

    if (typeof FileReader === 'function') {
        dialog.value = true;
        const reader = new FileReader();
        reader.onload = (event) => {
            selectedFile.value = event.target.result;
            nextTick(() => {
                if (cropperRef.value) {
                    cropperRef.value.replace(selectedFile.value);
                }
            });
        };
        reader.readAsDataURL(file);
    } else {
        alert('Sorry, FileReader API not supported');
    }
};

const closeModal = () => {
    dialog.value = false;
};
</script>

<template>
    <div>
        <FlashMessage v-if="alert.type && alert.content && !('blog' === type && 'add' === mode)" :type="alert.type"
            :content="alert.content" mode="popup" />
        <div v-if="'profile' === type" class="flex flex-col items-center">
            <img :src="imageName" class="w-32 h-32 rounded-full object-cover" alt="Profile Image" />
            <Pencil @click="triggerFileInput" class="w-6 h-6 mt-2 cursor-pointer" />
            <input ref="fileInput" type="file" class="hidden" @change="onFileSelect" />
        </div>
        <div v-else-if="'blog' === type">
            <div v-if="'add' === mode">
                <img v-if="imageName" :src="imageName" class="object-cover" alt="Profile Image" />
                <div @click="triggerFileInput" class="cursor-pointer underline font-bold text-blue-800">{{ imageName ?
                    'Edit' : 'Add' }} image</div>
                <input ref="fileInput" type="file" class="hidden" @change="onFileSelect" />
            </div>
            <div v-else-if="'edit' === mode">
                <img :src="imageName" class="object-cover" alt="Profile Image" />
                <div @click="triggerFileInput" class="cursor-pointer underline font-bold text-blue-800">Edit image</div>
                <input ref="fileInput" type="file" class="hidden" @change="onFileSelect" />
            </div>
        </div>

        <div v-if="dialog" class="fixed inset-0 bg-black bg-opacity-70 flex items-center justify-center">
            <div
                class="bg-white p-8 rounded-md shadow-lg relative w-full sm:w-1/2 mx-4 sm:mx-0 flex flex-col max-w-[90vw] max-h-[90vh] overflow-auto">
                <div v-if="selectedFile">
                    <VueCropper v-show="selectedFile" ref="cropperRef" :src="selectedFile" alt="Source Image"
                        :aspect-ratio="'profile' === type ? 1 : 1.5" class="max-h-[75vh] max-w-full" />
                </div>
                <div class="justify-end flex w-full mt-4">
                    <ButtonSecondary @click="saveImage(), closeModal()">Upload</ButtonSecondary>
                </div>
                <button @click="closeModal" class="absolute top-2 right-2 text-gray-500 hover:text-gray-800">
                    <Close class="w-6 h-6" />
                </button>
            </div>
        </div>
    </div>
</template>

<style scoped>
.vue-cropperjs-container {
    max-height: 75vh;
    max-width: 100%;
}
</style>