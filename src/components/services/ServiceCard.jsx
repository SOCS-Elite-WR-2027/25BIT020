import React from 'react';
import { useApp } from '../../context/AppContext';
import { getCategoryById } from '../../data/categoriesData';
import { Card } from '../common/Card';
import { Badge } from '../common/Badge';
import { Button } from '../common/Button';
import { Icon } from '../common/Icon';

export function ServiceCard({ service }) {
  const { bookmarks, toggleBookmark, navigate } = useApp();
  const isSaved = bookmarks.includes(service.id);
  const category = getCategoryById(service.category);

  return (
    <Card className="service-card" interactive onClick={() => navigate('service-detail', { serviceId: service.id })}>
      <div className="service-card__top">
        <span
          className="service-card__icon"
          style={{ backgroundColor: category.bg, color: category.color }}
        >
          <Icon name={category.icon} size={22} />
        </span>

        <button
          type="button"
          className={`service-card__bookmark ${isSaved ? 'service-card__bookmark--active' : ''}`}
          aria-label={isSaved ? `Remove ${service.title} from saved guides` : `Save ${service.title}`}
          onClick={(e) => {
            e.stopPropagation();
            toggleBookmark(service.id);
          }}
        >
          <Icon name="bookmark" size={16} fill={isSaved ? 'currentColor' : 'none'} />
        </button>
      </div>

      <div>
        <div style={{ display: 'flex', flexWrap: 'wrap', gap: '6px', marginBottom: '8px' }}>
          <Badge variant={service.onlineAvailable ? 'success' : 'warning'}>
            {service.onlineAvailable ? 'Online Available' : 'In-person step'}
          </Badge>
          <Badge variant="neutral">{category.label}</Badge>
        </div>
        <h3 className="service-card__title">{service.title}</h3>
        <div className="service-card__dept">{service.department}</div>
        <p className="service-card__summary">{service.summary}</p>
      </div>

      <div className="service-card__meta">
        <div className="meta-item">
          <span className="meta-label">Processing time</span>
          <span className="meta-value">{service.processingTime}</span>
        </div>
        <div className="meta-item">
          <span className="meta-label">Typical fee</span>
          <span className="meta-value truncate">{service.fee}</span>
        </div>
      </div>

      <div className="service-card__footer">
        <span className="text-muted" style={{ fontSize: '0.75rem' }}>
          {service.requiredDocuments.length} docs · {service.stepByStep.length} steps
        </span>
        <Button
          variant="primary"
          size="sm"
          onClick={(e) => {
            e.stopPropagation();
            navigate('service-detail', { serviceId: service.id });
          }}
        >
          Open Guide
          <Icon name="arrowRight" size={14} />
        </Button>
      </div>
    </Card>
  );
}
