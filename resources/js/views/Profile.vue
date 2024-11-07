<script setup>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { getGrade } from '../utils/utils'

const route = useRoute()

const profile_id = Number(route.params.id)
const userDetails = ref([])

onMounted(async () => {
    try {
        const userResponse = await axios.get('/profile/' + profile_id);
        userDetails.value = userResponse.data;
    } catch (error) {
        console.error('Error fetching user details: ', error);
    }
});
</script>

<template>
    <div class="bg-white rounded-lg shadow-lg flex flex-col md:flex-row p-3">
        <div class="w-full md:w-1/3 mb-6 md:mb-0">
            <img class="w-60 rounded-full mx-auto" src="" alt="Profile picture">
        </div>
        <div class="w-full md:w-2/3 md:pl-6">
            <h1 class="text-3xl font-semibold mb-2">{{ userDetails.username }}</h1>
            <div v-if="userDetails.user_detail"
                class="bg-gradient-to-b from-blue-100 to-blue-50 shadow-md rounded-sm p-3 flex justify-between items-center my-3">
                <h1 class="text-lg font-bold">LEVEL {{ userDetails.user_detail.level }}</h1>
                <h1 class="text-lg font-semibold">{{ getGrade(userDetails.user_detail.grade) }}</h1>
            </div>
            <p v-if="userDetails.user_detail" class="text-gray-600">
                {{ userDetails.user_detail.description ? userDetails.user_detail.description : '---' }}
            </p>
        </div>
    </div>
    <!-- <div class="mt-5">
            <div class="flex gap-2 items-center my-5">
                <h1 class="text-3xl flex-1">Contributions</h1>
            </div>
            @php
            $show_contribution_stats = false;
            if (! empty($user_details->user_detail->preference)) {
            $user_preference = $user_details->user_detail->preference;
            $user_preference = html_entity_decode($user_preference);
            $user_preference = json_decode($user_preference);
            $show_contribution_stats = isset($user_preference->contribution_stats) ? $user_preference->contribution_stats :
            false;
            }
            @endphp
            @if ($show_contribution_stats)
            <div class="mb-5">
                <div class="grid gap-4 grid-cols-2 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-6">
                    <x-stats-card label="Quizzes" value="{{ $quiz_stats['quizzes'] }}" />
                    <x-stats-card label="Plays" value="{{ $quiz_stats['plays'] }}" />
                    <x-stats-card label="Likes" value="{{ $quiz_stats['likes'] }}" />
                    <x-stats-card label="Dislikes" value="{{ $quiz_stats['dislikes'] }}" />
                    <x-stats-card label="Comments" value="{{ $quiz_stats['comments'] }}" />
                    <x-stats-card
                        label="Out of {{ 1 === $quiz_stats['ratings'] ? '1 rating' : $quiz_stats['ratings'] . ' ratings' }}"
                        value="{{ $quiz_stats['avg_rating'] }}" />
                </div>
            </div>
            @endif
            <div class="flex gap-2 items-center border-t-4 border-blue-800 pt-5">
                <h1 class="text-2xl font-semibold flex-1">Quizzes</h1>
                @if ($user_quizzes->isNotEmpty())
                <a href="/search?user={{ $user_details->id }}">
                    <x-button>View all</x-button>
                </a>
                @endif
            </div>
            <div class="overflow-x-auto">
                <table class="w-full text-left text-md border border-black my-5">
                    <thead class="text-gray-700 bg-gray-200">
                        <tr>
                            <th class="p-3">Title</th>
                            <th class="p-3">Type</th>
                            <th class="p-3">Date</th>
                        </tr>
                    </thead>
                    <tbody class="p-3">
                        @if ($user_quizzes->isNotEmpty())
                        @foreach ($user_quizzes as $user_quiz)
                        <tr class="odd:bg-white even:bg-gray-100">
                            <td class="p-3">
                                <a href="/quiz/play/{{ $user_quiz->id }}/{{ Str::slug($user_quiz->title) }}">{{
                                    $user_quiz -> title }}</a>
                            </td>
                            <td class="p-3">{{ str_replace('_', ' ', strtoupper($user_quiz -> type)) }}</td>
                            <td class="p-3">{{ date_format($user_quiz -> created_at, 'M d, Y') }}</td>
                        </tr>
                        @endforeach
                        @else
                        <tr>
                            <td class="p-3 text-center" colspan="3">This user didn't created any quizzes yet</td>
                        </tr>
                        @endif
                    </tbody>
                </table>
            </div>
            <div class="flex gap-2 items-center border-t-4 border-blue-800 pt-5">
                <h1 class="text-2xl font-semibold flex-1">Blogs</h1>
                @if ($user_blogs->isNotEmpty())
                <a href="/blog?user={{ $user_details->id }}">
                    <x-button>View all</x-button>
                </a>
                @endif
            </div>
            <div class="overflow-x-auto">
                <table class="w-full text-left text-md border border-black my-5">
                    <thead class="text-gray-700 bg-gray-200">
                        <tr>
                            <th class="p-3">Title</th>
                            <th class="p-3">Date</th>
                        </tr>
                    </thead>
                    <tbody class="p-3">
                        @if ($user_blogs->isNotEmpty())
                        @foreach ($user_blogs as $user_blog)
                        <tr class="odd:bg-white even:bg-gray-100">
                            <td class="p-3">
                                <a href="/blog/{{ $user_blog->id }}/{{ Str::slug($user_blog->title) }}">{{ $user_blog ->
                                    title
                                }}</a>
                            </td>
                            <td class="p-3">{{ date_format($user_blog -> created_at, 'M d, Y') }}</td>
                        </tr>
                        @endforeach
                        @else
                        <tr>
                            <td class="p-3 text-center" colspan="3">This user didn't created any blogs yet</td>
                        </tr>
                        @endif
                    </tbody>
                </table>
            </div>
        </div> -->
</template>