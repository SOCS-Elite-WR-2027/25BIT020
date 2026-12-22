import React from 'react';
import { useApp } from '../../context/AppContext';
import { Icon } from '../common/Icon';
import { SearchInput } from '../common/SearchInput';

export function Header() {
  const {
    setSidebarOpen,
    globalSearch,
    setGlobalSearch,
    navigate,
    textSize,
    toggleTextSize,
    applications,
  } = useApp();

  const actionNeededCount = applications.filter((a) => a.status === 'Action Required').length;

  return (
    <header className="app-header">
      <div className="header-left">
        <button
          type="button"
          className="icon-btn mobile-menu-btn"
          onClick={() => setSidebarOpen(true)}
          aria-label="Open navigation menu"
        >
          <Icon name="menu" size={20} />
        </button>

        <button
          type="button"
          className="header-brand"
          onClick={() => navigate('dashboard')}
          aria-label="CivicGuide Home"
        >
          <span className="brand-mark">
            <Icon name="landmark" size={20} />
          </span>
          <span className="brand-text">
            <span className="brand-name">CivicGuide</span>
            <span className="brand-tagline">Digital Services Portal</span>
          </span>
        </button>
      </div>

      <div className="header-search-desktop">
        <SearchInput
          value={globalSearch}
          onChange={(val) => setGlobalSearch(val)}
          onSubmit={() => navigate('services')}
          placeholder="Search passport, tax, health card..."
        />
      </div>

      <div className="header-actions">
        <button
          type="button"
          className={`icon-btn ${textSize === 'large' ? 'icon-btn--active' : ''}`}
          onClick={toggleTextSize}
          title={textSize === 'large' ? 'Switch to standard text size' : 'Increase text size'}
          aria-label="Toggle text size"
          style={{ fontSize: '0.8rem', fontWeight: 700 }}
        >
          A+
        </button>

        <button
          type="button"
          className="icon-btn"
          onClick={() => navigate('tracker')}
          aria-label="View application updates"
          title="Application updates"
        >
          <Icon name="bell" size={18} />
          {actionNeededCount > 0 && <span className="notification-dot" />}
        </button>

        <div className="user-pill" aria-label="Signed in as Maya Sharma">
          <span className="user-avatar">MS</span>
          <span className="user-label">Maya</span>
        </div>
      </div>
    </header>
  );
}
