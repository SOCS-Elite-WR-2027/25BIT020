import React from 'react';
import { useApp } from '../../context/AppContext';
import { Badge } from '../common/Badge';
import { ProgressBar } from '../common/ProgressBar';
import { Icon } from '../common/Icon';

export function ServiceStepGuide({ service }) {
  const { completedSteps, toggleStep } = useApp();

  const doneCount = service.stepByStep.filter(
    (step) => completedSteps[`${service.id}:${step.id}`]
  ).length;
  const pct = Math.round((doneCount / service.stepByStep.length) * 100);

  return (
    <div>
      <div className="section-header" style={{ marginBottom: '10px' }}>
        <div>
          <h2 className="section-title">Step-by-Step Guide</h2>
          <p className="section-subtitle">
            Tap any step number to track your progress ({doneCount}/{service.stepByStep.length} completed)
          </p>
        </div>
        <Badge variant={pct === 100 ? 'success' : 'primary'}>{pct}%</Badge>
      </div>

      <div style={{ marginBottom: '16px' }}>
        <ProgressBar value={pct} variant={pct === 100 ? 'success' : 'primary'} label="Guide completion progress" />
      </div>

      <div className="steps-list">
        {service.stepByStep.map((step, index) => {
          const isDone = Boolean(completedSteps[`${service.id}:${step.id}`]);
          return (
            <div key={step.id} className={`step-card ${isDone ? 'step-card--done' : ''}`}>
              <button
                type="button"
                className="step-number"
                onClick={() => toggleStep(service.id, step.id)}
                aria-label={isDone ? `Mark step ${index + 1} incomplete` : `Mark step ${index + 1} complete`}
                aria-pressed={isDone}
              >
                {isDone ? <Icon name="check" size={16} strokeWidth={2.5} /> : index + 1}
              </button>

              <div className="step-body">
                <div className="step-header">
                  <h3 className="step-title">{step.title}</h3>
                  <Badge variant="neutral">
                    <Icon name="clock" size={12} />
                    {step.duration}
                  </Badge>
                </div>
                <p className="step-desc">{step.description}</p>
                {step.tip && (
                  <div className="step-tip">
                    <Icon name="sparkles" size={14} />
                    <span>
                      <strong>Tip:</strong> {step.tip}
                    </span>
                  </div>
                )}
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
}
