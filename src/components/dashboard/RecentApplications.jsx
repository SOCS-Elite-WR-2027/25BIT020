import React from 'react';
import { useApp } from '../../context/AppContext';
import { STATUS_CONFIG } from '../../data/applicationsData';
import { Card } from '../common/Card';
import { Badge } from '../common/Badge';
import { Button } from '../common/Button';
import { ProgressBar } from '../common/ProgressBar';
import { Icon } from '../common/Icon';

export function RecentApplications() {
  const { applications, navigate } = useApp();
  const recent = applications.slice(0, 3);

  return (
    <Card>
      <div className="section-header" style={{ marginBottom: '12px' }}>
        <div>
          <h2 className="section-title">Recent Applications</h2>
          <p className="section-subtitle">Live status overview of your tracked filings</p>
        </div>
        <Button variant="ghost" size="sm" onClick={() => navigate('tracker')}>
          View all
          <Icon name="chevronRight" size={14} />
        </Button>
      </div>

      <div className="recent-apps-list">
        {recent.map((app) => {
          const cfg = STATUS_CONFIG[app.status] || STATUS_CONFIG.Draft;
          return (
            <div
              key={app.id}
              className="recent-app-item"
              onClick={() => navigate('tracker')}
              role="button"
              tabIndex={0}
              onKeyDown={(e) => {
                if (e.key === 'Enter' || e.key === ' ') {
                  e.preventDefault();
                  navigate('tracker');
                }
              }}
            >
              <div className="recent-app-top">
                <div style={{ minWidth: 0 }}>
                  <div className="recent-app-title truncate">{app.serviceTitle}</div>
                  <div className="recent-app-meta">
                    Ref: {app.refNumber} · Updated {app.updatedDate}
                  </div>
                </div>
                <Badge variant={cfg.badge}>{app.status}</Badge>
              </div>
              <ProgressBar value={app.progress} variant={cfg.progressVariant} small />
            </div>
          );
        })}
      </div>
    </Card>
  );
}
