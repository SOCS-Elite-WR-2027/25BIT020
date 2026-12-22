export const INITIAL_APPLICATIONS = [
  {
    id: 'app-1',
    refNumber: 'CG-2026-PASS-4821',
    serviceId: 'passport-renewal',
    serviceTitle: 'Passport Application & Renewal',
    department: 'Ministry of External Affairs',
    status: 'Under Review',
    progress: 65,
    submittedDate: '2026-12-08',
    updatedDate: '2026-12-19',
    nextAction: 'Biometrics cleared. Final printing in progress.',
    applicantName: 'Maya Sharma',
  },
  {
    id: 'app-2',
    refNumber: 'CG-2026-HLTH-1934',
    serviceId: 'health-card',
    serviceTitle: 'Public Health Insurance Card',
    department: 'Department of Health Services',
    status: 'Approved',
    progress: 100,
    submittedDate: '2026-11-24',
    updatedDate: '2026-12-02',
    nextAction: 'Digital QR health card is ready to download.',
    applicantName: 'Maya Sharma',
  },
  {
    id: 'app-3',
    refNumber: 'CG-2026-DL-7742',
    serviceId: 'drivers-license',
    serviceTitle: 'Driver License Renewal & Replacement',
    department: 'Department of Motor Vehicles',
    status: 'Action Required',
    progress: 40,
    submittedDate: '2026-12-14',
    updatedDate: '2026-12-20',
    nextAction: 'Upload a clearer scan of your proof of address.',
    applicantName: 'Maya Sharma',
  },
  {
    id: 'app-4',
    refNumber: 'CG-2026-EDU-5509',
    serviceId: 'scholarship-portal',
    serviceTitle: 'National Student Scholarship Grant',
    department: 'Department of Education',
    status: 'Draft',
    progress: 20,
    submittedDate: '2026-12-21',
    updatedDate: '2026-12-21',
    nextAction: 'Attach latest academic transcript and submit.',
    applicantName: 'Maya Sharma',
  },
];

export const STATUS_CONFIG = {
  Approved: { badge: 'success', progressVariant: 'success', nextStatus: null },
  'Under Review': { badge: 'info', progressVariant: 'primary', nextStatus: 'Approved' },
  'Action Required': { badge: 'warning', progressVariant: 'warning', nextStatus: 'Under Review' },
  Draft: { badge: 'neutral', progressVariant: 'primary', nextStatus: 'Under Review' },
};

export const MASTER_DOCUMENTS = [
  {
    id: 'doc-photo-id',
    name: 'Government Photo ID',
    category: 'Identity',
    hint: 'National ID card, passport, or valid driver license',
  },
  {
    id: 'doc-address',
    name: 'Proof of Address',
    category: 'Residency',
    hint: 'Utility bill, bank statement, or lease agreement (< 12 months)',
  },
  {
    id: 'doc-birth-cert',
    name: 'Birth Certificate',
    category: 'Civil Records',
    hint: 'Original or QR-signed certified copy',
  },
  {
    id: 'doc-tax-id',
    name: 'Tax ID / PAN Card',
    category: 'Finance',
    hint: 'Permanent taxpayer identification number card',
  },
  {
    id: 'doc-income',
    name: 'Income / Wage Certificate',
    category: 'Finance',
    hint: 'Annual employer summary or municipal income certificate',
  },
  {
    id: 'doc-photos',
    name: 'Passport-Size Photos',
    category: 'Identity',
    hint: 'Recent color photographs against a plain white background',
  },
  {
    id: 'doc-bank',
    name: 'Bank Account Statement / Passbook',
    category: 'Finance',
    hint: 'For refunds, subsidies, or scholarship transfers',
  },
  {
    id: 'doc-transcript',
    name: 'Latest Academic Transcript',
    category: 'Education',
    hint: 'Institution-stamped mark sheet or enrollment letter',
  },
];

export const HELPLINES = [
  {
    id: 'hl-national',
    name: 'Unified Citizen Helpline',
    number: '1800-111-2026',
    hours: '24/7 Toll-Free',
    description: 'General service guidance, portal navigation, and status checks.',
    color: '#1d4ed8',
    bg: '#eff6ff',
    icon: 'phone',
  },
  {
    id: 'hl-passport',
    name: 'Passport & Civil Records',
    number: '1800-258-1800',
    hours: 'Mon–Sat, 8:00 AM – 8:00 PM',
    description: 'Appointments, biometric verification, and birth certificates.',
    color: '#0d9488',
    bg: '#f0fdfa',
    icon: 'shield',
  },
  {
    id: 'hl-health',
    name: 'Public Health & Welfare Desk',
    number: '1800-114-477',
    hours: '24/7 Multilingual',
    description: 'Health card enrollment, dependent updates, and clinic locator.',
    color: '#e11d48',
    bg: '#fff1f2',
    icon: 'heart',
  },
  {
    id: 'hl-tax',
    name: 'Taxpayer Support Center',
    number: '1800-103-0025',
    hours: 'Mon–Fri, 9:00 AM – 6:00 PM',
    description: 'e-Filing troubleshooting, deduction guidance, and refund tracking.',
    color: '#7c3aed',
    bg: '#f5f3ff',
    icon: 'wallet',
  },
];

export const GENERAL_FAQS = [
  {
    q: 'Are all services on CivicGuide available online?',
    a: 'Most services offer full online submission and digital receipts. Services that require physical inspection—such as vehicle title transfers—clearly display an "In-person step" badge and walk you through appointment preparation.',
  },
  {
    q: 'Is my checklist progress saved if I close the browser?',
    a: 'Yes. Your bookmarks, document readiness ticks, step progress, and tracked applications are stored locally in your browser via localStorage so you can resume anytime on the same device.',
  },
  {
    q: 'What file formats are best when uploading government documents?',
    a: 'Use crisp PDF or JPG scans under 2 MB with all four document corners visible. Avoid glare, shadows, or cropped headers that obscure seals and dates.',
  },
  {
    q: 'How do I increase readability across the dashboard?',
    a: 'Use the "A+" text-size toggle in the top header bar to comfortably enlarge typography across every page.',
  },
  {
    q: 'Can I submit an application directly through this demo app?',
    a: 'CivicGuide is a digital preparation guide and personal tracker. You can prepare every requirement, tick off documents, and track mock or real reference numbers privately in one place.',
  },
];
