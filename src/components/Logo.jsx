/** Le logo d'Omenya Academy (public/logo-omenya.svg, repris de ses pages).
 *  `compact` : la version de l'en-tête du téléphone, un peu plus petite. */
export default function Logo({ compact = false, className = '' }) {
  return (
    <img
      src="/logo-omenya.svg"
      alt="Omenya Academy"
      width={compact ? 78 : 96}
      height={compact ? 34 : 42}
      className={`flex-none select-none ${className}`}
      style={{ height: compact ? 34 : 42, width: 'auto' }}
      draggable="false"
    />
  )
}
