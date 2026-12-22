export const CATEGORIES = [
  {
    id: 'all',
    label: 'All Services',
    icon: 'grid',
    color: '#1d4ed8',
    bg: '#eff6ff',
    description: 'Browse all available digital civic services.',
  },
  {
    id: 'identity',
    label: 'Identity & Civil',
    icon: 'shield',
    color: '#1d4ed8',
    bg: '#eff6ff',
    description: 'Passports, national IDs, birth and marriage certificates.',
  },
  {
    id: 'transport',
    label: 'Transport',
    icon: 'car',
    color: '#0d9488',
    bg: '#f0fdfa',
    description: 'Driving licenses, vehicle registration, and permits.',
  },
  {
    id: 'tax',
    label: 'Tax & Finance',
    icon: 'wallet',
    color: '#7c3aed',
    bg: '#f5f3ff',
    description: 'Tax returns, PAN/Tax IDs, and digital payment receipts.',
  },
  {
    id: 'health',
    label: 'Health & Welfare',
    icon: 'heart',
    color: '#e11d48',
    bg: '#fff1f2',
    description: 'Public health cards, vaccination records, and pension benefits.',
  },
  {
    id: 'housing',
    label: 'Housing & Property',
    icon: 'building',
    color: '#d97706',
    bg: '#fffbeb',
    description: 'Property records, address updates, and utility connections.',
  },
  {
    id: 'education',
    label: 'Education & Jobs',
    icon: 'graduationCap',
    color: '#0284c7',
    bg: '#f0f9ff',
    description: 'Scholarships, employment exchange, and transcript verification.',
  },
];

export const getCategoryById = (id) =>
  CATEGORIES.find((cat) => cat.id === id) || CATEGORIES[0];
