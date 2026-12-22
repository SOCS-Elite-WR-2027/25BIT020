import React, { useMemo, useState } from 'react';
import { useApp } from '../context/AppContext';
import { SERVICES } from '../data/servicesData';
import { SearchInput } from '../components/common/SearchInput';
import { Button } from '../components/common/Button';
import { EmptyState } from '../components/common/EmptyState';
import { CategoryFilter } from '../components/services/CategoryFilter';
import { ServiceCard } from '../components/services/ServiceCard';

export function ServicesPage() {
  const { globalSearch, setGlobalSearch, selectedCategory, setSelectedCategory, bookmarks } = useApp();
  const [onlineOnly, setOnlineOnly] = useState(false);
  const [savedOnly, setSavedOnly] = useState(false);
  const [sortBy, setSortBy] = useState('popular');

  const filtered = useMemo(() => {
    const q = globalSearch.trim().toLowerCase();
    let list = SERVICES.filter((service) => {
      if (selectedCategory !== 'all' && service.category !== selectedCategory) return false;
      if (onlineOnly && !service.onlineAvailable) return false;
      if (savedOnly && !bookmarks.includes(service.id)) return false;
      if (!q) return true;
      return (
        service.title.toLowerCase().includes(q) ||
        service.department.toLowerCase().includes(q) ||
        service.summary.toLowerCase().includes(q) ||
        service.requiredDocuments.some((d) => d.name.toLowerCase().includes(q))
      );
    });

    if (sortBy === 'popular') {
      list = [...list].sort((a, b) => b.popularity - a.popularity);
    } else if (sortBy === 'name') {
      list = [...list].sort((a, b) => a.title.localeCompare(b.title));
    } else if (sortBy === 'steps') {
      list = [...list].sort((a, b) => a.stepByStep.length - b.stepByStep.length);
    }
    return list;
  }, [globalSearch, selectedCategory, onlineOnly, savedOnly, sortBy, bookmarks]);

  const resetFilters = () => {
    setGlobalSearch('');
    setSelectedCategory('all');
    setOnlineOnly(false);
    setSavedOnly(false);
  };

  return (
    <div className="animate-fade-in">
      <div className="page-header">
        <h1 className="page-title">Government Services Guide</h1>
        <p className="page-desc">
          Find clear requirements, fees, processing timelines, and interactive step-by-step instructions across every civic department.
        </p>
      </div>

      <div className="services-toolbar">
        <SearchInput
          large
          value={globalSearch}
          onChange={setGlobalSearch}
          placeholder="Search by service name, department, or document..."
        />

        <CategoryFilter selected={selectedCategory} onSelect={setSelectedCategory} />

        <div className="services-toolbar-row">
          <div className="toolbar-controls">
            <Button
              variant={onlineOnly ? 'primary' : 'secondary'}
              size="sm"
              onClick={() => setOnlineOnly((v) => !v)}
            >
              Online Only
            </Button>
            <Button
              variant={savedOnly ? 'primary' : 'secondary'}
              size="sm"
              onClick={() => setSavedOnly((v) => !v)}
            >
              Saved ({bookmarks.length})
            </Button>
          </div>

          <div className="toolbar-controls">
            <span className="text-muted" style={{ fontSize: '0.8rem' }}>
              {filtered.length} service{filtered.length === 1 ? '' : 's'}
            </span>
            <label htmlFor="sort-services" className="sr-only">
              Sort services
            </label>
            <select
              id="sort-services"
              className="form-control"
              style={{ width: 'auto', padding: '6px 10px', fontSize: '0.8rem' }}
              value={sortBy}
              onChange={(e) => setSortBy(e.target.value)}
            >
              <option value="popular">Most popular</option>
              <option value="name">Alphabetical (A–Z)</option>
              <option value="steps">Fewest steps</option>
            </select>
          </div>
        </div>
      </div>

      {filtered.length > 0 ? (
        <div className="services-grid">
          {filtered.map((service) => (
            <ServiceCard key={service.id} service={service} />
          ))}
        </div>
      ) : (
        <EmptyState
          icon="search"
          title="No matching services found"
          description="Try clearing a filter or searching with broader keywords like passport, license, tax, or health."
          action={
            <Button variant="primary" onClick={resetFilters}>
              Reset all filters
            </Button>
          }
        />
      )}
    </div>
  );
}
