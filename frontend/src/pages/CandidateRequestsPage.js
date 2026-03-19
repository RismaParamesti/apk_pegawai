import React, { useEffect, useState } from 'react'
import { useDispatch } from 'react-redux'
import { useNavigate } from 'react-router-dom'
import { setPageTitle } from '../features/common/headerSlice'
import TitleCard from '../components/Cards/TitleCard'
import { NotificationManager } from 'react-notifications'
import axios from 'axios'

export default function CandidateRequestsPage() {
  const dispatch = useDispatch()
  const navigate = useNavigate()
  const [loading, setLoading] = useState(false)
  const [applications, setApplications] = useState([])
  const [filteredApplications, setFilteredApplications] = useState([])
  const [selectedStatus, setSelectedStatus] = useState('all')
  const [withdrawingId, setWithdrawingId] = useState(null)

  useEffect(() => {
    dispatch(setPageTitle({ title: 'Permohonan Saya' }))
    fetchApplications()
  }, [dispatch])

  const fetchApplications = async () => {
    try {
      setLoading(true)
      const response = await axios.get('/api/candidates/applications')
      if (response.data.applications) {
        setApplications(response.data.applications)
        setFilteredApplications(response.data.applications)
      }
    } catch (error) {
      console.error('Failed to fetch applications:', error)
      NotificationManager.error('Gagal memuat permohonan', 'Gagal', 3000)
    } finally {
      setLoading(false)
    }
  }

  const handleFilterStatus = (status) => {
    setSelectedStatus(status)
    if (status === 'all') {
      setFilteredApplications(applications)
    } else {
      setFilteredApplications(applications.filter(app => app.status === status))
    }
  }

  const handleWithdraw = async (applicationId) => {
    if (!window.confirm('Yakin ingin membatalkan lamaran ini? Tindakan ini tidak dapat dibatalkan.')) {
      return
    }

    try {
      setWithdrawingId(applicationId)
      await axios.put(`/api/candidates/applications/${applicationId}/withdraw`)
      NotificationManager.success('Lamaran berhasil dibatalkan', 'Sukses', 3000)
      fetchApplications()
    } catch (error) {
      console.error('Failed to withdraw application:', error)
      NotificationManager.error(
        error.response?.data?.message || 'Gagal membatalkan lamaran',
        'Gagal',
        3000
      )
    } finally {
      setWithdrawingId(null)
    }
  }

  const getStatusBadge = (status) => {
    const statusMap = {
      'submitted': { class: 'badge badge-info', label: 'Terkirim' },
      'reviewing': { class: 'badge badge-warning', label: 'Sedang Diulas' },
      'shortlisted': { class: 'badge badge-success', label: 'Shortlist' },
      'interview_scheduled': { class: 'badge badge-primary', label: 'Jadwal Wawancara' },
      'interviewed': { class: 'badge badge-secondary', label: 'Sudah Diwawancara' },
      'accepted': { class: 'badge badge-success', label: 'Diterima' },
      'rejected': { class: 'badge badge-error', label: 'Ditolak' },
      'withdrawn': { class: 'badge badge-ghost', label: 'Dibatalkan' },
    }
    return statusMap[status] || { class: 'badge', label: status }
  }

  const formatDate = (dateString) => {
    return new Date(dateString).toLocaleDateString('id-ID', {
      year: 'numeric',
      month: 'long',
      day: 'numeric',
    })
  }

  const getEmploymentTypeBadge = (type) => {
    const typeMap = {
      'permanent': 'Tetap',
      'contract': 'Kontrak',
      'intern': 'Magang',
    }
    return typeMap[type] || type
  }

  const statusOptions = [
    { value: 'all', label: 'Semua Permohonan' },
    { value: 'submitted', label: 'Terkirim' },
    { value: 'reviewing', label: 'Sedang Diulas' },
    { value: 'shortlisted', label: 'Shortlist' },
    { value: 'interview_scheduled', label: 'Jadwal Wawancara' },
    { value: 'interviewed', label: 'Sudah Diwawancara' },
    { value: 'accepted', label: 'Diterima' },
    { value: 'rejected', label: 'Ditolak' },
    { value: 'withdrawn', label: 'Dibatalkan' },
  ]

  if (loading) {
    return (
      <div className="flex justify-center items-center h-96">
        <span className="loading loading-spinner loading-lg"></span>
      </div>
    )
  }

  return (
    <>
      <TitleCard 
        title="Permohonan Saya" 
        subtitle={`Total ${applications.length} permohonan lamaran`}
      >

        {/* Filter Status */}
        <div className="mb-6 flex flex-wrap gap-2">
          {statusOptions.map((status) => (
            <button
              key={status.value}
              className={`btn btn-sm ${
                selectedStatus === status.value
                  ? 'btn-primary'
                  : 'btn-outline'
              }`}
              onClick={() => handleFilterStatus(status.value)}
            >
              {status.label}
            </button>
          ))}
        </div>

        {/* Applications List */}
        {filteredApplications.length === 0 ? (
          <div className="alert alert-info">
            <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" className="stroke-current shrink-0 w-6 h-6"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
            <div>
              <h3 className="font-bold">Tidak Ada Permohonan</h3>
              <div className="text-xs">
                {selectedStatus === 'all' 
                  ? 'Anda belum mengajukan lamaran. Mulai ajukan lamaran sekarang.'
                  : `Tidak ada permohonan dengan status "${getStatusBadge(selectedStatus).label}"`
                }
              </div>
            </div>
          </div>
        ) : (
          <div className="space-y-4">
            {filteredApplications.map((app) => (
              <div key={app.id} className="card bg-base-200 shadow-md hover:shadow-lg transition">
                <div className="card-body">

                  {/* Header */}
                  <div className="flex justify-between items-start gap-4 flex-wrap">
                    <div className="flex-1">
                      <h3 className="card-title text-lg">{app.job_title}</h3>
                      <p className="text-sm text-gray-600">
                        {app.position_name} • {app.employment_type && getEmploymentTypeBadge(app.employment_type)} • {app.location}
                      </p>
                    </div>
                    <div className={`${getStatusBadge(app.status).class}`}>
                      {getStatusBadge(app.status).label}
                    </div>
                  </div>

                  <div className="divider my-2"></div>

                  {/* Details Grid */}
                  <div className="grid md:grid-cols-3 gap-4 text-sm">
                    <div>
                      <p className="text-xs text-gray-600 font-semibold">Departemen</p>
                      <p>{app.department_name}</p>
                    </div>
                    <div>
                      <p className="text-xs text-gray-600 font-semibold">Level Posisi</p>
                      <p>{app.level}</p>
                    </div>
                    <div>
                      <p className="text-xs text-gray-600 font-semibold">Diajukan</p>
                      <p>{formatDate(app.submitted_at)}</p>
                    </div>
                  </div>

                  {/* Timeline */}
                  <div className="mt-4 space-y-2 text-sm">
                    {app.reviewed_at && (
                      <div className="flex items-center gap-2">
                        <svg className="w-4 h-4 text-success" fill="currentColor" viewBox="0 0 20 20"><path fillRule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clipRule="evenodd"></path></svg>
                        <span>Diulas pada {formatDate(app.reviewed_at)}</span>
                      </div>
                    )}
                    {app.scheduled_date && (
                      <div className="flex items-center gap-2">
                        <svg className="w-4 h-4 text-info" fill="currentColor" viewBox="0 0 20 20"><path d="M5.5 13a3.5 3.5 0 01-.369-6.98 4 4 0 117.753-1.3A4.5 4.5 0 1113.5 13H11V9.413l1.293 1.293a1 1 0 001.414-1.414l-3-3a1 1 0 00-1.414 0l-3 3a1 1 0 001.414 1.414L9 9.414V13H5.5z"></path></svg>
                        <span>Wawancara dijadwalkan pada {formatDate(app.scheduled_date)}</span>
                      </div>
                    )}
                  </div>

                  {/* Admin Notes */}
                  {app.admin_notes && (
                    <div className="mt-4 p-3 bg-base-100 rounded-lg">
                      <p className="text-xs text-gray-600 font-semibold mb-1">Catatan Admin</p>
                      <p className="text-sm">{app.admin_notes}</p>
                    </div>
                  )}

                  {/* Actions */}
                  <div className="mt-4 card-actions justify-between flex-wrap">
                    <button
                      className="btn btn-sm btn-outline"
                      onClick={() => navigate(`/candidate/applications/${app.id}`)}
                    >
                      Lihat Detail
                    </button>

                    {['submitted', 'reviewing', 'shortlisted'].includes(app.status) && (
                      <button
                        className={`btn btn-sm btn-error btn-outline ${
                          withdrawingId === app.id ? 'loading' : ''
                        }`}
                        onClick={() => handleWithdraw(app.id)}
                        disabled={withdrawingId === app.id}
                      >
                        {withdrawingId === app.id ? 'Membatalkan...' : 'Batalkan Lamaran'}
                      </button>
                    )}

                    {app.status === 'interview_scheduled' && app.scheduled_date && (
                      <button
                        className="btn btn-sm btn-primary"
                        onClick={() => navigate('/candidate/interview')}
                      >
                        Lihat Jadwal Wawancara
                      </button>
                    )}

                    {['accepted', 'rejected'].includes(app.status) && (
                      <span className="text-xs text-gray-600">
                        {app.status === 'accepted' ? '✓ Lamaran Diterima' : '✗ Lamaran Ditolak'}
                      </span>
                    )}
                  </div>

                </div>
              </div>
            ))}
          </div>
        )}

      </TitleCard>
    </>
  )
}
