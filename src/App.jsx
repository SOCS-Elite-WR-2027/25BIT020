import React from 'react';
import { AppProvider, useApp } from './context/AppContext';
import { AppLayout } from './components/layout/AppLayout';
import { DashboardPage } from './pages/DashboardPage';
import { ServicesPage } from './pages/ServicesPage';
import { ServiceDetailPage } from './pages/ServiceDetailPage';
import { ChecklistPage } from './pages/ChecklistPage';
import { TrackerPage } from './pages/TrackerPage';
import { HelpPage } from './pages/HelpPage';

function PageRouter() {
  const { activePage } = useApp();

  switch (activePage) {
    case 'services':
      return <ServicesPage />;
    case 'service-detail':
      return <ServiceDetailPage />;
    case 'checklist':
      return <ChecklistPage />;
    case 'tracker':
      return <TrackerPage />;
    case 'help':
      return <HelpPage />;
    case 'dashboard':
    default:
      return <DashboardPage />;
  }
}

export default function App() {
  return (
    <AppProvider>
      <AppLayout>
        <PageRouter />
      </AppLayout>
    </AppProvider>
  );
}
