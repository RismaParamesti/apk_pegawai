import { useEffect, useState } from 'react'
import axios from 'axios'
import {Link} from 'react-router-dom'
import LandingIntro from './LandingIntro'
import ErrorText from  '../../components/Typography/ErrorText'
import InputText from '../../components/Input/InputText'
import { useLocation } from 'react-router-dom'

function Login(){

    const location = useLocation();
    const params = new URLSearchParams(location.search);
    const isKandidat = params.get('role') === 'kandidat';

    const INITIAL_LOGIN_OBJ = {
        password : "",
        email : ""
    }

    const [loading, setLoading] = useState(false)
    const [errorMessage, setErrorMessage] = useState("")
    const [loginObj, setLoginObj] = useState(INITIAL_LOGIN_OBJ)

    useEffect(() => {
        const hasInactiveNotice = localStorage.getItem('accountInactiveNotice') === '1'
        const hasSessionExpiredNotice = localStorage.getItem('sessionExpiredNotice') === '1'
        if (hasInactiveNotice) {
            setErrorMessage('Akun Anda sedang tidak aktif. Hubungi HR/Admin.')
            localStorage.removeItem('accountInactiveNotice')
            return
        }

        if (hasSessionExpiredNotice) {
            setErrorMessage('Sesi Anda telah berakhir. Silakan login ulang.')
            localStorage.removeItem('sessionExpiredNotice')
        }
    }, [])

    const submitForm = (e) =>{
        e.preventDefault()
        setErrorMessage("")

        if(loginObj.email.trim() === "") return setErrorMessage("Email wajib diisi")
        if(loginObj.password.trim() === "") return setErrorMessage("Password wajib diisi")

        setLoading(true)
        axios.post('/api/auth/login', {
            email: loginObj.email,
            password: loginObj.password,
        })
        .then((response) => {
            const { token, roles = [], ...userPayload } = response.data || {}

            if (!token) {
                throw new Error('Token tidak ditemukan')
            }

            if (!Array.isArray(roles) || roles.length === 0) {
                throw new Error('Akun ini tidak memiliki role yang valid')
            }

            const activeRole = roles[0]

            localStorage.setItem('token', token)
            localStorage.setItem('roles', JSON.stringify(roles))
            localStorage.setItem('activeRole', activeRole)
            localStorage.setItem('user', JSON.stringify(userPayload))
            localStorage.removeItem('profilePromptDismissed')

            axios.defaults.headers.common['Authorization'] = `Bearer ${token}`

            // Redirect sesuai role
            if (activeRole === 'kandidat' || (Array.isArray(roles) && roles.includes('kandidat'))) {
                window.location.href = '/candidate/dashboard';
            } else {
                window.location.href = '/app/dashboard';
            }
        })
        .catch((error) => {
            const apiMessage = error?.response?.data?.message
            const apiCode = error?.response?.data?.code
            if (apiCode === 'ACCOUNT_INACTIVE') {
                localStorage.setItem('accountInactiveNotice', '1')
            }
            setErrorMessage(apiMessage || error.message || 'Login gagal')
        })
        .finally(() => {
            setLoading(false)
        })
    }

    const updateFormValue = ({updateType, value}) => {
        setErrorMessage("")
        setLoginObj({...loginObj, [updateType] : value})
    }

    return(
        <div className="min-h-screen bg-base-200 flex items-center px-3 sm:px-4">
            <div className="card mx-auto w-full max-w-5xl shadow-xl">
                <div className='py-10 sm:py-14 md:py-20 lg:py-24 px-5 sm:px-8 md:px-10'>
                    <h2 className='text-xl sm:text-2xl font-semibold mb-2 text-center'>Masuk</h2>
                    <form onSubmit={(e) => submitForm(e)}>

                        <div className="mb-4">

                            <InputText type="email" defaultValue={loginObj.email} updateType="email" containerStyle="mt-4" labelTitle="Email" updateFormValue={updateFormValue}/>

                            <InputText defaultValue={loginObj.password} type="password" updateType="password" containerStyle="mt-4" labelTitle="Password" updateFormValue={updateFormValue}/>

                        </div>

                        <div className='text-right text-primary'><Link to="/forgot-password"><span className="text-sm  inline-block  hover:text-primary hover:underline hover:cursor-pointer transition duration-200">Lupa kata sandi?</span></Link>
                        </div>

                        <ErrorText styleClass="mt-8">{errorMessage}</ErrorText>
                        <button type="submit" className={"btn mt-2 w-full btn-primary" + (loading ? " loading" : "")}>{loading ? 'Sedang masuk...' : 'Masuk'}</button>
                                                {isKandidat && (
                                                    <div className='text-center mt-4'>Belum punya akun? <Link to="/register?role=kandidat"><span className="  inline-block  hover:text-primary hover:underline hover:cursor-pointer transition duration-200">Daftar</span></Link></div>
                                                )}
                    </form>
                </div>
            </div>
        </div>
    )
}

export default Login