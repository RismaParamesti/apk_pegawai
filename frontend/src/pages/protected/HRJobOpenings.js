import React, { useEffect, useState } from "react";
import jobService, { hrApi } from "../../features/hr/api";
import TitleCard from "../../components/Cards/TitleCard";

const defaultJobOpening = {
  position_id: "",
  title: "",
  description: "",
  requirements: "",
  responsibilities: "",
  quota: 1,
  employment_type: "permanent",
  salary_range_min: "",
  salary_range_max: "",
  location: "",
  deadline: "",
  status: "open",
};

export default function HRJobOpenings() {
  const [jobOpenings, setJobOpenings] = useState([]);
  const [form, setForm] = useState(defaultJobOpening);
  const [positions, setPositions] = useState([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");
  const [showDetail, setShowDetail] = useState(false);
  const [detailData, setDetailData] = useState(null);
  const [editMode, setEditMode] = useState(false);
  const [editId, setEditId] = useState(null);

  useEffect(() => {
    fetchJobOpenings();
    fetchPositions();
  }, []);

  async function fetchJobOpenings() {
    setLoading(true);
    setError("");
    try {
      const data = await jobService.getJobOpenings();
      setJobOpenings(data);
    } catch (e) {
      setError(e.message);
    }
    setLoading(false);
  }

  async function fetchPositions() {
    try {
      const meta = await hrApi.getMeta();
      setPositions(meta.positions || []);
    } catch (e) {
      // abaikan error
    }
  }

  function handleChange(e) {
    const { name, value } = e.target;
    setForm((f) => ({ ...f, [name]: value }));
  }

  async function handleSubmit(e) {
    e.preventDefault();
    setLoading(true);
    setError("");
    try {
      if (editMode && editId) {
        // update
        await jobService.updateJobOpening(editId, form);
      } else {
        // create
        await jobService.createJobOpening(form);
      }
      setForm(defaultJobOpening);
      setEditMode(false);
      setEditId(null);
      fetchJobOpenings();
    } catch (e) {
      setError(e.message);
    }
    setLoading(false);
  }

  function handleView(id) {
    const data = jobOpenings.find((j) => j.id === id);
    setDetailData(data);
    setShowDetail(true);
  }

  function handleEdit(id) {
    const data = jobOpenings.find((j) => j.id === id);
    setForm({ ...data });
    setEditMode(true);
    setEditId(id);
    window.scrollTo({ top: 0, behavior: "smooth" });
  }

  function handleDelete(id) {
    // implementasi delete jika diperlukan
    alert("Fitur hapus belum diimplementasikan.");
  }

  function handleCloseDetail() {
    setShowDetail(false);
    setDetailData(null);
  }

  function handleCancelEdit() {
    setEditMode(false);
    setEditId(null);
    setForm(defaultJobOpening);
  }

  return (
    <>
      <TitleCard
        title={
          editMode ? "Edit Lowongan Pekerjaan" : "Input Lowongan Pekerjaan"
        }
        topMargin="mt-0"
      >
        <form
          onSubmit={handleSubmit}
          className="grid grid-cols-1 md:grid-cols-2 gap-4 mb-8"
        >
          <div>
            <label>Posisi</label>
            <select
              name="position_id"
              value={form.position_id}
              onChange={handleChange}
              required
              className="w-full border p-2"
            >
              <option value="">Pilih Posisi</option>
              {positions.map((pos) => (
                <option key={pos.id} value={pos.id}>
                  {pos.name}
                </option>
              ))}
            </select>
          </div>
          <div>
            <label>Judul</label>
            <input
              name="title"
              value={form.title}
              onChange={handleChange}
              required
              className="w-full border p-2"
            />
          </div>
          <div className="md:col-span-2">
            <label>Deskripsi</label>
            <textarea
              name="description"
              value={form.description}
              onChange={handleChange}
              className="w-full border p-2"
            />
          </div>
          <div className="md:col-span-2">
            <label>Persyaratan</label>
            <textarea
              name="requirements"
              value={form.requirements}
              onChange={handleChange}
              className="w-full border p-2"
            />
          </div>
          <div className="md:col-span-2">
            <label>Tanggung Jawab</label>
            <textarea
              name="responsibilities"
              value={form.responsibilities}
              onChange={handleChange}
              className="w-full border p-2"
            />
          </div>
          <div>
            <label>Kuota</label>
            <input
              type="number"
              name="quota"
              value={form.quota}
              onChange={handleChange}
              className="w-full border p-2"
            />
          </div>
          <div>
            <label>Jenis</label>
            <select
              name="employment_type"
              value={form.employment_type}
              onChange={handleChange}
              className="w-full border p-2"
            >
              <option value="permanent">Tetap</option>
              <option value="contract">Kontrak</option>
              <option value="intern">Magang</option>
            </select>
          </div>
          <div>
            <label>Gaji Minimum</label>
            <input
              type="number"
              name="salary_range_min"
              value={form.salary_range_min}
              onChange={handleChange}
              className="w-full border p-2"
            />
          </div>
          <div>
            <label>Gaji Maksimum</label>
            <input
              type="number"
              name="salary_range_max"
              value={form.salary_range_max}
              onChange={handleChange}
              className="w-full border p-2"
            />
          </div>
          <div>
            <label>Lokasi</label>
            <input
              name="location"
              value={form.location}
              onChange={handleChange}
              className="w-full border p-2"
            />
          </div>
          <div>
            <label>Deadline</label>
            <input
              type="date"
              name="deadline"
              value={form.deadline}
              onChange={handleChange}
              className="w-full border p-2"
            />
          </div>
          <div>
            <label>Status</label>
            <select
              name="status"
              value={form.status}
              onChange={handleChange}
              className="w-full border p-2"
            >
              <option value="open">Buka</option>
              <option value="closed">Tutup</option>
              <option value="draft">Draft</option>
            </select>
          </div>
          <div className="md:col-span-2 flex gap-2">
            <button
              type="submit"
              className="bg-blue-600 text-white px-4 py-2 rounded"
              disabled={loading}
            >
              {editMode ? "Update" : "Simpan"}
            </button>
            {editMode && (
              <button
                type="button"
                className="bg-gray-400 text-white px-4 py-2 rounded"
                onClick={handleCancelEdit}
                disabled={loading}
              >
                Batal
              </button>
            )}
          </div>
          {error && <div className="text-red-600 md:col-span-2">{error}</div>}
        </form>
      </TitleCard>

      {/* Modal Detail */}
      {showDetail && detailData && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/40 p-4">
          <div className="bg-white rounded-xl shadow-xl w-full max-w-3xl max-h-[90vh] overflow-y-auto relative">
            {/* HEADER */}
            <div className="border-b px-6 py-4 flex justify-between items-center">
              <h2 className="text-xl font-bold">Detail Lowongan</h2>

              <button
                className="text-gray-400 hover:text-gray-700 text-xl"
                onClick={handleCloseDetail}
              >
                &times;
              </button>
            </div>

            <div className="p-6 space-y-6">
              {/* INFORMASI UTAMA */}
              <div>
                <h3 className="font-semibold text-gray-700 mb-3">
                  Informasi Pekerjaan
                </h3>

                <div className="grid grid-cols-1 md:grid-cols-2 gap-4 text-sm">
                  <div>
                    <p className="text-gray-500">Judul</p>
                    <p className="font-semibold">{detailData.title}</p>
                  </div>

                  <div>
                    <p className="text-gray-500">Posisi</p>
                    <p className="font-semibold">
                      {positions.find((p) => p.id === detailData.position_id)
                        ?.name || "-"}
                    </p>
                  </div>

                  <div>
                    <p className="text-gray-500">Kuota</p>
                    <p className="font-semibold">{detailData.quota}</p>
                  </div>

                  <div>
                    <p className="text-gray-500">Jenis</p>
                    <p className="font-semibold capitalize">
                      {detailData.employment_type}
                    </p>
                  </div>

                  <div>
                    <p className="text-gray-500">Lokasi</p>
                    <p className="font-semibold">{detailData.location}</p>
                  </div>

                  <div>
                    <p className="text-gray-500">Deadline</p>
                    <p className="font-semibold">
                      {detailData.deadline
                        ? new Date(detailData.deadline).toLocaleDateString(
                            "id-ID",
                          )
                        : "-"}
                    </p>
                  </div>

                  <div>
                    <p className="text-gray-500">Gaji</p>
                    <p className="font-semibold">
                      {detailData.salary_range_min &&
                      detailData.salary_range_max
                        ? `Rp ${parseInt(
                            detailData.salary_range_min,
                          ).toLocaleString("id-ID")} - Rp ${parseInt(
                            detailData.salary_range_max,
                          ).toLocaleString("id-ID")}`
                        : "Dirahasiakan"}
                    </p>
                  </div>

                  <div>
                    <p className="text-gray-500">Status</p>
                    <span
                      className={`badge ${
                        detailData.status === "open"
                          ? "badge-success"
                          : detailData.status === "closed"
                            ? "badge-error"
                            : "badge-warning"
                      }`}
                    >
                      {detailData.status}
                    </span>
                  </div>
                </div>
              </div>

              {/* DESKRIPSI */}
              <div>
                <h3 className="font-semibold text-gray-700 mb-2">
                  Deskripsi Pekerjaan
                </h3>

                <p className="text-sm text-gray-700 leading-relaxed whitespace-pre-line">
                  {detailData.description || "-"}
                </p>
              </div>

              {/* PERSYARATAN */}
              <div>
                <h3 className="font-semibold text-gray-700 mb-2">
                  Persyaratan
                </h3>

                <p className="text-sm text-gray-700 leading-relaxed whitespace-pre-line">
                  {detailData.requirements || "-"}
                </p>
              </div>

              {/* TANGGUNG JAWAB */}
              <div>
                <h3 className="font-semibold text-gray-700 mb-2">
                  Tanggung Jawab
                </h3>

                <p className="text-sm text-gray-700 leading-relaxed whitespace-pre-line">
                  {detailData.responsibilities || "-"}
                </p>
              </div>
            </div>
          </div>
        </div>
      )}

      <TitleCard title="Daftar Lowongan Pekerjaan" topMargin="mt-4">
        {loading ? (
          <div className="text-center py-6">Loading...</div>
        ) : (
          <div className="overflow-x-auto">
            <table className="table w-full">
              <thead className="bg-gray-100 text-gray-700">
                <tr>
                  <th>Judul</th>
                  <th>Posisi</th>
                  <th>Kuota</th>
                  <th>Gaji</th>
                  <th>Deadline</th>
                  <th>Status</th>
                  <th className="text-center">Aksi</th>
                </tr>
              </thead>

              <tbody>
                {jobOpenings.map((j) => (
                  <tr key={j.id} className="hover">
                    <td className="font-semibold">{j.title}</td>

                    <td>
                      {positions.find((p) => p.id === j.position_id)?.name ||
                        "-"}
                    </td>

                    <td>{j.quota}</td>

                    <td>
                      {j.salary_range_min && j.salary_range_max
                        ? `Rp ${parseInt(j.salary_range_min).toLocaleString("id-ID")} - Rp ${parseInt(j.salary_range_max).toLocaleString("id-ID")}`
                        : "Dirahasiakan"}
                    </td>

                    <td>
                      {j.deadline
                        ? new Date(j.deadline).toLocaleDateString("id-ID")
                        : "-"}
                    </td>

                    <td>
                      <span
                        className={`badge ${
                          j.status === "open"
                            ? "badge-success"
                            : j.status === "closed"
                              ? "badge-error"
                              : "badge-warning"
                        }`}
                      >
                        {j.status}
                      </span>
                    </td>

                    <td className="text-center">
                      <div className="flex items-center justify-center gap-2">
                        <button
                          className="btn btn-xs btn-info text-white"
                          type="button"
                          onClick={() => handleView(j.id)}
                        >
                          View
                        </button>

                        <button
                          className="btn btn-xs btn-warning"
                          type="button"
                          onClick={() => handleEdit(j.id)}
                        >
                          Edit
                        </button>

                        <button
                          className="btn btn-xs btn-error text-white"
                          type="button"
                          onClick={() => handleDelete(j.id)}
                        >
                          Delete
                        </button>
                      </div>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}
      </TitleCard>
    </>
  );
}
