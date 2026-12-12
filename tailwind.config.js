/** @type {import('tailwindcss').Config} */
// Charte Omenya Academy, la même que la page de vente :
// bleu nuit #00020F, cartes #070B26 / #0B1033, accent bleu électrique #0055FF.
// Geist pour les titres, DM Sans pour le reste.
// Les valeurs vivent dans les variables CSS de src/index.css (:root) ; ici,
// on ne fait que les nommer. Les noms sont ceux de l'espace d'origine
// (navy = titres, ink = texte…) : les écrans n'ont pas à changer.
const v = (nom) => `rgb(var(${nom}) / <alpha-value>)`

export default {
  content: ['./index.html', './src/**/*.{js,jsx}'],
  theme: {
    extend: {
      colors: {
        navy: v('--rgb-text'),          // titres et texte fort  #f6f7f9
        ink: v('--rgb-text-2'),         // texte courant         #c3c9dc
        muted: v('--rgb-text-3'),       // texte secondaire      #8d95ad
        line: 'var(--color-line)',      // #151a3c
        'line-strong': 'var(--color-line-2)', // #232a55
        accent: v('--rgb-accent'),      // bleu, seul accent
        'accent-light': v('--rgb-accent-hover'),
        'accent-pastel': 'var(--color-accent-soft)',
        'on-accent': v('--rgb-on-accent'), // texte posé sur l'accent (blanc)
        canvas: v('--rgb-bg'),          // fond de page
        surface: v('--rgb-surface'),    // cartes
        panel: v('--rgb-surface-2'),    // bloc dans une carte
        // Une seule couleur d'accent : ce qui est « fait » se dit en bleu.
        success: v('--rgb-accent'),
        'success-bg': 'var(--color-accent-soft)',
        // Les erreurs, et elles seules : #ff8a7a.
        red: {
          50: 'rgba(255,138,122,.08)',
          100: 'rgba(255,138,122,.14)',
          200: 'rgba(255,138,122,.32)',
          600: v('--rgb-error'),
          700: v('--rgb-error'),
        },
      },
      fontFamily: {
        display: ['Geist', 'DM Sans', 'system-ui', 'sans-serif'],
        title: ['DM Sans', 'system-ui', '-apple-system', 'Segoe UI', 'sans-serif'],
        body: ['DM Sans', 'system-ui', '-apple-system', 'Segoe UI', 'sans-serif'],
      },
      backgroundImage: {
        grad: 'var(--grad)', // le bleu du bouton de la page de vente
      },
      boxShadow: {
        card: 'none',
        lift: '0 18px 40px rgba(0,0,0,.5)',
      },
    },
  },
  plugins: [],
}
