import defaultTheme from 'tailwindcss/defaultTheme';

/** @type {import('tailwindcss').Config} */
export default {
    content: [
        './vendor/laravel/framework/src/Illuminate/Pagination/resources/views/*.blade.php',
        './storage/framework/views/*.php',
        './resources/**/*.blade.php',
        './resources/**/*.js',
        './resources/**/*.vue',
    ],
    safelist: [
        'bg-blue-600',
        'bg-green-600',
        'bg-purple-700',
        'bg-yellow-800',
        'bg-teal-600',
        'bg-rose-700',
        'bg-red-600',
        'bg-indigo-700',
        'bg-gray-700',
        'bg-orange-600',
        'bg-cyan-600',
        'bg-amber-700',
        'bg-pink-600',
        'text-cyan-300',
    ],
    theme: {
        extend: {
            fontFamily: {
                sans: ['Figtree', ...defaultTheme.fontFamily.sans],
            },
            colors: {
                blue: {
                    100: '#e0f2fe',
                    200: '#bae6fd',
                    300: '#7dd3fc',
                    400: '#38bdf8',
                    500: '#0ea5e9',
                    600: '#0284c7',
                    700: '#0369a1',
                    800: '#075985',
                    900: '#173671'
                },
            },
        },
    },
    plugins: [],
};
