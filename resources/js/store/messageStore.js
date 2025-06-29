import { defineStore } from 'pinia';

export const useMessageStore = defineStore('message', {
    state: () => ({
        message: ''
    }),
    actions: {
        setMessage(msg) {
            this.message = msg;
        },
        clearMessage() {
            this.message = '';
        }
    }
});
