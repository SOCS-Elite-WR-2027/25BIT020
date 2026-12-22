import React from 'react';
import { Icon } from './Icon';

export function SearchInput({
  value,
  onChange,
  onSubmit,
  placeholder = 'Search services, documents, or guides...',
  large = false,
  ariaLabel = 'Search government services',
}) {
  const handleKeyDown = (e) => {
    if (e.key === 'Enter' && onSubmit) {
      onSubmit(value);
    }
  };

  return (
    <div className={`search-field ${large ? 'search-field--lg' : ''}`}>
      <span className="search-field__icon">
        <Icon name="search" size={18} />
      </span>
      <input
        type="search"
        value={value}
        onChange={(e) => onChange(e.target.value)}
        onKeyDown={handleKeyDown}
        placeholder={placeholder}
        aria-label={ariaLabel}
        className="search-field__input"
      />
      {value && (
        <button
          type="button"
          className="search-field__clear"
          onClick={() => onChange('')}
          aria-label="Clear search"
        >
          <Icon name="x" size={14} />
        </button>
      )}
    </div>
  );
}
