import React, { useMemo, useState } from 'react';
import { useApp } from '../context/AppContext';
import { Button } from '../components/common/Button';
import { SearchInput } from '../components/common/SearchInput';
import { EmptyState } from '../components/common/EmptyState';
import { Icon } from '../components/common/Icon';
import { ApplicationCard } from '../components/tracker/ApplicationCard';
import { NewApplicationModal } from '../components/tracker/NewApplicationModal';

const STATUS_TABS = ['All', 'Action Required', 'Under Review', 'Draft', 'Approved'];

export function TrackerPage() {
  const { applications } = useApp();
  const [statusFilter, setStatusFilter] = useState('All');
  const [search, setSearch] = useState('');
  const [modalOpen, setModalOpen] = useState(false);

  const filtered = useMemo(() => {
    const q = search.trim().toLowerCase();
    return applications.filter((app) => {
      if (statusFilter !== 'All' && app.status !== statusFilter) return false;
      if (!q) return true;
      return (
        app.serviceTitle.toLowerCase().includes(q) ||
        app.refNumber.toLowerCase().includes(q) ||
        app.department.toLowerCase().includes(q)
      );
    });
  }, [applications, statusFilter, search]);

  return (
    <div className="animate-fade-in">
      <div className="page-header page-header--row">
        <div>
          <h1 className="page-title">My Applications Tracker</h1>
          <p className="page-desc">
            Track submission progress, reference IDs, and upcoming actions across all your government filings.
          </p>
        </div>
        <Button variant="primary" onClick={() => setModalOpen(true)}>
          <Icon name="plus" size={16} />
          Add Application
        </Button>
      </div>

      <div className="services-toolbar">
        <SearchInput
          value={search}
          onChange={setSearch}
          placeholder="Search by service name, department, or reference ID..."
        />

        <div className="filter-pills" role="tablist" aria-label="Filter applications by status">
          {STATUS_TABS.map((status) => {
            const count =
              status === 'All'
                ? applications.length
                : applications.filter((a) => a.status === status).length;
            return (
              <button
                key={status}
                type="button"
                role="tab"
                aria-selected={statusFilter === status}
                className={`filter-pill ${statusFilter === status ? 'filter-pill--active' : ''}`}
                onClick={() => setStatusFilter(status)}
              >
                <span>{status}</span>
                <span style={{ opacity: 0.75 }}>({count})</span>
              </button>
            );
          })}
        </div>
      </div>

      {filtered.length > 0 ? (
        <div className="applications-grid">
          {filtered.map((app) => (
            <ApplicationCard key={app.id} application={app} />
          ))}
        </div>
      ) : (
        <EmptyState
          icon="clipboard"
          title="No applications in this view"
          description="Try switching the status filter or add a new government service application to start tracking."
          action={
            <Button variant="primary" onClick={() => setModalOpen(true)}>
              <Icon name="plus" size={16} />
              Add Application
            </Button>
          }
        />
      )}

      <NewApplicationModal isOpen={modalOpen} onClose={() => setModalOpen(false)} />
    </div>
  );
}
