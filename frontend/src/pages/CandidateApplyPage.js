import { useEffect, useState } from "react"
import { useDispatch } from "react-redux"
import { useLocation, useNavigate } from "react-router-dom"
import { setPageTitle } from "../features/common/headerSlice"
import TitleCard from "../components/Cards/TitleCard"
import { NotificationManager } from 'react-notifications'
import axios from "axios"


function CandidateApplyPage() {

  const dispatch = useDispatch()
  const location = useLocation()
  const navigate = useNavigate()

  const jobFromPage = location.state?.job || null
  const comeFromJobListing = !!jobFromPage

  // State
  const [loading, setLoading] = useState(true)
  const [submitting, setSubmitting] = useState(false)
  const [currentStep, setCurrentStep] = useState(0)
  const [allSteps, setAllSteps] = useState([])
  const [jobOpenings, setJobOpenings] = useState([])
  const [selectedJob, setSelectedJob] = useState(jobFromPage || null)
  // State untuk filter lowongan
  const [jobFilter, setJobFilter] = useState("")

  // Form state - sesuai dengan candidates table
  const [candidateData, setCandidateData] = useState(() => {
    const saved = localStorage.getItem('candidateApplyData')
    if (saved) {
      try {
        return JSON.parse(saved)
      } catch (e) {
        console.log('Failed to parse saved candidate data')
      }
    }
    return {
      name: "",
      email: "",
      phone: "",
      gender: "",
      birth_place: "",
      date_of_birth: "",
      marital_status: "",
      nationality: "Indonesian",
      address: "",
      nik: "",
      npwp: "",
      education_level: "",
      university: "",
      major: "",
      graduation_year: "",
      linkedin: "",
      portfolio: "",
      expected_salary: "",
    }
  })

  // Form state - sesuai dengan applications table
  const [applicationData, setApplicationData] = useState(() => {
    const saved = localStorage.getItem('applicationApplyData')
    if (saved) {
      try {
        return JSON.parse(saved)
      } catch (e) {
        console.log('Failed to parse saved application data')
      }
    }
    return {
      job_opening_id: jobFromPage?.id || "",
      cover_letter: "",
    }
  })

  // File uploads - sesuai dengan applications table
  const [files, setFiles] = useState({
    cv_file: null,
    ktp_file: null,
    photo_file: null,
    ijazah_file: null,
    transcript_file: null,
    certificate_file: null,
    experience_letter_file: null,
    reference_letter_file: null,
    skck_file: null,
    portfolio_file: null,
    github_link: null,
    design_link: null,
    youtube_link: null,
    marketing_portfolio_link: null,
    campaign_link: null,
  })

  const [fileNames, setFileNames] = useState({
    cv_file: "",
    ktp_file: "",
    photo_file: "",
    ijazah_file: "",
    transcript_file: "",
    certificate_file: "",
    experience_letter_file: "",
    reference_letter_file: "",
    skck_file: "",
    portfolio_file: "",
    github_link: "",
    design_link: "",
    youtube_link: "",
    marketing_portfolio_link: "",
    campaign_link: "",
  })

  // Required documents state
  const [requiredDocuments, setRequiredDocuments] = useState([])
  const [optionalDocuments, setOptionalDocuments] = useState([])

  // ========== AUTO-SAVE TO LOCALSTORAGE ==========
  useEffect(() => {
    localStorage.setItem('candidateApplyData', JSON.stringify(candidateData))
  }, [candidateData])

  useEffect(() => {
    localStorage.setItem('applicationApplyData', JSON.stringify(applicationData))
  }, [applicationData])

  useEffect(() => {
    localStorage.setItem('fileNamesApplyData', JSON.stringify(fileNames))
  }, [fileNames])

  // ========== INITIALIZATION (Hanya sekali pada mount) ==========
  useEffect(() => {
    dispatch(setPageTitle({ title: "Ajukan Lamaran Pekerjaan" }))
    
    // Check localStorage untuk data in-progress
    const savedCandidateData = localStorage.getItem('candidateApplyData')
    let candidateDataFromDB = null
    let dbDataIsComplete = false
    
    const initializeApplication = async () => {
      try {
        setLoading(true)

        // SELALU fetch dari API untuk cek apakah data ada di database
        try {
          const profileRes = await axios.get('/api/candidates/profile')
          candidateDataFromDB = profileRes.data.candidate
          
          // Check apakah data di DB sudah lengkap
          if (candidateDataFromDB) {
            dbDataIsComplete = !!(
              candidateDataFromDB.name &&
              candidateDataFromDB.email &&
              candidateDataFromDB.phone &&
              candidateDataFromDB.birth_place &&
              candidateDataFromDB.date_of_birth &&
              candidateDataFromDB.nik &&
              candidateDataFromDB.address
            )
          }
        } catch (error) {
          // 404 = data tidak ada di database, OK lanjut
          if (error.response?.status !== 404) {
            throw error
          }
        }

        // Priority: localStorage > database > empty
        // Jika ada data in-progress di localStorage, gunakan itu
        // Jika tidak, gunakan data dari database
        if (savedCandidateData && !dbDataIsComplete) {
          // Ada data in-progress tapi DB belum lengkap, gunakan localStorage
          // Tidak perlu diset ulang karena sudah di-init dari useState
        } else if (candidateDataFromDB && dbDataIsComplete) {
          // DB punya data lengkap, gunakan ini dan overwrite localStorage
          setCandidateData({
            name: candidateDataFromDB.name || "",
            email: candidateDataFromDB.email || "",
            phone: candidateDataFromDB.phone || "",
            gender: candidateDataFromDB.gender || "",
            birth_place: candidateDataFromDB.birth_place || "",
            date_of_birth: candidateDataFromDB.date_of_birth ? candidateDataFromDB.date_of_birth.split('T')[0] : "",
            marital_status: candidateDataFromDB.marital_status || "",
            nationality: candidateDataFromDB.nationality || "Indonesian",
            address: candidateDataFromDB.address || "",
            nik: candidateDataFromDB.nik || "",
            npwp: candidateDataFromDB.npwp || "",
            education_level: candidateDataFromDB.education_level || "",
            university: candidateDataFromDB.university || "",
            major: candidateDataFromDB.major || "",
            graduation_year: candidateDataFromDB.graduation_year || "",
            linkedin: candidateDataFromDB.linkedin || "",
            portfolio: candidateDataFromDB.portfolio || "",
            expected_salary: candidateDataFromDB.expected_salary || "",
          })
        }

        // Fetch job openings
        const jobsRes = await axios.get('/api/job-openings', {
          params: { status: 'open' }
        })
        if (jobsRes.data.jobs) {
          setJobOpenings(jobsRes.data.jobs)
        }

        // Tentukan alur berdasarkan dari mana user datang
        let steps
        let startStep

        if (comeFromJobListing) {
          // Dari halaman lowongan: Lowongan Terpilih → Isi Data Diri → Upload Dokumen → Review → Submit
          // (Lowongan sudah dipilih, langsung review lowongan ini)
          steps = ["Lowongan Terpilih", "Isi Data Diri", "Upload Dokumen", "Review", "Submit"]
          startStep = 0
        } else {
          // Dari menu Ajukan Lamaran: Isi Data Diri → Pilih Lowongan → Upload Dokumen → Review → Submit
          steps = ["Isi Data Diri", "Pilih Lowongan", "Upload Dokumen", "Review", "Submit"]
          startStep = 0
        }

        setAllSteps(steps)
        setCurrentStep(startStep)

        // Load required documents jika job sudah dipilih dari awal
        if (jobFromPage?.id) {
          await loadRequiredDocuments(jobFromPage.id)
        }

      } catch (error) {
        console.error('Failed to initialize application:', error)
        NotificationManager.error('Gagal memuat data', 'Gagal', 3000)
      } finally {
        setLoading(false)
      }
    }
    
    initializeApplication()
  }, [dispatch, comeFromJobListing])

  // ========== FORM HANDLERS ==========
  const handleCandidateChange = (e) => {
    setCandidateData({
      ...candidateData,
      [e.target.name]: e.target.value
    })
  }

  const handleApplicationChange = (e) => {
    setApplicationData({
      ...applicationData,
      [e.target.name]: e.target.value
    })
  }

  const handleFileChange = (e) => {
    const { name, files: fileList } = e.target
    if (fileList.length > 0) {
      setFiles({
        ...files,
        [name]: fileList[0]
      })
      setFileNames({
        ...fileNames,
        [name]: fileList[0].name
      })
    }
  }

  const handleUrlFieldChange = (e) => {
    const { name, value } = e.target
    setFiles({
      ...files,
      [name]: value
    })
    setFileNames({
      ...fileNames,
      [name]: value
    })
  }

  // Fetch required documents ketika job dipilih
  const loadRequiredDocuments = async (jobId) => {
    try {
      const res = await axios.get(`/api/job-openings/${jobId}/documents`)
      if (res.data) {
        setRequiredDocuments(res.data.requiredDocuments || [])
        setOptionalDocuments(res.data.optionalDocuments || [])
      }
    } catch (error) {
      console.error('Failed to load required documents:', error)
      // Set default if fetch fails
      setRequiredDocuments([
        { fieldName: 'cv_file', label: 'CV / Resume', required: true },
        { fieldName: 'ijazah_file', label: 'Ijazah', required: true },
        { fieldName: 'ktp_file', label: 'KTP', required: true },
        { fieldName: 'photo_file', label: 'Foto Diri', required: true }
      ])
      setOptionalDocuments([])
    }
  }

  const handleNext = () => {
    if (currentStep < allSteps.length - 1) {
      setCurrentStep(currentStep + 1)
    }
  }

  const handlePrev = () => {
    if (currentStep > 0) {
      setCurrentStep(currentStep - 1)
    }
  }

  // ========== VALIDATION ==========
  const validateCurrentStep = () => {
    const stepName = allSteps[currentStep]

    if (stepName === "Lowongan Terpilih") {
      if (!applicationData.job_opening_id) {
        NotificationManager.error('Lowongan belum dipilih', 'Validasi Gagal', 3000)
        return false
      }
    } else if (stepName === "Isi Data Diri") {
      if (!candidateData.name || !candidateData.email || !candidateData.phone || !candidateData.birth_place || !candidateData.date_of_birth || !candidateData.nik || !candidateData.address) {
        NotificationManager.error('Mohon isi semua field wajib', 'Validasi Gagal', 3000)
        return false
      }
    } else if (stepName === "Pilih Lowongan") {
      if (!applicationData.job_opening_id) {
        NotificationManager.error('Mohon pilih lowongan pekerjaan', 'Validasi Gagal', 3000)
        return false
      }
    }

    return true
  }

  // ========== SAVE CANDIDATE DATA ==========
  const saveCandidateData = async () => {
    try {
      console.log('Saving candidate data:', candidateData)
      const response = await axios.put('/api/candidates/profile', candidateData)
      console.log('Data saved successfully:', response.data)
      NotificationManager.success('Data diri berhasil disimpan', 'Sukses', 2000)
    } catch (error) {
      console.error('Failed to save candidate data:', error)
      const errorMsg = error.response?.data?.message || error.message || 'Gagal menyimpan data diri'
      console.error('Error details:', {
        status: error.response?.status,
        message: error.response?.data?.message,
        data: error.response?.data
      })
      NotificationManager.error(errorMsg, 'Gagal', 3000)
      throw error
    }
  }

  // ========== SUBMIT APPLICATION ==========
  const handleSubmitApplication = async () => {
    if (!applicationData.job_opening_id) {
      NotificationManager.error('Lowongan belum dipilih', 'Gagal', 3000)
      return
    }

    // Validate required documents
    const missingRequiredDocs = [];
    if (requiredDocuments && requiredDocuments.length > 0) {
      requiredDocuments.forEach(doc => {
        if (!files[doc.fieldName] && !fileNames[doc.fieldName]) {
          missingRequiredDocs.push(doc.label);
        }
      });
    }

    if (missingRequiredDocs.length > 0) {
      NotificationManager.error(
        `Dokumen berikut masih diperlukan: ${missingRequiredDocs.join(', ')}`,
        'Dokumen Tidak Lengkap',
        4000
      );
      return;
    }

    try {
      setSubmitting(true)

      // Prepare FormData for file uploads
      const formData = new FormData()
      formData.append('job_opening_id', applicationData.job_opening_id)
      formData.append('cover_letter', applicationData.cover_letter || '')

      // Add files - semua field dokumen
      if (files.cv_file) formData.append('cv_file', files.cv_file)
      if (files.portfolio_file) formData.append('portfolio_file', files.portfolio_file)
      if (files.ijazah_file) formData.append('ijazah_file', files.ijazah_file)
      if (files.transcript_file) formData.append('transcript_file', files.transcript_file)
      if (files.certificate_file) formData.append('certificate_file', files.certificate_file)
      if (files.ktp_file) formData.append('ktp_file', files.ktp_file)
      if (files.photo_file) formData.append('photo_file', files.photo_file)
      if (files.github_repo) formData.append('github_repo', files.github_repo)
      if (files.design_portfolio_file) formData.append('design_portfolio_file', files.design_portfolio_file)
      if (files.youtube_video) formData.append('youtube_video', files.youtube_video)
      if (files.marketing_campaign_file) formData.append('marketing_campaign_file', files.marketing_campaign_file)

      await axios.post('/api/candidates/apply', formData, {
        headers: {
          'Content-Type': 'multipart/form-data'
        }
      })

      NotificationManager.success('Lamaran Anda berhasil diajukan!', 'Sukses', 3000)
      
      // Clear localStorage setelah submit berhasil
      localStorage.removeItem('candidateApplyData')
      localStorage.removeItem('applicationApplyData')
      localStorage.removeItem('fileNamesApplyData')
      
      setTimeout(() => {
        navigate('/candidate/requests')
      }, 2000)

    } catch (error) {
      console.error('Failed to submit application:', error)
      const errorMsg = error.response?.data?.message || 'Gagal mengajukan lamaran'
      
      // Display missing documents error jika ada
      if (error.response?.data?.missingDocuments) {
        const missingDocs = error.response.data.missingDocuments
          .map(d => d.label)
          .join(', ');
        NotificationManager.error(
          `Dokumen yang diperlukan: ${missingDocs}`,
          'Dokumen Tidak Lengkap',
          4000
        );
      } else {
        NotificationManager.error(errorMsg, 'Gagal', 3000);
      }
    } finally {
      setSubmitting(false)
    }
  }

  // ========== RENDER STEP CONTENT ==========
  const renderStepContent = () => {
    const stepName = allSteps[currentStep]

    if (stepName === "Lowongan Terpilih") {
      return (
        <div>
          <h2 className="text-2xl font-bold mb-4">Lowongan yang Anda Lamar</h2>
          <p className="text-gray-600 mb-6">Pastikan posisi ini sesuai dengan yang Anda inginkan</p>

          {selectedJob && (
            <div className="card bg-base-200">
              <div className="card-body">
                <h3 className="card-title text-lg mb-4">Pegawai {selectedJob.title || selectedJob.position_name}</h3>

                <div className="space-y-4">
                  <div>
                    <p className="text-xs text-gray-600 font-semibold">📍 Lokasi</p>
                    <p className="font-semibold text-base mt-1">{selectedJob.location}</p>
                  </div>

                  <div className="grid md:grid-cols-2 gap-4">
                    <div>
                      <p className="text-xs text-gray-600 font-semibold">💰 Gaji</p>
                      <p className="font-semibold mt-1">
                        {selectedJob.salary_range_min && selectedJob.salary_range_max
                          ? `Rp ${(selectedJob.salary_range_min / 1000000).toFixed(1)}M - Rp ${(selectedJob.salary_range_max / 1000000).toFixed(1)}M`
                          : "Gaji dirahasiakan"}
                      </p>
                    </div>
                    <div>
                      <p className="text-xs text-gray-600 font-semibold">👥 Kuota</p>
                      <p className="font-semibold mt-1">{selectedJob.quota || 1} orang</p>
                    </div>
                  </div>

                  <div>
                    <p className="text-xs text-gray-600 font-semibold">⏳ Deadline</p>
                    <p className="font-semibold text-warning mt-1">
                      {selectedJob.deadline
                        ? new Date(selectedJob.deadline).toLocaleDateString('id-ID', {
                            weekday: 'long',
                            year: 'numeric',
                            month: 'long',
                            day: 'numeric'
                          })
                        : "-"}
                    </p>
                  </div>

                  <div>
                    <p className="text-xs text-gray-600 font-semibold">📄 Deskripsi</p>
                    <p className="mt-2 text-sm whitespace-pre-line">{selectedJob.description}</p>
                  </div>

                  {selectedJob.requirements && (
                    <div>
                      <p className="text-xs text-gray-600 font-semibold">✅ Persyaratan</p>
                      <p className="mt-2 text-sm whitespace-pre-line">{selectedJob.requirements}</p>
                    </div>
                  )}
                </div>

                <div className="alert alert-info mt-4">
                  <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" className="stroke-current shrink-0 w-6 h-6"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
                  <span>Lowongan ini sudah dipilih. Lanjutkan dengan melengkapi data diri Anda.</span>
                </div>
              </div>
            </div>
          )}

          {!selectedJob && (
            <div className="alert alert-error">
              <span>Tidak ada lowongan yang dipilih. Silahkan kembali dan pilih lowongan terlebih dahulu.</span>
            </div>
          )}
        </div>
      )
    }

    if (stepName === "Isi Data Diri") {
      return (
        <div>
          <h2 className="text-2xl font-bold mb-4">Lengkapi Data Diri Anda</h2>
          <p className="text-gray-600 mb-6">Informasi ini akan digunakan untuk lamaran pekerjaan Anda</p>

          <div className="space-y-6">
            {/* Row 1: Nama & Email */}
            <div className="grid md:grid-cols-2 gap-4">
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">Nama Lengkap *</span>
                </label>
                <input
                  type="text"
                  name="name"
                  className="input input-bordered"
                  placeholder="Masukkan nama lengkap"
                  value={candidateData.name}
                  onChange={handleCandidateChange}
                  required
                />
              </div>
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">Email *</span>
                </label>
                <input
                  type="email"
                  name="email"
                  className="input input-bordered"
                  placeholder="Masukkan email"
                  value={candidateData.email}
                  onChange={handleCandidateChange}
                  required
                />
              </div>
            </div>

            {/* Row 2: No HP & Gender */}
            <div className="grid md:grid-cols-2 gap-4">
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">Nomor HP *</span>
                </label>
                <input
                  type="text"
                  name="phone"
                  className="input input-bordered"
                  placeholder="Masukkan nomor HP"
                  value={candidateData.phone}
                  onChange={handleCandidateChange}
                  required
                />
              </div>
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">Jenis Kelamin</span>
                </label>
                <select
                  name="gender"
                  className="select select-bordered"
                  value={candidateData.gender}
                  onChange={handleCandidateChange}
                >
                  <option value="">Pilih Jenis Kelamin</option>
                  <option value="male">Laki-laki</option>
                  <option value="female">Perempuan</option>
                  <option value="other">Lainnya</option>
                </select>
              </div>
            </div>

            {/* Row 3: Tempat & Tanggal Lahir */}
            <div className="grid md:grid-cols-2 gap-4">
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">Tempat Lahir *</span>
                </label>
                <input
                  type="text"
                  name="birth_place"
                  className="input input-bordered"
                  placeholder="Masukkan tempat lahir"
                  value={candidateData.birth_place}
                  onChange={handleCandidateChange}
                  required
                />
              </div>
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">Tanggal Lahir *</span>
                </label>
                <input
                  type="date"
                  name="date_of_birth"
                  className="input input-bordered"
                  value={candidateData.date_of_birth}
                  onChange={handleCandidateChange}
                  required
                />
              </div>
            </div>

            {/* Row 4: Status Pernikahan & Kebangsaan */}
            <div className="grid md:grid-cols-2 gap-4">
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">Status Pernikahan</span>
                </label>
                <select
                  name="marital_status"
                  className="select select-bordered"
                  value={candidateData.marital_status}
                  onChange={handleCandidateChange}
                >
                  <option value="">Pilih Status Pernikahan</option>
                  <option value="single">Belum Menikah</option>
                  <option value="married">Menikah</option>
                  <option value="divorced">Cerai</option>
                  <option value="widowed">Janda/Duda</option>
                </select>
              </div>
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">Kebangsaan</span>
                </label>
                <input
                  type="text"
                  name="nationality"
                  className="input input-bordered"
                  placeholder="Masukkan kebangsaan"
                  value={candidateData.nationality}
                  onChange={handleCandidateChange}
                />
              </div>
            </div>

            {/* Row 5: Alamat */}
            <div className="form-control">
              <label className="label">
                <span className="label-text font-semibold">Alamat Lengkap *</span>
              </label>
              <textarea
                name="address"
                className="textarea textarea-bordered"
                placeholder="Masukkan alamat lengkap"
                value={candidateData.address}
                onChange={handleCandidateChange}
                rows="3"
                required
              />
            </div>

            {/* Row 6: NIK & NPWP */}
            <div className="grid md:grid-cols-2 gap-4">
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">NIK *</span>
                </label>
                <input
                  type="text"
                  name="nik"
                  className="input input-bordered"
                  placeholder="Masukkan NIK (16 digit)"
                  value={candidateData.nik}
                  onChange={handleCandidateChange}
                  required
                />
              </div>
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">NPWP (Opsional)</span>
                </label>
                <input
                  type="text"
                  name="npwp"
                  className="input input-bordered"
                  placeholder="Masukkan NPWP"
                  value={candidateData.npwp}
                  onChange={handleCandidateChange}
                />
              </div>
            </div>

            {/* Row 7: Pendidikan */}
            <div className="grid md:grid-cols-2 gap-4">
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">Tingkat Pendidikan</span>
                </label>
                <select
                  name="education_level"
                  className="select select-bordered"
                  value={candidateData.education_level}
                  onChange={handleCandidateChange}
                >
                  <option value="">Pilih Tingkat Pendidikan</option>
                  <option value="SMA">SMA/SMK</option>
                  <option value="D3">D3 (Diploma)</option>
                  <option value="S1">S1 (Sarjana)</option>
                  <option value="S2">S2 (Master)</option>
                  <option value="S3">S3 (Doktor)</option>
                </select>
              </div>
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">Sekolah / Universitas</span>
                </label>
                <input
                  type="text"
                  name="university"
                  className="input input-bordered"
                  placeholder="Masukkan nama sekolah atau universitas"
                  value={candidateData.university}
                  onChange={handleCandidateChange}
                />
              </div>
            </div>

            {/* Row 8: Jurusan & Tahun Lulus */}
            <div className="grid md:grid-cols-2 gap-4">
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">Jurusan/Program Studi</span>
                </label>
                <input
                  type="text"
                  name="major"
                  className="input input-bordered"
                  placeholder="Masukkan jurusan"
                  value={candidateData.major}
                  onChange={handleCandidateChange}
                />
              </div>
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">Tahun Lulus</span>
                </label>
                <input
                  type="number"
                  name="graduation_year"
                  className="input input-bordered"
                  placeholder="YYYY"
                  value={candidateData.graduation_year}
                  onChange={handleCandidateChange}
                  min="1990"
                  max={new Date().getFullYear()}
                />
              </div>
            </div>

            {/* Row 9: LinkedIn & Portfolio */}
            <div className="grid md:grid-cols-2 gap-4">
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">LinkedIn Profile <span className="text-gray-500 text-xs">(Opsional)</span></span>
                </label>
                <input
                  type="url"
                  name="linkedin"
                  className="input input-bordered"
                  placeholder="https://linkedin.com/in/..."
                  value={candidateData.linkedin}
                  onChange={handleCandidateChange}
                />
              </div>
              <div className="form-control">
                <label className="label">
                  <span className="label-text font-semibold">Portfolio Website <span className="text-gray-500 text-xs">(Opsional)</span></span>
                </label>
                <input
                  type="url"
                  name="portfolio"
                  className="input input-bordered"
                  placeholder="https://portfolio.com"
                  value={candidateData.portfolio}
                  onChange={handleCandidateChange}
                />
              </div>
            </div>

            {/* Row 10: Expected Salary */}
            <div className="form-control">
              <label className="label">
                <span className="label-text font-semibold">Ekspektasi Gaji (Rp)</span>
              </label>
              <input
                type="number"
                name="expected_salary"
                className="input input-bordered"
                placeholder="Masukkan ekspektasi gaji tahunan"
                value={candidateData.expected_salary}
                onChange={handleCandidateChange}
              />
            </div>
          </div>
        </div>
      )
    }

    if (stepName === "Pilih Lowongan") {
      // Terapkan filter pada jobOpenings
      const filteredJobs = jobOpenings.filter((job) => {
        const search = jobFilter.toLowerCase();
        return (
          job.title?.toLowerCase().includes(search) ||
          job.position_name?.toLowerCase().includes(search) ||
          job.location?.toLowerCase().includes(search)
        );
      });
      return (
        <div>
          <h2 className="text-2xl font-bold mb-4">Pilih Lowongan Pekerjaan</h2>
          <p className="text-gray-600 mb-6">Cari dan pilih lowongan yang Anda minati</p>

          {/* Filter input */}
          <div className="mb-4 flex flex-col md:flex-row gap-2 md:items-center">
            <input
              type="text"
              className="input input-bordered w-full md:w-1/2"
              placeholder="Cari judul, posisi, atau lokasi..."
              value={jobFilter}
              onChange={e => setJobFilter(e.target.value)}
            />
          </div>

          {selectedJob && (
            <div className="card bg-base-200 mb-6">
              <div className="card-body">
                <h3 className="card-title text-lg">{selectedJob.title}</h3>
                <p className="text-sm text-gray-600">{selectedJob.location}</p>
                <p className="line-clamp-2 text-sm">{selectedJob.description}</p>
                {selectedJob.salary_range_min && (
                  <p className="text-sm font-semibold">
                    Gaji: Rp. {(selectedJob.salary_range_min / 1000000).toFixed(1)}M - Rp. {(selectedJob.salary_range_max / 1000000).toFixed(1)}M
                  </p>
                )}
                <button
                  className="btn btn-sm btn-outline mt-2"
                  onClick={() => {
                    setSelectedJob(null)
                    setApplicationData({ ...applicationData, job_opening_id: "" })
                  }}
                >
                  Pilih Lowongan Lain
                </button>
              </div>
            </div>
          )}

          {!selectedJob && (
            <div className="grid gap-4">
              {filteredJobs.length === 0 ? (
                <div className="alert alert-warning">
                  <svg xmlns="http://www.w3.org/2000/svg" className="stroke-current shrink-0 h-6 w-6" fill="none" viewBox="0 0 24 24"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M12 9v2m0 4v2m0 -6a4 4 0 00-4 4v2a4 4 0 008 0v-2a4 4 0 00-4-4z" /></svg>
                  <span>Tidak ada lowongan yang sesuai filter</span>
                </div>
              ) : (
                filteredJobs.map((job) => (
                  <div key={job.id} className="card bg-base-200 hover:bg-base-300 cursor-pointer transition">
                    <div className="card-body">
                      <h3 className="card-title text-lg">{job.title}</h3>
                      <p className="text-sm text-gray-600">{job.location}</p>
                      <p className="line-clamp-2 text-sm">{job.description}</p>
                      {job.salary_range_min && (
                        <p className="text-sm font-semibold">
                          Gaji: Rp. {(job.salary_range_min / 1000000).toFixed(1)}M - Rp. {(job.salary_range_max / 1000000).toFixed(1)}M
                        </p>
                      )}
                      <div className="card-actions justify-end">
                        <button
                          className="btn btn-primary btn-sm"
                          onClick={() => {
                            setSelectedJob(job)
                            setApplicationData({ ...applicationData, job_opening_id: job.id })
                            loadRequiredDocuments(job.id)
                          }}
                        >
                          Pilih
                        </button>
                      </div>
                    </div>
                  </div>
                ))
              )}
            </div>
          )}
        </div>
      )
    }

    if (stepName === "Upload Dokumen") {
      return (
        <div>
          <h2 className="text-2xl font-bold mb-4">Upload Dokumen</h2>
          <p className="text-gray-600 mb-6">Unggah dokumen pendukung lamaran Anda sesuai dengan posisi yang dilamar</p>

          {selectedJob && (
            <div className="alert alert-info mb-6">
              <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" className="stroke-current shrink-0 w-6 h-6"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
              <span>Posisi: <strong>{selectedJob.position_name || selectedJob.title}</strong></span>
            </div>
          )}

          <div className="space-y-6">
            {/* Required Documents */}
            {requiredDocuments.length > 0 && (
              <div>
                <h3 className="text-lg font-semibold mb-4">📋 Dokumen Wajib</h3>
                <div className="grid md:grid-cols-2 gap-4">
                  {requiredDocuments.map((doc) => {
                    const isUrlField = doc.isUrl || doc.fieldName.includes('_link') || doc.fieldName.includes('github') || doc.fieldName.includes('youtube') || doc.fieldName.includes('design') || doc.fieldName.includes('marketing') || doc.fieldName.includes('campaign');
                    const fileObj = files[doc.fieldName];
                    const fileName = fileNames[doc.fieldName];
                    const isImage = fileObj && fileObj.type && fileObj.type.startsWith('image/');
                    return (
                      <div key={doc.fieldName} className="form-control">
                        <label className="label">
                          <span className="label-text font-semibold">{doc.label} {doc.required && '*'}</span>
                        </label>
                        {isUrlField ? (
                          <>
                            <input
                              type="url"
                              name={doc.fieldName}
                              className="input input-bordered"
                              placeholder={`Masukkan URL ${doc.label.toLowerCase()}`}
                              value={files[doc.fieldName] || ''}
                              onChange={handleUrlFieldChange}
                            />
                            {fileName && <p className="text-sm text-success mt-2">✓ {fileName}</p>}
                          </>
                        ) : (
                          <>
                            {fileObj && (
                              <div className="mb-2 flex items-center gap-3">
                                {isImage ? (
                                  <>
                                    <button
                                      type="button"
                                      className="btn btn-xs btn-outline"
                                      onClick={() => window.open(URL.createObjectURL(fileObj), '_blank')}
                                    >
                                      Lihat Gambar
                                    </button>
                                  </>
                                ) : (
                                  <button
                                    type="button"
                                    className="btn btn-xs btn-outline"
                                    onClick={() => window.open(URL.createObjectURL(fileObj), '_blank')}
                                  >
                                    Download / Lihat Dokumen
                                  </button>
                                )}
                                <span className="text-xs text-success">{fileName}</span>
                              </div>
                            )}
                            <input
                              type="file"
                              name={doc.fieldName}
                              accept={doc.accept}
                              className="file-input file-input-bordered"
                              onChange={handleFileChange}
                              required={doc.required}
                            />
                          </>
                        )}
                        <label className="label">
                          <span className="label-text-alt text-xs">{doc.description}</span>
                        </label>
                      </div>
                    );
                  })}
                </div>
              </div>
            )}

            {/* Optional Documents */}
            {optionalDocuments.length > 0 && (
              <div>
                <h3 className="text-lg font-semibold mb-4">✨ Dokumen Opsional (Dapat Meningkatkan Peluang)</h3>
                <div className="grid md:grid-cols-2 gap-4">
                  {optionalDocuments.map((doc) => {
                    const isUrlField = doc.isUrl || doc.fieldName.includes('_link') || doc.fieldName.includes('github') || doc.fieldName.includes('youtube') || doc.fieldName.includes('design') || doc.fieldName.includes('marketing') || doc.fieldName.includes('campaign');
                    const fileObj = files[doc.fieldName];
                    const fileName = fileNames[doc.fieldName];
                    const isImage = fileObj && fileObj.type && fileObj.type.startsWith('image/');
                    return (
                      <div key={doc.fieldName} className="form-control">
                        <label className="label">
                          <span className="label-text font-semibold">{doc.label}</span>
                        </label>
                        {isUrlField ? (
                          <>
                            <input
                              type="url"
                              name={doc.fieldName}
                              className="input input-bordered"
                              placeholder={`Masukkan URL ${doc.label.toLowerCase()}`}
                              value={files[doc.fieldName] || ''}
                              onChange={handleUrlFieldChange}
                            />
                            {fileName && <p className="text-sm text-success mt-2">✓ {fileName}</p>}
                          </>
                        ) : (
                          <>
                            {fileObj && (
                              <div className="mb-2 flex items-center gap-3">
                                {isImage ? (
                                  <>
                                    <button
                                      type="button"
                                      className="btn btn-xs btn-outline"
                                      onClick={() => window.open(URL.createObjectURL(fileObj), '_blank')}
                                    >
                                      Lihat Gambar
                                    </button>
                                  </>
                                ) : (
                                  <button
                                    type="button"
                                    className="btn btn-xs btn-outline"
                                    onClick={() => window.open(URL.createObjectURL(fileObj), '_blank')}
                                  >
                                    Download / Lihat Dokumen
                                  </button>
                                )}
                                <span className="text-xs text-success">{fileName}</span>
                              </div>
                            )}
                            <input
                              type="file"
                              name={doc.fieldName}
                              accept={doc.accept}
                              className="file-input file-input-bordered"
                              onChange={handleFileChange}
                            />
                          </>
                        )}
                        <label className="label">
                          <span className="label-text-alt text-xs">{doc.description}</span>
                        </label>
                      </div>
                    );
                  })}
                </div>
              </div>
            )}

            {/* Cover Letter */}
            <div className="form-control">
              <label className="label">
                <span className="label-text font-semibold">Surat Lamaran / Cover Letter (Opsional)</span>
              </label>
              <textarea
                name="cover_letter"
                className="textarea textarea-bordered"
                placeholder="Ceritakan mengapa Anda tertarik dengan posisi ini..."
                value={applicationData.cover_letter}
                onChange={handleApplicationChange}
                rows="6"
              />
              <label className="label">
                <span className="label-text-alt">Jika kosong akan menggunakan template default</span>
              </label>
            </div>
          </div>
        </div>
      )
    }

    if (stepName === "Review") {
      return (
        <div>
          <h2 className="text-2xl font-bold mb-4">Review Lamaran Anda</h2>
          <p className="text-gray-600 mb-6">Pastikan semua informasi sudah benar sebelum mengirim</p>

          <div className="space-y-4">
            {/* Data Diri */}
            <div className="card bg-base-200">
              <div className="card-body">
                <h3 className="card-title text-lg">Data Diri</h3>
                <div className="grid md:grid-cols-2 gap-4 text-sm">
                  <div>
                    <p className="text-xs text-gray-600 font-semibold">Nama</p>
                    <p className="font-semibold">{candidateData.name}</p>
                  </div>
                  <div>
                    <p className="text-xs text-gray-600 font-semibold">Email</p>
                    <p className="font-semibold">{candidateData.email}</p>
                  </div>
                  <div>
                    <p className="text-xs text-gray-600 font-semibold">No HP</p>
                    <p className="font-semibold">{candidateData.phone}</p>
                  </div>
                  <div>
                    <p className="text-xs text-gray-600 font-semibold">NIK</p>
                    <p className="font-semibold">{candidateData.nik}</p>
                  </div>
                </div>
              </div>
            </div>

            {/* Lowongan */}
            <div className="card bg-base-200">
              <div className="card-body">
                <h3 className="card-title text-lg">Lowongan yang Dipilih</h3>
                {selectedJob && (
                  <div>
                    <p className="text-xs text-gray-600 font-semibold">Posisi</p>
                    <p className="font-semibold text-lg">{selectedJob.title}</p>
                    <p className="text-sm text-gray-600 mt-2">Lokasi: {selectedJob.location}</p>
                    {selectedJob.salary_range_min && (
                      <p className="text-sm font-semibold mt-1">
                        Gaji: Rp. {(selectedJob.salary_range_min / 1000000).toFixed(1)}M - Rp. {(selectedJob.salary_range_max / 1000000).toFixed(1)}M
                      </p>
                    )}
                  </div>
                )}
              </div>
            </div>

            {/* Dokumen */}
            <div className="card bg-base-200">
              <div className="card-body">
                <h3 className="card-title text-lg">📄 Dokumen Wajib</h3>
                <div className="grid md:grid-cols-2 gap-4 text-sm">
                  {fileNames.cv_file && (
                    <div>
                      <p className="text-xs text-gray-600 font-semibold">CV / Resume</p>
                      <p className="font-semibold">{fileNames.cv_file}</p>
                    </div>
                  )}
                  {fileNames.ktp_file && (
                    <div>
                      <p className="text-xs text-gray-600 font-semibold">KTP</p>
                      <p className="font-semibold">{fileNames.ktp_file}</p>
                      {files.ktp_file && <img src={URL.createObjectURL(files.ktp_file)} alt="Preview KTP" className="mt-2 h-32 rounded border border-gray-400" />}
                    </div>
                  )}
                  {fileNames.photo_file && (
                    <div>
                      <p className="text-xs text-gray-600 font-semibold">Foto Diri</p>
                      <p className="font-semibold">{fileNames.photo_file}</p>
                      {files.photo_file && <img src={URL.createObjectURL(files.photo_file)} alt="Preview Foto" className="mt-2 h-32 rounded border border-gray-400" />}
                    </div>
                  )}
                  {fileNames.ijazah_file && (
                    <div>
                      <p className="text-xs text-gray-600 font-semibold">Ijazah</p>
                      <p className="font-semibold">{fileNames.ijazah_file}</p>
                    </div>
                  )}
                  {fileNames.transcript_file && (
                    <div>
                      <p className="text-xs text-gray-600 font-semibold">Transkrip Nilai</p>
                      <p className="font-semibold">{fileNames.transcript_file}</p>
                    </div>
                  )}
                  {fileNames.certificate_file && (
                    <div>
                      <p className="text-xs text-gray-600 font-semibold">Sertifikat</p>
                      <p className="font-semibold">{fileNames.certificate_file}</p>
                    </div>
                  )}
                  {fileNames.skck_file && (
                    <div>
                      <p className="text-xs text-gray-600 font-semibold">SKCK</p>
                      <p className="font-semibold">{fileNames.skck_file}</p>
                    </div>
                  )}
                </div>
              </div>
            </div>

            {/* Dokumen Opsional */}
            {(fileNames.portfolio_file || fileNames.experience_letter_file || fileNames.reference_letter_file || 
              fileNames.github_link || fileNames.design_link || fileNames.youtube_link || 
              fileNames.marketing_portfolio_link || fileNames.campaign_link) && (
              <div className="card bg-base-200">
                <div className="card-body">
                  <h3 className="card-title text-lg">✨ Dokumen Opsional</h3>
                  <div className="grid md:grid-cols-2 gap-4 text-sm">
                    {fileNames.portfolio_file && (
                      <div>
                        <p className="text-xs text-gray-600 font-semibold">Portfolio File</p>
                        <p className="font-semibold">{fileNames.portfolio_file}</p>
                      </div>
                    )}
                    {fileNames.experience_letter_file && (
                      <div>
                        <p className="text-xs text-gray-600 font-semibold">Surat Pengalaman Kerja</p>
                        <p className="font-semibold">{fileNames.experience_letter_file}</p>
                      </div>
                    )}
                    {fileNames.reference_letter_file && (
                      <div>
                        <p className="text-xs text-gray-600 font-semibold">Surat Referensi</p>
                        <p className="font-semibold">{fileNames.reference_letter_file}</p>
                      </div>
                    )}
                    {fileNames.github_link && (
                      <div>
                        <p className="text-xs text-gray-600 font-semibold">GitHub / GitLab Link</p>
                        <a href={fileNames.github_link} target="_blank" rel="noopener noreferrer" className="font-semibold text-blue-600 hover:underline break-all">
                          {fileNames.github_link}
                        </a>
                      </div>
                    )}
                    {fileNames.design_link && (
                      <div>
                        <p className="text-xs text-gray-600 font-semibold">Design Portfolio Link</p>
                        <a href={fileNames.design_link} target="_blank" rel="noopener noreferrer" className="font-semibold text-blue-600 hover:underline break-all">
                          {fileNames.design_link}
                        </a>
                      </div>
                    )}
                    {fileNames.youtube_link && (
                      <div>
                        <p className="text-xs text-gray-600 font-semibold">YouTube / Video Link</p>
                        <a href={fileNames.youtube_link} target="_blank" rel="noopener noreferrer" className="font-semibold text-blue-600 hover:underline break-all">
                          {fileNames.youtube_link}
                        </a>
                      </div>
                    )}
                    {fileNames.marketing_portfolio_link && (
                      <div>
                        <p className="text-xs text-gray-600 font-semibold">Marketing Portfolio Link</p>
                        <a href={fileNames.marketing_portfolio_link} target="_blank" rel="noopener noreferrer" className="font-semibold text-blue-600 hover:underline break-all">
                          {fileNames.marketing_portfolio_link}
                        </a>
                      </div>
                    )}
                    {fileNames.campaign_link && (
                      <div>
                        <p className="text-xs text-gray-600 font-semibold">Campaign Link</p>
                        <a href={fileNames.campaign_link} target="_blank" rel="noopener noreferrer" className="font-semibold text-blue-600 hover:underline break-all">
                          {fileNames.campaign_link}
                        </a>
                      </div>
                    )}
                  </div>
                </div>
              </div>
            )}

            {/* Cover Letter */}
            {applicationData.cover_letter && (
              <div className="card bg-base-200">
                <div className="card-body">
                  <h3 className="card-title text-lg">💌 Surat Lamaran</h3>
                  <div className="bg-white p-4 rounded border border-gray-300 text-sm whitespace-pre-wrap">
                    {applicationData.cover_letter}
                  </div>
                </div>
              </div>
            )}
          </div>
        </div>
      )
    }

    if (stepName === "Submit") {
      return (
        <div className="text-center">
          <h2 className="text-2xl font-bold mb-4">Siap Mengirim Lamaran?</h2>
          <p className="text-gray-600 mb-8">Klik tombol "Kirim Lamaran" di bawah untuk mengirimkan lamaran Anda</p>

          <div className="space-y-4">
            <div className="alert alert-success">
              <svg xmlns="http://www.w3.org/2000/svg" className="stroke-current shrink-0 h-6 w-6" fill="none" viewBox="0 0 24 24"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
              <span>Semua data sudah diverifikasi dan siap dikirim</span>
            </div>

            <div className="alert">
              <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" className="stroke-current shrink-0 w-6 h-6"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
              <span>Anda akan menerima notifikasi untuk setiap update status lamaran</span>
            </div>
          </div>
        </div>
      )
    }

    // Fallback
    return (
      <div className="alert alert-error">
        <span>Step tidak dikenali. Silahkan refresh halaman.</span>
      </div>
    )
  }

  if (loading) {
    return (
      <div className="flex justify-center items-center h-96">
        <span className="loading loading-spinner loading-lg"></span>
      </div>
    )
  }

  return (
    <TitleCard title="Ajukan Lamaran Pekerjaan">

      {/* Stepper */}
      {allSteps.length > 0 && (
        <ul className="steps steps-horizontal w-full mb-8 overflow-x-auto">
          {allSteps.map((s, i) => (
            <li key={i} className={`step ${currentStep >= i ? "step-primary" : ""}`}>
              {s}
            </li>
          ))}
        </ul>
      )}

      {/* Content */}
      <div className="my-8">
        {renderStepContent()}
      </div>

      {/* Navigation */}
      <div className="flex justify-between mt-8">
        <button
          className="btn btn-outline"
          onClick={handlePrev}
          disabled={currentStep === 0 || submitting}
        >
          ← Sebelumnya
        </button>

        <div className="flex gap-3">
          {currentStep === allSteps.length - 1 ? (
            <button
              className="btn btn-success"
              onClick={handleSubmitApplication}
              disabled={submitting}
            >
              {submitting ? <span className="loading loading-spinner loading-sm"></span> : null}
              Kirim Lamaran
            </button>
          ) : (
            <button
              className="btn btn-primary"
              onClick={async () => {
                if (validateCurrentStep()) {
                  // Simpan data diri jika step sekarang adalah "Isi Data Diri"
                  if (allSteps[currentStep] === "Isi Data Diri") {
                    try {
                      setSubmitting(true)
                      await saveCandidateData()
                      handleNext()
                    } catch (error) {
                      NotificationManager.error('Gagal menyimpan data diri', 'Gagal', 3000)
                    } finally {
                      setSubmitting(false)
                    }
                  } else {
                    handleNext()
                  }
                }
              }}
              disabled={submitting}
            >
              Selanjutnya →
            </button>
          )}
        </div>
      </div>

    </TitleCard>
  )
}

export default CandidateApplyPage
