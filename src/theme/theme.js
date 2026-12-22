// Friendly, colourful student-style theme tokens

export const colors = {
  // Core surfaces
  background: '#F4F7FF', // Soft sky-lavender canvas
  card: '#FFFFFF',       // Crisp white card surface
  border: '#E2E8F5',     // Subtle cool divider/border

  // Brand & accents
  primary: '#6C63FF',      // Energetic violet-indigo
  primaryLight: '#EAE8FF', // Soft tint for badges & active states
  secondary: '#06B6D4',    // Fresh cyan accent
  accent: '#FF6B9D',       // Playful pink highlight

  // Typography
  text: '#1E2235',      // Deep slate-navy for high readability
  mutedText: '#64708D', // Soft blue-gray for captions & labels

  // Status feedback
  success: '#22C55E',      // Friendly green
  successLight: '#DCFCE7',
  warning: '#F59E0B',      // Cheerful orange
  warningLight: '#FEF3C7',
  danger: '#EF4444',       // Clear red
  dangerLight: '#FEE2E2',
};

export const spacing = {
  xs: 4,
  sm: 8,
  md: 16,
  lg: 24,
  xl: 32,
  xxl: 40,
};

export const borderRadius = {
  sm: 8,
  md: 12,
  lg: 18,
  xl: 24,
  full: 999,
};

export const fontSizes = {
  xs: 12,
  sm: 14,
  md: 16,
  lg: 18,
  xl: 22,
  xxl: 28,
  title: 32,
};

const theme = {
  colors,
  spacing,
  borderRadius,
  fontSizes,
};

export default theme;
