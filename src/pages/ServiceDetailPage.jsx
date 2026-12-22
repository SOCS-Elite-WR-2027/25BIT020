import React, { useState } from 'react';
import { useApp } from '../context/AppContext';
import { getCategoryById } from '../data/categoriesData';
import { Badge } from '../components/common/Badge';
import { Button } from '../components/common/Button';
import { Card } from '../components/common/Card';
import { Icon } from '../components/common/Icon';
import { ProgressBar } from '../components/common/ProgressBar';
import { ServiceStepGuide } from '../components/services/ServiceStepGuide';
import { NewApplicationModal } from '../components/tracker/NewApplicationModal';

export function ServiceDetailPage() {
  const {
    activeService,
    navigate,
    bookmarks,
    toggleBookmark,
    checkedDocs,
    toggleDocument,
  } = useApp();
  const [modalOpen, setModalOpen] = useState(false);

  const service = activeService;
  const category = getCategoryById(service.category);
  const isSaved = bookmarks.includes(service.id);

  const readyDocs = service.requiredDocuments.filter((doc) => checkedDocs[doc.id]).length;
  const docsPct = Math.round((readyDocs / service.requiredDocuments.length) * 100);

  return (
    <div className="animate-fade-in">
      <div style={{ marginBottom: '16px' }}>
        <Button variant="ghost" size="sm" onClick={() => navigate('services')}>
          <Icon name="arrowLeft" size={16} />
          Back to Services
        </Button>
      </div>

      <section className="detail-hero">
        <div className="detail-hero__top">
          <div style={{ display: 'flex', flexWrap: 'wrap', gap: '8px' }}>
            <Badge variant={service.onlineAvailable ? 'success' : 'warning'}>
              {service.onlineAvailable ? 'Online Available' : 'In-person step required'}
            </Badge>
            <Badge variant="info">{category.label}</Badge>
          </div>
          <div style={{ display: 'flex', flexWrap: 'wrap', gap: '8px' }}>
            <Button variant="light" size="sm" onClick={() => toggleBookmark(service.id)}>
              <Icon name="bookmark" size={15} fill={isSaved ? 'currentColor' : 'none'} />
              {isSaved ? 'Saved' : 'Save Guide'}
            </Button>
            <Button variant="primary" size="sm" onClick={() => setModalOpen(true)}>
              <Icon name="plus" size={15} />
              Track Application
            </Button>
          </div>
        </div>

        <h1 className="detail-hero__title">{service.title}</h1>
        <p className="detail-hero__summary">{service.summary}</p>

        <div className="detail-meta-strip">
          <div className="detail-meta-box">
            <div className="detail-meta-box__label">Department</div>
            <div className="detail-meta-box__value">{service.department}</div>
          </div>
          <div className="detail-meta-box">
            <div className="detail-meta-box__label">Processing Time</div>
            <div className="detail-meta-box__value">{service.processingTime}</div>
          </div>
          <div className="detail-meta-box">
            <div className="detail-meta-box__label">Estimated Fee</div>
            <div className="detail-meta-box__value">{service.fee}</div>
          </div>
          <div className="detail-meta-box">
            <div className="detail-meta-box__label">Helpline</div>
            <div className="detail-meta-box__value">{service.helpline}</div>
          </div>
        </div>
      </section>

      <div className="detail-grid">
        <div style={{ display: 'flex', flexDirection: 'column', gap: '24px' }}>
          <Card>
            <ServiceStepGuide service={service} />
          </Card>

          {service.faqs?.length > 0 && (
            <Card>
              <h2 className="section-title" style={{ marginBottom: '12px' }}>
                Common Questions
              </h2>
              <div style={{ display: 'flex', flexDirection: 'column', gap: '12px' }}>
                {service.faqs.map((faq, idx) => (
                  <div
                    key={idx}
                    style={{
                      paddingBottom: idx < service.faqs.length - 1 ? '12px' : 0,
                      borderBottom: idx < service.faqs.length - 1 ? '1px solid var(--color-border)' : 'none',
                    }}
                  >
                    <h3 style={{ fontSize: '0.95rem', fontWeight: 700, marginBottom: '4px' }}>
                      {faq.q}
                    </h3>
                    <p className="text-secondary" style={{ fontSize: '0.875rem' }}>
                      {faq.a}
                    </p>
                  </div>
                ))}
              </div>
            </Card>
          )}
        </div>

        <div style={{ display: 'flex', flexDirection: 'column', gap: '24px' }}>
          <Card>
            <div className="section-header" style={{ marginBottom: '10px' }}>
              <div>
                <h2 className="section-title">Required Documents</h2>
                <p className="section-subtitle">
                  {readyDocs} of {service.requiredDocuments.length} ready
                </p>
              </div>
              <Badge variant={docsPct === 100 ? 'success' : 'primary'}>{docsPct}%</Badge>
            </div>
            <div style={{ marginBottom: '14px' }}>
              <ProgressBar value={docsPct} variant={docsPct === 100 ? 'success' : 'primary'} small />
            </div>

            <div className="checklist-items">
              {service.requiredDocuments.map((doc) => {
                const done = Boolean(checkedDocs[doc.id]);
                return (
                  <button
                    key={doc.id}
                    type="button"
                    className={`checklist-item ${done ? 'checklist-item--done' : ''}`}
                    onClick={() => toggleDocument(doc.id)}
                    aria-pressed={done}
                  >
                    <span className="checklist-box">
                      {done && <Icon name="check" size={14} strokeWidth={3} />}
                    </span>
                    <div>
                      <div className="checklist-item__text">{doc.name}</div>
                      {doc.note && <div className="checklist-item__note">{doc.note}</div>}
                    </div>
                  </button>
                );
              })}
            </div>
          </Card>

          <Card>
            <h2 className="section-title" style={{ marginBottom: '12px' }}>
              Eligibility Criteria
            </h2>
            <ul style={{ display: 'flex', flexDirection: 'column', gap: '10px' }}>
              {service.eligibility.map((item, idx) => (
                <li
                  key={idx}
                  style={{
                    display: 'flex',
                    alignItems: 'flex-start',
                    gap: '10px',
                    fontSize: '0.875rem',
                    color: 'var(--color-text-secondary)',
                  }}
                >
                  <span style={{ color: 'var(--color-success)', marginTop: '2px', flexShrink: 0 }}>
                    <Icon name="checkCircle" size={16} />
                  </span>
                  <span>{item}</span>
                </li>
              ))}
            </ul>
          </Card>

          <Card compact style={{ background: 'var(--color-primary-soft)', borderColor: 'var(--color-primary-border)' }}>
            <div style={{ display: 'flex', alignItems: 'center', gap: '8px', marginBottom: '6px' }}>
              <Icon name="globe" size={16} />
              <strong style={{ fontSize: '0.875rem', color: 'var(--color-navy-900)' }}>
                Official Portal Reference
              </strong>
            </div>
            <p className="text-secondary" style={{ fontSize: '0.8rem', marginBottom: '10px' }}>
              Reference domain: <strong>{service.portalLabel}</strong> (demo guide — always confirm your local official `.gov` portal before submitting sensitive info).
            </p>
            <Button variant="primary" size="sm" fullWidth onClick={() => setModalOpen(true)}>
              Start Tracking This Service
            </Button>
          </Card>
        </div>
      </div>

      <NewApplicationModal
        isOpen={modalOpen}
        onClose={() => setModalOpen(false)}
        defaultServiceId={service.id}
      />
    </div>
  );
}
