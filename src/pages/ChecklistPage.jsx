import React from 'react';
import { useApp } from '../context/AppContext';
import { MASTER_DOCUMENTS } from '../data/applicationsData';
import { SERVICES } from '../data/servicesData';
import { Card } from '../components/common/Card';
import { Badge } from '../components/common/Badge';
import { Button } from '../components/common/Button';
import { ProgressBar } from '../components/common/ProgressBar';
import { Icon } from '../components/common/Icon';

export function ChecklistPage() {
  const { checkedDocs, toggleDocument, bookmarks, navigate } = useApp();

  const readyMasterCount = MASTER_DOCUMENTS.filter((d) => checkedDocs[d.id]).length;
  const masterPct = Math.round((readyMasterCount / MASTER_DOCUMENTS.length) * 100);

  const trackedGuides = SERVICES.filter((s) => bookmarks.includes(s.id));

  return (
    <div className="animate-fade-in">
      <div className="page-header">
        <h1 className="page-title">Document Readiness Checklist</h1>
        <p className="page-desc">
          Tick off the documents you already have scanned or ready. Your progress syncs automatically across every service guide.
        </p>
      </div>

      <Card style={{ marginBottom: '24px' }}>
        <div className="section-header" style={{ marginBottom: '10px' }}>
          <div>
            <h2 className="section-title">Master Citizen Vault</h2>
            <p className="section-subtitle">
              {readyMasterCount} of {MASTER_DOCUMENTS.length} core documents prepared
            </p>
          </div>
          <Badge variant={masterPct === 100 ? 'success' : 'primary'}>{masterPct}% Ready</Badge>
        </div>
        <div style={{ marginBottom: '18px' }}>
          <ProgressBar
            value={masterPct}
            variant={masterPct === 100 ? 'success' : 'primary'}
            label="Master document readiness"
          />
        </div>

        <div className="checklist-items">
          {MASTER_DOCUMENTS.map((doc) => {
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
                <div style={{ flex: 1 }}>
                  <div
                    style={{
                      display: 'flex',
                      flexWrap: 'wrap',
                      alignItems: 'center',
                      justifyContent: 'space-between',
                      gap: '6px',
                    }}
                  >
                    <span className="checklist-item__text">{doc.name}</span>
                    <Badge variant="neutral">{doc.category}</Badge>
                  </div>
                  <div className="checklist-item__note">{doc.hint}</div>
                </div>
              </button>
            );
          })}
        </div>
      </Card>

      <section>
        <div className="section-header">
          <div>
            <h2 className="section-title">Readiness by Saved Guide</h2>
            <p className="section-subtitle">
              See which bookmarked services you are ready to submit right now
            </p>
          </div>
          <Button variant="ghost" size="sm" onClick={() => navigate('services')}>
            Browse guides
          </Button>
        </div>

        {trackedGuides.length > 0 ? (
          <div className="readiness-grid">
            {trackedGuides.map((service) => {
              const ready = service.requiredDocuments.filter((d) => checkedDocs[d.id]).length;
              const pct = Math.round((ready / service.requiredDocuments.length) * 100);
              return (
                <Card key={service.id} interactive onClick={() => navigate('service-detail', { serviceId: service.id })}>
                  <div className="section-header" style={{ marginBottom: '8px' }}>
                    <h3 style={{ fontSize: '1rem', fontWeight: 700, color: 'var(--color-navy-900)' }}>
                      {service.title}
                    </h3>
                    <Badge variant={pct === 100 ? 'success' : 'info'}>
                      {ready}/{service.requiredDocuments.length}
                    </Badge>
                  </div>
                  <ProgressBar value={pct} variant={pct === 100 ? 'success' : 'primary'} small />
                  <p className="text-muted" style={{ fontSize: '0.78rem', marginTop: '10px' }}>
                    {pct === 100
                      ? 'All required documents checked off and ready to submit.'
                      : `Missing ${service.requiredDocuments.length - ready} document${
                          service.requiredDocuments.length - ready === 1 ? '' : 's'
                        }. Tap to review checklist.`}
                  </p>
                </Card>
              );
            })}
          </div>
        ) : (
          <Card>
            <p className="text-secondary" style={{ fontSize: '0.875rem' }}>
              Bookmark any service guide to monitor its exact document readiness here.
            </p>
          </Card>
        )}
      </section>
    </div>
  );
}
