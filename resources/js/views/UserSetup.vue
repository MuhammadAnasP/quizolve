<script setup>
import { ref, reactive, watch, onMounted } from 'vue'
import { getYears, getCountries } from '../utils/utils'

import InputField from '../components/InputField.vue'
import SelectField from '../components/SelectField.vue'
import RadioField from '../components/RadioField.vue'
import ButtonPrimary from '../components/ButtonPrimary.vue'
import ButtonLoader from '../components/ButtonLoader.vue'

const userDetails = reactive({
    gender: '',
    dob_year: '',
    city: '',
    country: ''
})
const isLoading = ref(false)
const errors = ref({})
</script>

<template>
    <section class="-m-5 md:-m-6">
        <div class="relative flex overflow-hidden">
            <div class="container">
                <div class="flex flex-wrap">
                    <div
                        class="flex flex-col w-full max-w-full px-3 mx-auto md:flex-0 shrink-0 md:w-6/12 lg:w-5/12 xl:w-4/12 bg-white">
                        <div class="relative min-w-0 my-10">
                            <div class="p-1 pb-0">
                                <h1 class="text-3xl mb-5">User details</h1>
                            </div>
                            <div class="flex-auto p-1">
                                <form method="POST">
                                    <RadioField label="Gender" name="gender"
                                        :options="{ 'male': 'Male', 'female': 'Female' }" v-model="userDetails.gender"
                                        :errors="errors.gender" />
                                    <SelectField label="Year of birth" :options="getYears()" v-model="userDetails.dob_year"
                                        :errors="errors.dob_year" />
                                    <InputField label="City" v-model="userDetails.city" :errors="errors.city" />
                                    <SelectField label="Country" :options="getCountries()" v-model="userDetails.country"
                                        :errors="errors.country" />
                                    <p class="my-2">Choose atleast one category</p>
                                    <div class="flex flex-wrap gap-4">
                                        <!-- @if ($categories)
                                            @foreach ($categories as $category)
                                                <span>
                                                    <input type="checkbox" class="hidden peer" name="categories[]" value="{{ $category->id }}" id="category_{{ $category->id }}" />
                                                    <label for="category_{{ $category->id }}" class="inline-block p-2 border-2 rounded-md bg-blue-100 cursor-pointer peer-checked:border-blue-800">
                                                        {{ $category->title }}
                                                    </label>
                                                </span>
                                            @endforeach
                                        @endif -->
                                    </div>
                                    <p class="mt-5 -mb-3">NOTE: You can always change these settings from my profile page
                                    </p>
                                    <ButtonPrimary name="submit" custom_class="mt-3">
                                        <span v-if="!isLoading">Save</span>
                                        <ButtonLoader v-else>Saving</ButtonLoader>
                                    </ButtonPrimary>
                                </form>
                            </div>
                        </div>
                    </div>
                    <div class="w-full max-w-full px-3 lg:flex-0 shrink-0 md:w-6/12">
                        <div class="absolute w-3/5 h-full -mr-32 md:block">
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</template>