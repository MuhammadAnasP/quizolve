import { defineStore } from 'pinia';

export const useMessageStore = defineStore('message', {
    state: () => ({
        message: '',
        type: ''
    }),
    actions: {
        setMessage(msg) {
            this.message = msg;
        },
        clearMessage() {
            this.message = '';
        },
        setType(type) {
            this.type = type;
        },
        clearType() {
            this.type = '';
        }
    }
});
