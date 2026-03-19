import React, { useEffect, useState } from 'react'
import { useDispatch } from 'react-redux'
import { setPageTitle } from '../features/common/headerSlice'
import TitleCard from '../components/Cards/TitleCard'
import { NotificationManager } from 'react-notifications'
import axios from 'axios'

export default function CandidateInterviewPage() {
  const dispatch = useDispatch()
  const [loading, setLoading] = useState(false)
  const [apps, setApps] = useState([])

  useEffect(() => {
    dispatch(setPageTitle({ title: 'Wawancara' }))
    fetchApplicationsAndInterviews()
  }, [dispatch])

  const fetchApplicationsAndInterviews = async () => {
    try {
      setLoading(true)
      // API should return applications WITH their interviews
      const response = await axios.get('/api/candidates/applications')
      if (response.data.applications) {
        // Filter only applications that have interviews
        const withInterviews = response.data.applications.filter(app => app.interview)
        setApps(withInterviews)
      }
    } catch (error) {
      console.error('Failed to fetch interviews:', error)
      NotificationManager.error('Gagal memuat data wawancara', 'Gagal', 3000)
    } finally {
      setLoading(false)
    }
  }

  const getStatusBadge = (status) => {
    const statusMap = {
      'pending': 'badge badge-warning',
      'passed': 'badge badge-success',
      'failed': 'badge badge-error',
      'no_show': 'badge badge-ghost',
    }
    const statusLabelMap = {
      'pending': 'Menunggu',
      'passed': 'Lulus',
      'failed': 'Tidak Lulus',
      'no_show': 'Tidak Hadir',
    }
    return { class: statusMap[status] || 'badge', label: statusLabelMap[status] || status }
  }

  const getInterviewTypeBadge = (type) => {
    const typeMap = {
      'phone': 'badge badge-info',
      'video': 'badge badge-primary',
      'onsite': 'badge badge-accent',
      'technical': 'badge badge-secondary',
      'hr': 'badge badge-warning',
      'final': 'badge badge-success',
    }
    const typeLabelMap = {
      'phone': 'Telepon',
      'video': 'Video Call',
      'onsite': 'Tatap Muka',
      'technical': 'Technical',
      'hr': 'HR',
      'final': 'Final',
    }
    return { class: typeMap[type] || 'badge', label: typeLabelMap[type] || type }
  }

  const handleOpenLink = (link) => {
    if (link) {
      window.open(link, '_blank')
    }
  }

  const formatDateTime = (dateString) => {
    if (!dateString) return '-'
    const date = new Date(dateString)
    return date.toLocaleDateString('id-ID', {
      weekday: 'long',
      year: 'numeric',
      month: 'long',
      day: 'numeric',
      hour: '2-digit',
      minute: '2-digit'
    })
  }

  // Filter hanya aplikasi yang memiliki interview
  const appsWithInterview = apps.filter(app => app.scheduled_date)

  if (loading) {
    return (
      <div className="flex justify-center items-center h-96">
        <span className="loading loading-spinner loading-lg"></span>
      </div>
    )
  }

  return (
    <>
      <TitleCard title="Jadwal Wawancara" subtitle={`Total ${appsWithInterview.length} wawancara`}>

        {appsWithInterview.length === 0 ? (
          <div className="alert alert-info">
            <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" className="stroke-current shrink-0 w-6 h-6"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
            <div>
              <h3 className="font-bold">Belum Ada Jadwal Wawancara</h3>
              <div className="text-xs">
                Anda belum memiliki jadwal wawancara. Silakan ajukan lamaran pekerjaan terlebih dahulu atau tunggu pihak HR menghubungi Anda.
              </div>
            </div>
          </div>
        ) : (
          <div className="space-y-4">
            {appsWithInterview.map((app, idx) => (
              <div key={idx} className="card bg-base-200 shadow-md">
                <div className="card-body">
                  {/* Header */}
                  <div className="flex justify-between items-start gap-4 flex-wrap">
                    <div>
                      <h3 className="card-title text-lg">{app.job_title}</h3>
                      <p className="text-sm text-gray-600">{app.position_name} • {app.location}</p>
                    </div>
                    <div className="flex gap-2 flex-wrap justify-end">
                      <div className={getInterviewTypeBadge(app.interview_type).class}>
                        {getInterviewTypeBadge(app.interview_type).label}
                      </div>
                      <div className={getStatusBadge(app.interview_result).class}>
                        {getStatusBadge(app.interview_result).label}
                      </div>
                    </div>
                  </div>

                  <div className="divider my-2"></div>

                  {/* Interview Details */}
                  <div className="grid md:grid-cols-2 gap-4">

                    <div>
                      <p className="text-xs text-gray-600 font-semibold">Tanggal & Waktu</p>
                      <p className="font-semibold">{formatDateTime(app.scheduled_date)}</p>
                      {app.duration_minutes && (
                        <p className="text-sm text-gray-600">Durasi: {app.duration_minutes} menit</p>
                      )}
                    </div>

                    {app.interview_type === 'video' && app.meeting_link && (
                      <div>
                        <p className="text-xs text-gray-600 font-semibold">Link Wawancara</p>
                        <button
                          className="btn btn-sm btn-primary"
                          onClick={() => handleOpenLink(app.meeting_link)}
                        >
                          Buka Link
                        </button>
                      </div>
                    )}

                    {(app.interview_type === 'onsite' || app.interview_type === 'onsite') && app.interview_location && (
                      <div>
                        <p className="text-xs text-gray-600 font-semibold">Lokasi</p>
                        <p className="font-semibold">{app.interview_location}</p>
                      </div>
                    )}

                  </div>

                  {/* Interview Status */}
                  <div className="mt-4 p-3 bg-base-100 rounded-lg">
                    <p className="text-xs text-gray-600 font-semibold mb-2">Status Wawancara</p>
                    <div className="flex items-center gap-2">
                      {app.interview_status === 'scheduled' && (
                        <>
                          <span className="loading loading-spinner loading-sm"></span>
                          <span>Terjadwal</span>
                        </>
                      )}
                      {app.interview_status === 'completed' && (
                        <>
                          <svg className="w-5 h-5 text-success" fill="currentColor" viewBox="0 0 20 20"><path fillRule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clipRule="evenodd"></path></svg>
                          <span>Selesai</span>

                        </>
                      )}
                      {app.interview_status === 'cancelled' && (
                        <>
                          <svg className="w-5 h-5 text-error" fill="currentColor" viewBox="0 0 20 20"><path fillRule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clipRule="evenodd"></path></svg>
                          <span>Dibatalkan</span>
                        </>
                      )}
                      {app.interview_status === 'rescheduled' && (
                        <>
                          <svg className="w-5 h-5 text-warning" fill="currentColor" viewBox="0 0 20 20"><path d="M10 18a8 8 0 100-16 8 8 0 000 16zM7 9a1 1 0 100-2 1 1 0 000 2zm6 0a1 1 0 100-2 1 1 0 000 2z"></path></svg>
                          <span>Dijadwalkan Ulang</span>
                        </>
                      )}
                    </div>
                  </div>

                  {/* Interview Result */}
                  {app.interview_status === 'completed' && app.interview_result !== 'pending' && (
                    <div className="mt-4 p-3 bg-base-100 rounded-lg">
                      <p className="text-xs text-gray-600 font-semibold mb-2">Hasil Wawancara</p>
                      {app.interview_result === 'passed' && (
                        <div className="alert alert-success py-2">
                          <span>Selamat! Anda lolos tahap wawancara ini.</span>
                        </div>
                      )}
                      {app.interview_result === 'failed' && (
                        <div className="alert alert-error py-2">
                          <span>Mohon maaf, Anda tidak lolos tahap wawancara ini.</span>
                        </div>
                      )}
                      {app.interview_result === 'no_show' && (
                        <div className="alert alert-warning py-2">
                          <span>Anda tidak hadir pada jadwal wawancara yang telah ditentukan.</span>
                        </div>
                      )}
                      {app.rating && (
                        <div className="mt-2">
                          <p className="text-sm">Rating: {app.rating}/5</p>
                          <div className="rating rating-sm mt-1">
                            {[1, 2, 3, 4, 5].map((i) => (
                              <input
                                key={i}
                                type="radio"
                                name={`rating-${app.id}`}
                                className="mask mask-star-2 bg-orange-400"
                                checked={parseInt(app.rating) === i}
                                disabled
                              />
                            ))}
                          </div>
                        </div>
                      )}
                    </div>
                  )}

                  {/* Interview Notes */}
                  {app.interviewer_notes && (
                    <div className="mt-4 p-3 bg-base-100 rounded-lg">
                      <p className="text-xs text-gray-600 font-semibold mb-2">Catatan Pewawancara</p>
                      <p className="text-sm">{app.interviewer_notes}</p>
                    </div>
                  )}

                  {/* Lamaran Status */}
                  <div className="mt-4 pt-4 border-t border-base-300 text-xs text-gray-600">
                    <span className="font-semibold">Status Lamaran:</span>
                    <span className="ml-2 badge badge-outline">{app.status}</span>
                    <p className="mt-1">Diajukan: {new Date(app.submitted_at).toLocaleDateString('id-ID')}</p>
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
