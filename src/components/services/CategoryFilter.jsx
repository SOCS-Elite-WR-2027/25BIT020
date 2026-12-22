import React from 'react';
import { CATEGORIES } from '../../data/categoriesData';
import { Icon } from '../common/Icon';

export function CategoryFilter({ selected, onSelect }) {
  return (
    <div className="filter-pills" role="tablist" aria-label="Filter services by category">
      {CATEGORIES.map((category) => {
        const active = selected === category.id;
        return (
          <button
            key={category.id}
            type="button"
            role="tab"
            aria-selected={active}
            className={`filter-pill ${active ? 'filter-pill--active' : ''}`}
            onClick={() => onSelect(category.id)}
          >
            <Icon name={category.icon} size={14} />
            <span>{category.label}</span>
          </button>
        );
      })}
    </div>
  );
}
