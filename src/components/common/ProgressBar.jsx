import React from 'react';

export function ProgressBar({ value = 0, variant = 'primary', small = false, label }) {
  const clamped = Math.max(0, Math.min(100, Math.round(value)));
  const fillClass =
    variant === 'primary' ? 'progress__fill' : `progress__fill progress__fill--${variant}`;

  return (
    <div
      className={`progress ${small ? 'progress--sm' : ''}`}
      role="progressbar"
      aria-valuenow={clamped}
      aria-valuemin={0}
      aria-valuemax={100}
      aria-label={label || `${clamped}% complete`}
    >
      <div className={fillClass} style={{ width: `${clamped}%` }} />
    </div>
  );
}
