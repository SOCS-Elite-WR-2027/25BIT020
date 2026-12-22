import React from 'react';
import { useApp } from '../../context/AppContext';
import { Icon } from '../common/Icon';

const ACTIONS = [
  {
    title: 'Renew Passport',
    desc: 'Step-by-step e-form & slot guide',
    icon: 'shield',
    color: '#1d4ed8',
    bg: '#eff6ff',
    serviceId: 'passport-renewal',
  },
  {
    title: 'File Income Tax',
    desc: 'Free portal return checklist',
    icon: 'wallet',
    color: '#7c3aed',
    bg: '#f5f3ff',
    serviceId: 'tax-filing',
  },
  {
    title: 'Health ID Card',
    desc: 'Enroll family & download QR',
    icon: 'heart',
    color: '#e11d48',
    bg: '#fff1f2',
    serviceId: 'health-card',
  },
  {
    title: 'Driver License',
    desc: 'Renew or update address online',
    icon: 'car',
    color: '#0d9488',
    bg: '#f0fdfa',
    serviceId: 'drivers-license',
  },
];

export function QuickActions() {
  const { navigate } = useApp();

  return (
    <section>
      <div className="section-header">
        <div>
          <h2 className="section-title">Quick Actions</h2>
          <p className="section-subtitle">Jump straight into the most requested citizen guides</p>
        </div>
      </div>
      <div className="quick-actions-grid">
        {ACTIONS.map((action) => (
          <button
            key={action.serviceId}
            type="button"
            className="quick-action-btn"
            onClick={() => navigate('service-detail', { serviceId: action.serviceId })}
          >
            <span
              className="quick-action-icon"
              style={{ backgroundColor: action.bg, color: action.color }}
            >
              <Icon name={action.icon} size={19} />
            </span>
            <div>
              <div className="quick-action-title">{action.title}</div>
              <div className="quick-action-desc">{action.desc}</div>
            </div>
          </button>
        ))}
      </div>
    </section>
  );
}
