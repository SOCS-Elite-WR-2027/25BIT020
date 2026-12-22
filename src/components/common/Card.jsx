import React from 'react';

export function Card({ children, interactive = false, compact = false, className = '', ...rest }) {
  const classes = [
    'card',
    interactive ? 'card--interactive' : '',
    compact ? 'card--compact' : '',
    className,
  ]
    .filter(Boolean)
    .join(' ');

  return (
    <div className={classes} {...rest}>
      {children}
    </div>
  );
}
