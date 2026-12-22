import React, { createContext, useContext, useState, useEffect, useCallback } from 'react';
import { useLocalStorage } from '../hooks/useLocalStorage';
import { INITIAL_APPLICATIONS, STATUS_CONFIG } from '../data/applicationsData';
import { SERVICES } from '../data/servicesData';

const AppContext = createContext(null);

const VALID_PAGES = ['dashboard', 'services', 'service-detail', 'checklist', 'tracker', 'help'];

function parseInitialRoute() {
  const hash = window.location.hash.replace(/^#\/?/, '');
  if (!hash) return { page: 'dashboard', serviceId: null };
  const [pagePart, idPart] = hash.split('/');
  if (pagePart === 'service' && idPart && SERVICES.some((s) => s.id === idPart)) {
    return { page: 'service-detail', serviceId: idPart };
  }
  if (VALID_PAGES.includes(pagePart) && pagePart !== 'service-detail') {
    return { page: pagePart, serviceId: null };
  }
  return { page: 'dashboard', serviceId: null };
}

export function AppProvider({ children }) {
  const initialRoute = parseInitialRoute();
  const [activePage, setActivePage] = useState(initialRoute.page);
  const [selectedServiceId, setSelectedServiceId] = useState(
    initialRoute.serviceId || SERVICES[0].id
  );
  const [sidebarOpen, setSidebarOpen] = useState(false);
  const [globalSearch, setGlobalSearch] = useState('');
  const [selectedCategory, setSelectedCategory] = useState('all');
  const [toasts, setToasts] = useState([]);

  // Persisted citizen state
  const [bookmarks, setBookmarks] = useLocalStorage('civicguide_bookmarks', [
    'passport-renewal',
    'tax-filing',
    'health-card',
  ]);
  const [checkedDocs, setCheckedDocs] = useLocalStorage('civicguide_checked_docs', {
    'doc-photo-id': true,
    'doc-address': true,
  });
  const [completedSteps, setCompletedSteps] = useLocalStorage('civicguide_completed_steps', {
    'passport-renewal:step-1': true,
  });
  const [applications, setApplications] = useLocalStorage(
    'civicguide_applications',
    INITIAL_APPLICATIONS
  );
  const [textSize, setTextSize] = useLocalStorage('civicguide_text_size', 'normal');

  useEffect(() => {
    document.documentElement.setAttribute('data-text-size', textSize);
  }, [textSize]);

  useEffect(() => {
    const onHashChange = () => {
      const route = parseInitialRoute();
      setActivePage(route.page);
      if (route.serviceId) setSelectedServiceId(route.serviceId);
    };
    window.addEventListener('hashchange', onHashChange);
    return () => window.removeEventListener('hashchange', onHashChange);
  }, []);

  const showToast = useCallback((message, variant = 'default') => {
    const id = Date.now() + Math.random();
    setToasts((prev) => [...prev, { id, message, variant }]);
    window.setTimeout(() => {
      setToasts((prev) => prev.filter((item) => item.id !== id));
    }, 3000);
  }, []);

  const navigate = useCallback((page, options = {}) => {
    if (options.serviceId) {
      setSelectedServiceId(options.serviceId);
      setActivePage('service-detail');
      window.location.hash = `#/service/${options.serviceId}`;
    } else {
      setActivePage(page);
      window.location.hash = page === 'dashboard' ? '#/dashboard' : `#/${page}`;
    }
    if (options.category) {
      setSelectedCategory(options.category);
    }
    setSidebarOpen(false);
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }, []);

  const toggleBookmark = useCallback(
    (serviceId) => {
      setBookmarks((prev) => {
        const exists = prev.includes(serviceId);
        const next = exists ? prev.filter((id) => id !== serviceId) : [...prev, serviceId];
        showToast(exists ? 'Removed from saved guides' : 'Saved to your bookmarks', exists ? 'default' : 'success');
        return next;
      });
    },
    [setBookmarks, showToast]
  );

  const toggleDocument = useCallback(
    (docId) => {
      setCheckedDocs((prev) => ({ ...prev, [docId]: !prev[docId] }));
    },
    [setCheckedDocs]
  );

  const toggleStep = useCallback(
    (serviceId, stepId) => {
      const key = `${serviceId}:${stepId}`;
      setCompletedSteps((prev) => ({ ...prev, [key]: !prev[key] }));
    },
    [setCompletedSteps]
  );

  const addApplication = useCallback(
    ({ serviceId, applicantName, refNumber, notes }) => {
      const service = SERVICES.find((s) => s.id === serviceId);
      if (!service) return;
      const today = new Date().toISOString().slice(0, 10);
      const generatedRef =
        refNumber?.trim() ||
        `CG-${new Date().getFullYear()}-${service.shortTitle
          .slice(0, 4)
          .toUpperCase()
          .replace(/\s+/g, '')}-${Math.floor(1000 + Math.random() * 9000)}`;

      const newApp = {
        id: `app-${Date.now()}`,
        refNumber: generatedRef,
        serviceId: service.id,
        serviceTitle: service.title,
        department: service.department,
        status: 'Draft',
        progress: 15,
        submittedDate: today,
        updatedDate: today,
        nextAction: notes?.trim() || 'Review required documents and submit online.',
        applicantName: applicantName?.trim() || 'Citizen User',
      };
      setApplications((prev) => [newApp, ...prev]);
      showToast('Application added to tracker', 'success');
    },
    [setApplications, showToast]
  );

  const advanceApplicationStatus = useCallback(
    (appId) => {
      setApplications((prev) =>
        prev.map((app) => {
          if (app.id !== appId) return app;
          const nextStatus = STATUS_CONFIG[app.status]?.nextStatus;
          if (!nextStatus) return app;
          const today = new Date().toISOString().slice(0, 10);
          return {
            ...app,
            status: nextStatus,
            progress: nextStatus === 'Approved' ? 100 : Math.min(90, app.progress + 35),
            updatedDate: today,
            nextAction:
              nextStatus === 'Approved'
                ? 'Approved and ready for digital download.'
                : 'Application is actively being reviewed by the department.',
          };
        })
      );
      showToast('Application status updated', 'success');
    },
    [setApplications, showToast]
  );

  const deleteApplication = useCallback(
    (appId) => {
      setApplications((prev) => prev.filter((app) => app.id !== appId));
      showToast('Removed from tracker');
    },
    [setApplications, showToast]
  );

  const toggleTextSize = useCallback(() => {
    setTextSize((prev) => {
      const next = prev === 'normal' ? 'large' : 'normal';
      showToast(next === 'large' ? 'Larger text enabled' : 'Standard text size restored');
      return next;
    });
  }, [setTextSize, showToast]);

  const activeService = SERVICES.find((s) => s.id === selectedServiceId) || SERVICES[0];

  const value = {
    activePage,
    selectedServiceId,
    activeService,
    sidebarOpen,
    setSidebarOpen,
    globalSearch,
    setGlobalSearch,
    selectedCategory,
    setSelectedCategory,
    bookmarks,
    toggleBookmark,
    checkedDocs,
    toggleDocument,
    completedSteps,
    toggleStep,
    applications,
    addApplication,
    advanceApplicationStatus,
    deleteApplication,
    textSize,
    toggleTextSize,
    toasts,
    showToast,
    navigate,
  };

  return <AppContext.Provider value={value}>{children}</AppContext.Provider>;
}

export function useApp() {
  const ctx = useContext(AppContext);
  if (!ctx) throw new Error('useApp must be used inside AppProvider');
  return ctx;
}
