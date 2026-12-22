import React from 'react';
import { useApp } from '../../context/AppContext';
import { Icon } from '../common/Icon';

export function Sidebar() {
  const {
    activePage,
    navigate,
    sidebarOpen,
    setSidebarOpen,
    bookmarks,
    applications,
  } = useApp();

  const activeAppsCount = applications.filter((a) => a.status !== 'Approved').length;

  const navItems = [
    { id: 'dashboard', label: 'Dashboard', icon: 'home' },
    { id: 'services', label: 'Services Guide', icon: 'grid', count: bookmarks.length },
    { id: 'tracker', label: 'My Applications', icon: 'clipboard', count: activeAppsCount },
    { id: 'checklist', label: 'Document Checklist', icon: 'fileCheck' },
    { id: 'help', label: 'Help & Support', icon: 'help' },
  ];

  const isActive = (id) =>
    activePage === id || (id === 'services' && activePage === 'service-detail');

  return (
    <>
      <div
        className={`sidebar-backdrop ${sidebarOpen ? 'sidebar-backdrop--open' : ''}`}
        onClick={() => setSidebarOpen(false)}
        aria-hidden="true"
      />

      <aside
        className={`app-sidebar ${sidebarOpen ? 'app-sidebar--open' : ''}`}
        aria-label="Primary navigation"
      >
        <div className="sidebar-header">
          <div className="sidebar-brand">
            <span className="sidebar-brand-mark">
              <Icon name="landmark" size={20} />
            </span>
            <div>
              <div className="sidebar-brand-title">CivicGuide</div>
              <div className="sidebar-brand-sub">Citizen Digital Guide</div>
            </div>
          </div>
          <button
            type="button"
            className="sidebar-close-btn"
            onClick={() => setSidebarOpen(false)}
            aria-label="Close navigation menu"
          >
            <Icon name="x" size={18} />
          </button>
        </div>

        <div className="sidebar-section-label">Menu</div>
        <nav className="sidebar-nav">
          {navItems.map((item) => (
            <button
              key={item.id}
              type="button"
              className={`sidebar-link ${isActive(item.id) ? 'sidebar-link--active' : ''}`}
              onClick={() => navigate(item.id)}
              aria-current={isActive(item.id) ? 'page' : undefined}
            >
              <span className="sidebar-link-main">
                <Icon name={item.icon} size={18} />
                <span>{item.label}</span>
              </span>
              {typeof item.count === 'number' && item.count > 0 && (
                <span className="sidebar-count">{item.count}</span>
              )}
            </button>
          ))}
        </nav>

        <div className="sidebar-helpline">
          <div className="sidebar-helpline-title">
            <Icon name="phone" size={14} />
            <span>24/7 Citizen Helpline</span>
          </div>
          <div className="sidebar-helpline-number">1800-111-2026</div>
          <p className="sidebar-helpline-note">
            Toll-free guidance for digital filings, document verification, and urgent service inquiries.
          </p>
        </div>
      </aside>
    </>
  );
}
