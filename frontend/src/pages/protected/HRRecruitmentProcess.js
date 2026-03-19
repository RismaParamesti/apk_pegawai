import React from 'react';
import { Link } from 'react-router-dom';

export default function HRRecruitmentProcess() {
  return (
    <div className="p-4">
      <h2 className="text-xl font-bold mb-4">Proses Rekrutmen Kandidat</h2>
      <ul className="list-disc ml-6 mb-4">
        <li>Screening dokumen lamaran</li>
        <li>Menjadwalkan wawancara</li>
        <li>Memberikan penilaian/feedback</li>
        <li>Mengubah status pelamar (lolos/tidak)</li>
      </ul>
      <div className="mb-4">
        <Link to="/protected/HRJobOpenings" className="text-blue-600 underline">Kelola Lowongan Pekerjaan</Link>
      </div>
      {/* TODO: Tampilkan daftar pelamar, status, aksi proses */}
      <div className="bg-yellow-50 p-4 rounded border border-yellow-200">
        <b>Catatan:</b> Fitur detail proses rekrutmen (screening, jadwal wawancara, penilaian, ubah status) akan diintegrasikan di sini.
      </div>
    </div>
  );
}
