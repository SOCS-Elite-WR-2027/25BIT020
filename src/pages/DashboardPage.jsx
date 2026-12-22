import React from 'react';
import { useApp } from '../context/AppContext';
import { SERVICES } from '../data/servicesData';
import { MASTER_DOCUMENTS } from '../data/applicationsData';
import { SearchInput } from '../components/common/SearchInput';
import { Button } from '../components/common/Button';
import { Icon } from '../components/common/Icon';
import { StatCard } from '../components/dashboard/StatCard';
import { QuickActions } from '../components/dashboard/QuickActions';
import { RecentApplications } from '../components/dashboard/RecentApplications';
import { ServiceCard } from '../components/services/ServiceCard';

export function DashboardPage() {
  const {
    globalSearch,
    setGlobalSearch,
    navigate,
    bookmarks,
    applications,
    checkedDocs,
  } = useApp();

  const onlineCount = SERVICES.filter((s) => s.onlineAvailable).length;
  const activeApps = applications.filter((a) => a.status !== 'Approved').length;
  const actionRequired = applications.filter((a) => a.status === 'Action Required').length;
  const readyDocsCount = MASTER_DOCUMENTS.filter((d) => checkedDocs[d.id]).length;

  const featuredServices = SERVICES.filter((s) => bookmarks.includes(s.id)).slice(0, 3);
  const displayedServices = featuredServices.length > 0 ? featuredServices : SERVICES.slice(0, 3);

  return (
    <div className="animate-fade-in">
      <section className="hero-banner">
        <div className="hero-content">
          <div className="hero-eyebrow">
            <Icon name="shield" size={13} />
            <span>Official Digital Preparation Hub</span>
          </div>
          <h1 className="hero-title">Good morning, Maya.</h1>
          <p className="hero-subtitle">
            Browse step-by-step government service guides, verify your required documents, and track every application from one mobile-first dashboard.
          </p>
          <div className="hero-search-row">
            <SearchInput
              large
              value={globalSearch}
              onChange={(val) => setGlobalSearch(val)}
              onSubmit={() => navigate('services')}
              placeholder="Search passport, tax filing, license, health card..."
            />
            <Button variant="light" size="lg" onClick={() => navigate('services')}>
              Explore
              <Icon name="arrowRight" size={16} />
            </Button>
          </div>
        </div>
      </section>

      {actionRequired > 0 && (
        <div className="civic-alert" role="status">
          <Icon name="alert" size={20} />
          <div style={{ flex: 1 }}>
            <strong>
              {actionRequired} application{actionRequired > 1 ? 's need' : ' needs'} your attention.
            </strong>{' '}
            Review the requested document update to avoid processing delays.
          </div>
          <Button variant="secondary" size="sm" onClick={() => navigate('tracker')}>
            Review
          </Button>
        </div>
      )}

      <section className="stats-grid" aria-label="Dashboard summary metrics">
        <StatCard
          icon="grid"
          label="Service Guides"
          value={SERVICES.length}
          hint={`${onlineCount} online-ready`}
          color="#1d4ed8"
          bg="#eff6ff"
          onClick={() => navigate('services')}
        />
        <StatCard
          icon="clipboard"
          label="Active Applications"
          value={activeApps}
          hint={`${applications.length} total tracked`}
          color="#0d9488"
          bg="#f0fdfa"
          onClick={() => navigate('tracker')}
        />
        <StatCard
          icon="fileCheck"
          label="Docs Ready"
          value={`${readyDocsCount}/${MASTER_DOCUMENTS.length}`}
          hint="Master vault checklist"
          color="#7c3aed"
          bg="#f5f3ff"
          onClick={() => navigate('checklist')}
        />
        <StatCard
          icon="bookmark"
          label="Saved Guides"
          value={bookmarks.length}
          hint="Quick access bookmarks"
          color="#d97706"
          bg="#fffbeb"
          onClick={() => navigate('services')}
        />
      </section>

      <div className="dashboard-grid">
        <QuickActions />
        <RecentApplications />
      </div>

      <section>
        <div className="section-header">
          <div>
            <h2 className="section-title">
              {featuredServices.length > 0 ? 'Your Saved Guides' : 'Popular Services'}
            </h2>
            <p className="section-subtitle">
              {featuredServices.length > 0
                ? 'Quickly pick up where you left off'
                : 'Most used government services this month'}
            </p>
          </div>
          <Button variant="ghost" size="sm" onClick={() => navigate('services')}>
            All services
            <Icon name="chevronRight" size={14} />
          </Button>
        </div>

        <div className="services-grid">
          {displayedServices.map((service) => (
            <ServiceCard key={service.id} service={service} />
          ))}
        </div>
      </section>
    </div>
  );
}
