/** Placeholder foto: blok cream-200 dengan ornamen bunga taupe-300 (design.md §8). */
export function PhotoPlaceholder() {
  return (
    <div className="flex size-full items-center justify-center bg-cream-200">
      <svg
        viewBox="0 0 64 64"
        className="size-16 text-taupe-300"
        fill="none"
        stroke="currentColor"
        strokeWidth="1.5"
        aria-hidden
      >
        {[0, 72, 144, 216, 288].map((deg) => (
          <ellipse key={deg} cx="32" cy="20" rx="7" ry="12" transform={`rotate(${deg} 32 32)`} />
        ))}
        <circle cx="32" cy="32" r="4" />
      </svg>
    </div>
  );
}
