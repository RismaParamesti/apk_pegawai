import React, { useEffect } from "react";
import { useDispatch } from "react-redux";
import { setPageTitle } from "../features/common/headerSlice";
import TitleCard from "../components/Cards/TitleCard";

export default function CandidateDashboardHome() {
  const dispatch = useDispatch();

  useEffect(() => {
    dispatch(setPageTitle({ title: "Beranda" }));
  }, [dispatch]);

  return (
    <div>
      {/* STATISTIK */}
      <div className="grid grid-cols-1 md:grid-cols-4 gap-4">
        <TitleCard title="Total Permohonan" topMargin="mt-0">
          <div className="text-3xl font-bold">5</div>
        </TitleCard>

        <TitleCard title="Sedang Diproses" topMargin="mt-0">
          <div className="text-3xl font-bold">2 posisi</div>
        </TitleCard>

        <TitleCard title="Diterima" topMargin="mt-0">
          <div className="text-3xl font-bold text-success">1 posisi</div>
        </TitleCard>

        <TitleCard title="Ditolak" topMargin="mt-0">
          <div className="text-3xl font-bold text-error">2 posisi</div>
        </TitleCard>
      </div>

      {/* GRID UTAMA */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6 mt-6">
        {/* STATUS PERMOHONAN */}
        <div className="lg:col-span-2">
          <TitleCard title="Status Permohonan Terbaru">
            <div className="overflow-x-auto">
              <table className="table w-full">
                <thead>
                  <tr>
                    <th>Posisi</th>
                    <th>Instansi/Perusahaan</th>
                    <th>Status</th>
                  </tr>
                </thead>

                <tbody>
                  <tr>
                    <td>HR Staff</td>
                    <td>Otak Kanan HQ</td>
                    <td>
                      <span className="badge badge-warning">Dalam Proses</span>
                    </td>
                  </tr>

                  <tr>
                    <td>Admin Project</td>
                    <td>Otak Kanan Surabaya</td>
                    <td>
                      <span className="badge badge-success">Diterima</span>
                    </td>
                  </tr>

                  <tr>
                    <td>Digital Marketing</td>
                    <td>Otak Kanan Surabaya</td>
                    <td>
                      <span className="badge badge-error">Ditolak</span>
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>
          </TitleCard>

          <TitleCard title="Cek Data Diri & Dokumen">
            <p className="opacity-70 text-sm">
              Periksa profil kandidat dan dokumen yang sudah diunggah.
            </p>
          </TitleCard>
        </div>

        {/* GRAFIK */}
        <div>
          <TitleCard title="Grafik Progres Permohonan">
            <div className="flex justify-center gap-4 py-6">
              <div className="radial-progress" style={{ "--value": 20 }}>
                20%
              </div>

              <div className="radial-progress" style={{ "--value": 40 }}>
                40%
              </div>

              <div className="radial-progress" style={{ "--value": 40 }}>
                40%
              </div>
            </div>
          </TitleCard>

          <TitleCard title="Timeline Proses Rekrutmen">
            <ul className="timeline timeline-vertical">
              <li>
                <div className="timeline-start">Kirim Lamaran</div>
                <div className="timeline-middle">●</div>
              </li>

              <li>
                <div className="timeline-start">Screening</div>
                <div className="timeline-middle">●</div>
              </li>

              <li>
                <div className="timeline-start">Interview</div>
                <div className="timeline-middle">●</div>
              </li>

              <li>
                <div className="timeline-start">Diterima / Ditolak</div>
                <div className="timeline-middle">●</div>
              </li>
            </ul>
          </TitleCard>
        </div>
      </div>
    </div>
  );
}
