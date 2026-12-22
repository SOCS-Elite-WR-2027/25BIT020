import React, { useState } from 'react';
import { HELPLINES, GENERAL_FAQS } from '../data/applicationsData';
import { Card } from '../components/common/Card';
import { Badge } from '../components/common/Badge';
import { SearchInput } from '../components/common/SearchInput';
import { Icon } from '../components/common/Icon';

export function HelpPage() {
  const [faqSearch, setFaqSearch] = useState('');
  const [openIndex, setOpenIndex] = useState(0);

  const filteredFaqs = GENERAL_FAQS.filter((item) => {
    const q = faqSearch.trim().toLowerCase();
    if (!q) return true;
    return item.q.toLowerCase().includes(q) || item.a.toLowerCase().includes(q);
  });

  return (
    <div className="animate-fade-in">
      <div className="page-header">
        <h1 className="page-title">Help &amp; Citizen Support</h1>
        <p className="page-desc">
          Find department helplines, portal preparation tips, and answers to frequently asked questions.
        </p>
      </div>

      <section style={{ marginBottom: '28px' }}>
        <h2 className="section-title" style={{ marginBottom: '12px' }}>
          Official Helpline Directory
        </h2>
        <div className="helplines-grid">
          {HELPLINES.map((line) => (
            <Card key={line.id} className="helpline-card">
              <span
                className="helpline-icon"
                style={{ backgroundColor: line.bg, color: line.color }}
              >
                <Icon name={line.icon} size={20} />
              </span>
              <div style={{ minWidth: 0 }}>
                <h3 style={{ fontSize: '1rem', fontWeight: 700, color: 'var(--color-navy-900)' }}>
                  {line.name}
                </h3>
                <div
                  style={{
                    fontFamily: 'var(--font-display)',
                    fontSize: '1.15rem',
                    fontWeight: 800,
                    color: line.color,
                    margin: '4px 0',
                  }}
                >
                  {line.number}
                </div>
                <Badge variant="neutral">{line.hours}</Badge>
                <p className="text-secondary" style={{ fontSize: '0.82rem', marginTop: '8px' }}>
                  {line.description}
                </p>
              </div>
            </Card>
          ))}
        </div>
      </section>

      <section>
        <div className="section-header" style={{ marginBottom: '12px' }}>
          <h2 className="section-title">Frequently Asked Questions</h2>
        </div>

        <div style={{ marginBottom: '14px', maxWidth: '480px' }}>
          <SearchInput
            value={faqSearch}
            onChange={setFaqSearch}
            placeholder="Search help questions..."
            ariaLabel="Search help questions"
          />
        </div>

        <div className="accordion-list">
          {filteredFaqs.map((faq, idx) => {
            const isOpen = openIndex === idx;
            return (
              <div key={idx} className="accordion-item">
                <button
                  type="button"
                  className="accordion-trigger"
                  aria-expanded={isOpen}
                  onClick={() => setOpenIndex(isOpen ? -1 : idx)}
                >
                  <span>{faq.q}</span>
                  <span
                    style={{
                      transform: isOpen ? 'rotate(180deg)' : 'rotate(0deg)',
                      transition: 'transform 180ms ease',
                      flexShrink: 0,
                    }}
                  >
                    <Icon name="chevronDown" size={18} />
                  </span>
                </button>
                {isOpen && <div className="accordion-content">{faq.a}</div>}
              </div>
            );
          })}
          {filteredFaqs.length === 0 && (
            <Card>
              <p className="text-muted" style={{ fontSize: '0.875rem' }}>
                No FAQs match “{faqSearch}”. Try a simpler term or contact the Unified Citizen Helpline.
              </p>
            </Card>
          )}
        </div>
      </section>
    </div>
  );
}
