# CivicGuide — Government Services Digital Guide & Dashboard

A modern, mobile-first Government Services Digital Guide & Dashboard built with **React**, **Vite**, **JavaScript**, and **CSS**.

## Features

- **Dashboard**: Hero search bar, KPI summary cards, Quick Actions, Recent Applications, action-needed alerts, and saved guides.
- **Services Directory**: Searchable and filterable catalog of 9 civic services across 6 departments (Identity & Civil, Transport, Tax & Finance, Health & Welfare, Housing & Property, Education & Jobs) with online-only filter, saved filter, and sorting.
- **Service Detail Guide**: Complete digital walkthrough including processing time, fee, department helpline, eligibility criteria, interactive required-documents checklist, checkable step-by-step progress tracker, and service FAQs.
- **Document Readiness Center**: Master Citizen Vault checklist synced across every bookmarked service via `localStorage`.
- **Applications Tracker**: Status filter tabs (`All`, `Action Required`, `Under Review`, `Draft`, `Approved`), reference ID copy button, status advancement, delete action, and modal form to track new applications.
- **Help & Support**: Official helpline directory and searchable FAQ accordion.
- **Mobile-First & Accessible**: Sticky top bar with `A+` text-size toggle, collapsible sidebar drawer on mobile / persistent sidebar on desktop, bottom navigation bar on mobile, and keyboard-accessible modals.

## Project Structure

```text
├── index.html
├── package.json
├── vite.config.js
└── src/
    ├── main.jsx
    ├── App.jsx
    ├── context/
    │   └── AppContext.jsx
    ├── hooks/
    │   └── useLocalStorage.js
    ├── data/
    │   ├── categoriesData.js
    │   ├── servicesData.js
    │   └── applicationsData.js
    ├── styles/
    │   ├── variables.css
    │   ├── global.css
    │   ├── layout.css
    │   ├── components.css
    │   └── pages.css
    ├── components/
    │   ├── common/      (Badge, Button, Card, EmptyState, Icon, Modal, ProgressBar, SearchInput, Toast)
    │   ├── layout/      (AppLayout, BottomNav, Header, Sidebar)
    │   ├── dashboard/   (QuickActions, RecentApplications, StatCard)
    │   ├── services/    (CategoryFilter, ServiceCard, ServiceStepGuide)
    │   └── tracker/     (ApplicationCard, NewApplicationModal)
    └── pages/
        ├── DashboardPage.jsx
        ├── ServicesPage.jsx
        ├── ServiceDetailPage.jsx
        ├── ChecklistPage.jsx
        ├── TrackerPage.jsx
        └── HelpPage.jsx
```

## Getting Started

> Requires **Node.js (v18+)** and **npm**.

```bash
npm install
npm run dev
```

To create a production build:

```bash
npm run build
npm run preview
```
