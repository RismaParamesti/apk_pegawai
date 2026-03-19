import React, { useEffect, useState } from 'react';
import api from '../lib/api';

export default function CandidateApplicationStatusPage() {
  const [applications, setApplications] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    api.get('/applications/my')
      .then(res => setApplications(res.data))
      .catch(() => setApplications([]))
      .finally(() => setLoading(false));
  }, []);

  return (
    <div className="container mx-auto py-8 max-w-2xl">
      <h1 className="text-2xl font-bold mb-6 text-primary">Status Lamaran Saya</h1>
      {loading ? (
        <div>Loading...</div>
      ) : applications.length === 0 ? (
        <div>Belum ada lamaran yang diajukan.</div>
      ) : (
        <div className="space-y-4">
          {applications.map(app => (
            <div key={app.id} className="p-4 border rounded bg-white shadow">
              <div className="font-semibold text-lg text-primary mb-1">{app.jobTitle}</div>
              <div>Status: <span className="font-bold text-secondary">{app.status}</span></div>
              {app.interviewSchedule && (
                <div className="mt-2">
                  <div>Jadwal Wawancara: <span className="font-semibold">{app.interviewSchedule}</span></div>
                  {app.interviewLink && (
                    <a href={app.interviewLink} target="_blank" rel="noopener noreferrer" className="btn btn-info mt-2">Gabung Wawancara Online</a>
                  )}
                </div>
              )}
              {app.hrNote && (
                <div className="mt-2 text-sm text-gray-600">Catatan HR: {app.hrNote}</div>
              )}
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
