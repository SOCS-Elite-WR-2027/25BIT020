import React from 'react';
import { useApp } from '../../context/AppContext';
import { STATUS_CONFIG } from '../../data/applicationsData';
import { Card } from '../common/Card';
import { Badge } from '../common/Badge';
import { Button } from '../common/Button';
import { ProgressBar } from '../common/ProgressBar';
import { Icon } from '../common/Icon';

export function ApplicationCard({ application }) {
  const { navigate, advanceApplicationStatus, deleteApplication, showToast } = useApp();
  const cfg = STATUS_CONFIG[application.status] || STATUS_CONFIG.Draft;

  const copyRef = async () => {
    try {
      await navigator.clipboard.writeText(application.refNumber);
      showToast(`Copied ${application.refNumber}`, 'success');
    } catch {
      showToast(`Reference: ${application.refNumber}`);
    }
  };

  return (
    <Card>
      <div className="app-card__header">
        <div style={{ minWidth: 0 }}>
          <h3 className="app-card__title">{application.serviceTitle}</h3>
          <div className="text-muted" style={{ fontSize: '0.78rem', marginTop: '2px' }}>
            {application.department}
          </div>
          <button
            type="button"
            className="app-card__ref"
            onClick={copyRef}
            title="Copy reference number"
          >
            <span>{application.refNumber}</span>
            <Icon name="copy" size={12} />
          </button>
        </div>
        <Badge variant={cfg.badge}>{application.status}</Badge>
      </div>

      <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: '0.78rem', marginBottom: '6px' }}>
        <span className="text-secondary" style={{ fontWeight: 600 }}>Completion progress</span>
        <span style={{ fontWeight: 700, color: 'var(--color-navy-900)' }}>{application.progress}%</span>
      </div>
      <ProgressBar value={application.progress} variant={cfg.progressVariant} />

      <div className="app-card__details">
        <div className="meta-item">
          <span className="meta-label">Applicant</span>
          <span className="meta-value">{application.applicantName}</span>
        </div>
        <div className="meta-item">
          <span className="meta-label">Last updated</span>
          <span className="meta-value">{application.updatedDate}</span>
        </div>
      </div>

      <div
        style={{
          padding: '10px 12px',
          borderRadius: 'var(--radius-sm)',
          background: 'var(--color-surface-subtle)',
          border: '1px solid var(--color-border)',
          fontSize: '0.8rem',
          color: 'var(--color-text-secondary)',
          marginBottom: '12px',
        }}
      >
        <strong style={{ color: 'var(--color-navy-900)' }}>Next step:</strong> {application.nextAction}
      </div>

      <div className="app-card__actions">
        <div style={{ display: 'flex', flexWrap: 'wrap', gap: '8px' }}>
          <Button
            variant="secondary"
            size="sm"
            onClick={() => navigate('service-detail', { serviceId: application.serviceId })}
          >
            View Guide
          </Button>
          {cfg.nextStatus && (
            <Button
              variant="primary"
              size="sm"
              onClick={() => advanceApplicationStatus(application.id)}
            >
              Mark {cfg.nextStatus}
            </Button>
          )}
        </div>

        <Button
          variant="danger"
          size="sm"
          aria-label={`Remove ${application.serviceTitle}`}
          onClick={() => deleteApplication(application.id)}
        >
          <Icon name="trash" size={14} />
        </Button>
      </div>
    </Card>
  );
}
