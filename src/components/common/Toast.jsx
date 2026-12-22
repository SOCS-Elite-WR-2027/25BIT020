import React from 'react';
import { useApp } from '../../context/AppContext';
import { Icon } from './Icon';

export function ToastContainer() {
  const { toasts } = useApp();
  if (!toasts.length) return null;

  return (
    <div className="toast-container" aria-live="polite" aria-atomic="true">
      {toasts.map((toast) => (
        <div
          key={toast.id}
          className={`toast ${toast.variant !== 'default' ? `toast--${toast.variant}` : ''}`}
          role="status"
        >
          <Icon
            name={toast.variant === 'success' ? 'checkCircle' : 'info'}
            size={18}
          />
          <span>{toast.message}</span>
        </div>
      ))}
    </div>
  );
}
