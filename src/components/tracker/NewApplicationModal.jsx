import React, { useState, useEffect } from 'react';
import { useApp } from '../../context/AppContext';
import { SERVICES } from '../../data/servicesData';
import { Modal } from '../common/Modal';
import { Button } from '../common/Button';

export function NewApplicationModal({ isOpen, onClose, defaultServiceId }) {
  const { addApplication } = useApp();
  const [serviceId, setServiceId] = useState(defaultServiceId || SERVICES[0].id);
  const [applicantName, setApplicantName] = useState('Maya Sharma');
  const [refNumber, setRefNumber] = useState('');
  const [notes, setNotes] = useState('');

  useEffect(() => {
    if (defaultServiceId) setServiceId(defaultServiceId);
  }, [defaultServiceId]);

  const handleSubmit = (e) => {
    e.preventDefault();
    addApplication({ serviceId, applicantName, refNumber, notes });
    setRefNumber('');
    setNotes('');
    onClose();
  };

  return (
    <Modal isOpen={isOpen} onClose={onClose} title="Track New Application">
      <form onSubmit={handleSubmit}>
        <div className="form-group">
          <label htmlFor="app-service" className="form-label">
            Government Service
          </label>
          <select
            id="app-service"
            className="form-control"
            value={serviceId}
            onChange={(e) => setServiceId(e.target.value)}
            required
          >
            {SERVICES.map((s) => (
              <option key={s.id} value={s.id}>
                {s.title}
              </option>
            ))}
          </select>
        </div>

        <div className="form-group">
          <label htmlFor="app-name" className="form-label">
            Applicant Name
          </label>
          <input
            id="app-name"
            type="text"
            className="form-control"
            value={applicantName}
            onChange={(e) => setApplicantName(e.target.value)}
            placeholder="Full legal name"
            required
          />
        </div>

        <div className="form-group">
          <label htmlFor="app-ref" className="form-label">
            Reference Number (optional)
          </label>
          <input
            id="app-ref"
            type="text"
            className="form-control"
            value={refNumber}
            onChange={(e) => setRefNumber(e.target.value)}
            placeholder="Auto-generated if left blank"
          />
        </div>

        <div className="form-group">
          <label htmlFor="app-notes" className="form-label">
            Next Action / Reminder
          </label>
          <textarea
            id="app-notes"
            rows="3"
            className="form-control"
            value={notes}
            onChange={(e) => setNotes(e.target.value)}
            placeholder="e.g., Book biometric appointment after scanning address proof"
          />
        </div>

        <div style={{ display: 'flex', justifyContent: 'flex-end', gap: '10px', marginTop: '20px' }}>
          <Button variant="secondary" onClick={onClose}>
            Cancel
          </Button>
          <Button type="submit" variant="primary">
            Add to Tracker
          </Button>
        </div>
      </form>
    </Modal>
  );
}
