import defaultTheme from 'tailwindcss/defaultTheme';
import forms from '@tailwindcss/forms';
import daisyui from 'daisyui';

/** @type {import('tailwindcss').Config} */
export default {
    content: [
        './vendor/laravel/framework/src/Illuminate/Pagination/resources/views/*.blade.php',
        './storage/framework/views/*.php',
        './resources/views/**/*.blade.php',
    ],

    theme: {
        extend: {
            colors: {
                // Cores personalizadas podem ser mantidas aqui, mas o ideal
                // é gerenciá-las pelo tema do DaisyUI abaixo.
            },
            fontFamily: {
                sans: ['Figtree', ...defaultTheme.fontFamily.sans],
            },
        },
    },

    plugins: [
        forms({
            strategy: 'class', // Usa classes ao invés de estilos base
        }),
        daisyui,
    ],

    // Configuração do DaisyUI.
    // Para usar um tema específico, adicione-o à lista.
    daisyui: {
        styled: true,
        themes: [
            "autumn",
            {
                talentos: {
                    "primary": "#B03A2E",          // Laranja principal
                    "secondary": "#FFB66E",        // Vermelho
                    "accent": "#fbbf24",           // Amarelo/dourado
                    "neutral": "#374151",          // Cinza escuro
                    "base-100": "#ffffff",         // Branco
                    "base-200": "#f3f4f6",         // Cinza claro
                    "base-300": "#e5e7eb",         // Cinza médio
                    "info": "#3b82f6",             // Azul
                    "success": "#10b981",          // Verde
                    "warning": "#f59e0b",          // Amarelo
                    "error": "#ef4444",            // Vermelho erro
                },
            },
        ],
        base: true,
        utils: true,
        logs: true,
        rtl: false,
    },
};
