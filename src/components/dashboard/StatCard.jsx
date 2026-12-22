import React from 'react';
import { Card } from '../common/Card';
import { Icon } from '../common/Icon';

export function StatCard({ icon, label, value, hint, color = '#1d4ed8', bg = '#eff6ff', onClick }) {
  return (
    <Card
      interactive={Boolean(onClick)}
      className="stat-card"
      onClick={onClick}
      role={onClick ? 'button' : undefined}
      tabIndex={onClick ? 0 : undefined}
      onKeyDown={
        onClick
          ? (e) => {
              if (e.key === 'Enter' || e.key === ' ') {
                e.preventDefault();
                onClick();
              }
            }
          : undefined
      }
    >
      <div className="stat-card__top">
        <span className="stat-card__icon" style={{ backgroundColor: bg, color }}>
          <Icon name={icon} size={20} />
        </span>
      </div>
      <div>
        <div className="stat-card__value">{value}</div>
        <div className="stat-card__label">{label}</div>
        {hint && <div className="stat-card__hint">{hint}</div>}
      </div>
    </Card>
  );
}
