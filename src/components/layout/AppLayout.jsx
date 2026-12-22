import React from 'react';
import { Header } from './Header';
import { Sidebar } from './Sidebar';
import { BottomNav } from './BottomNav';
import { ToastContainer } from '../common/Toast';

export function AppLayout({ children }) {
  return (
    <div className="app-shell">
      <div className="app-body">
        <Sidebar />
        <div className="app-main">
          <Header />
          <main className="app-content animate-fade-in">{children}</main>
          <footer className="app-footer">
            <div className="app-footer-inner">
              <span>© 2026 CivicGuide — Digital Government Services Guide &amp; Dashboard</span>
              <span>Demo guide portal · All checklist data is stored locally in your browser.</span>
            </div>
          </footer>
        </div>
      </div>
      <BottomNav />
      <ToastContainer />
    </div>
  );
}
