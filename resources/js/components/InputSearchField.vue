<script setup>
import { ref, watch, onMounted, nextTick } from 'vue';

const props = defineProps({
    placeholder: String,
    inputClass: String,
    divClass: String,
    errors: {
        type: Array,
        default: () => []
    },
    modelValue: {
        type: Array,
        default: () => []
    },
    apiEndpoint: {
        type: String,
        required: true
    },
    extraParameter: {
        type: String,
        default: ''
    },
    prefillOptions: {
        type: Array,
        default: () => []
    }
});

const emit = defineEmits(['update:modelValue']);

const search = ref('');
const dropdownVisible = ref(false);
const options = ref([]);
const loading = ref(false);
const searchInputRef = ref(null);
const searchCache = new Map();

let debounceTimeout = null;

const fetchOptions = async (query) => {
    if (searchCache.has(query)) {
        options.value = searchCache.get(query);
        return;
    }

    loading.value = true;

    try {
        const response = await fetch(`${props.apiEndpoint}?search=${encodeURIComponent(query)}${props.extraParameter}`);
        const data = await response.json();
        searchCache.set(query, data);

        const byIdCache = searchCache.get('__byId__') || [];
        const updated = [...byIdCache];

        data.forEach(opt => {
            if (!updated.find(item => item.id === opt.id)) {
                updated.push(opt);
            }
        });

        searchCache.set('__byId__', updated);
        options.value = data;
    } catch (err) {
        console.error('Fetch error:', err);
    } finally {
        loading.value = false;
    }
};

watch(search, (newVal) => {
    clearTimeout(debounceTimeout);
    debounceTimeout = setTimeout(() => {
        if (newVal.trim()) {
            fetchOptions(newVal.trim());
            if (!dropdownVisible.value) {
                dropdownVisible.value = true;
            }
        } else {
            options.value = [];
        }
    }, 300);
});

const toggleSelection = (id) => {
    const updated = props.modelValue.includes(id)
        ? props.modelValue.filter(val => val !== id)
        : [...props.modelValue, id];

    emit('update:modelValue', updated);
    search.value = '';
    dropdownVisible.value = false;

    nextTick(() => {
        if (searchInputRef.value) {
            searchInputRef.value.focus();
        }
    });
};

const isSelected = (id) => props.modelValue.includes(id);

const handleBlur = () => {
    setTimeout(() => {
        dropdownVisible.value = false;
    }, 150);
};

const getOptionById = (id) => {
    const allCached = searchCache.get('__byId__') || [];
    return allCached.find(opt => opt.id === id) || null;
};

const initPrefill = (prefill) => {
    if (!prefill || !Array.isArray(prefill)) return;

    searchCache.set('', prefill);

    const byIdCache = searchCache.get('__byId__') || [];
    const updated = [...byIdCache];

    prefill.forEach(opt => {
        if (!updated.find(item => item.id === opt.id)) {
            updated.push(opt);
        }
    });

    searchCache.set('__byId__', updated);
};

const handleSelection = (event, id) => {
    if (event) {
        event.preventDefault();
        event.stopPropagation();
    }
    toggleSelection(id);
};

onMounted(() => {
    initPrefill(props.prefillOptions);
});

watch(() => props.prefillOptions, (newOptions) => {
    initPrefill(newOptions);
}, { immediate: true });
</script>

<template>
    <div class="mb-3">
        <div :class="['relative', divClass]">
            <input ref="searchInputRef" type="text" v-model="search" :placeholder="placeholder"
                :class="['w-full text-sm rounded-md border border-gray-500 px-3 py-2.5 h-10 font-semibold text-gray-700 focus:border-blue-600 focus:outline-none', inputClass]"
                @focus="dropdownVisible = true" @blur="handleBlur" />

            <div v-show="dropdownVisible"
                class="absolute z-10 bg-white border border-gray-300 rounded-md w-full max-h-60 overflow-y-auto mt-1">
                <div v-if="loading" class="px-3 py-2 text-gray-400 text-sm font-semibold">Loading...</div>

                <div v-if="!loading && options.length === 0" class="px-3 py-2 text-red-500 text-sm font-semibold">
                    No results found
                </div>

                <div v-for="option in options" :key="option.id"
                    class="px-3 py-2 hover:bg-gray-100 flex items-center text-sm font-semibold select-none"
                    @click="(e) => handleSelection(e, option.id)" @touchstart="(e) => handleSelection(e, option.id)"
                    @touchend="(e) => e.preventDefault()" @mousedown="(e) => e.preventDefault()">
                    <input type="checkbox" class="mr-2 pointer-events-none" :checked="isSelected(option.id)" readonly />
                    <span class="flex-grow">{{ option.title }}</span>
                </div>
            </div>
        </div>

        <p v-for="(error, errorId) in errors" :key="errorId" class="text-red-500 font-bold text-sm">
            {{ error }}
        </p>

        <div class="selected-subcategories flex flex-wrap gap-4 mt-3">
            <span v-for="id in modelValue" :key="id" class="subcategory-item" @click="toggleSelection(id)"
                @touchstart="toggleSelection(id)">
                <input type="checkbox" class="hidden" :value="id" checked />
                <label
                    class="inline-block px-2 py-1 border-2 rounded-md bg-white border-blue-800 cursor-pointer select-none">
                    {{ getOptionById(id)?.title || `#${id}` }}
                </label>
            </span>
        </div>
    </div>
</template>
