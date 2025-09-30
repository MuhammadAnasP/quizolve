import axios from 'axios';
window.axios = axios;

axios.defaults.baseURL = 'http://127.0.0.1:8001/api';
// axios.defaults.baseURL = 'http://192.168.18.247/quizolv/public/api';
window.axios.defaults.headers.common['X-Requested-With'] = 'XMLHttpRequest';
