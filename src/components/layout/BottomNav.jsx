import React from 'react';
import { useApp } from '../../context/AppContext';
import { Icon } from '../common/Icon';

export function BottomNav() {
  const { activePage, navigate, applications } = useApp();
  const actionCount = applications.filter((a) => a.status === 'Action Required').length;

  const items = [
    { id: 'dashboard', label: 'Home', icon: 'home' },
    { id: 'services', label: 'Services', icon: 'grid' },
    { id: 'tracker', label: 'Tracker', icon: 'clipboard', badge: actionCount },
    { id: 'checklist', label: 'Docs', icon: 'fileCheck' },
    { id: 'help', label: 'Help', icon: 'help' },
  ];

  const isActive = (id) =>
    activePage === id || (id === 'services' && activePage === 'service-detail');

  return (
    <nav className="bottom-nav" aria-label="Mobile navigation">
      {items.map((item) => (
        <button
          key={item.id}
          type="button"
          className={`bottom-nav-btn ${isActive(item.id) ? 'bottom-nav-btn--active' : ''}`}
          onClick={() => navigate(item.id)}
          aria-current={isActive(item.id) ? 'page' : undefined}
        >
          <Icon name={item.icon} size={20} />
          <span>{item.label}</span>
          {item.badge > 0 && <span className="bottom-nav-badge">{item.badge}</span>}
        </button>
      ))}
    </nav>
  );
}
