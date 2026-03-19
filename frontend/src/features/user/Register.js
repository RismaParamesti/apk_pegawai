import { useState, useRef } from "react";
import { Link } from "react-router-dom";
import LandingIntro from "./LandingIntro";
import ErrorText from "../../components/Typography/ErrorText";
import InputText from "../../components/Input/InputText";
import api from "../../lib/api";
import { useLocation } from "react-router-dom";

function Register() {
  const INITIAL_REGISTER_OBJ = {
    name: "",
    email: "",
    username: "",
    password: "",
    phone: "",
    photo: null,
  };

  const [loading, setLoading] = useState(false);
  const [errorMessage, setErrorMessage] = useState("");
  const [registerObj, setRegisterObj] = useState(INITIAL_REGISTER_OBJ);
  const [photoPreview, setPhotoPreview] = useState(null);
  const location = useLocation();

  const submitForm = (e) => {
    e.preventDefault();
    setErrorMessage("");

    if (registerObj.name.trim() === "")
      return setErrorMessage("Nama wajib diisi");
    if (registerObj.email.trim() === "")
      return setErrorMessage("Email wajib diisi");
    if (registerObj.username.trim() === "")
      return setErrorMessage("Username wajib diisi");
    if (registerObj.password.trim() === "")
      return setErrorMessage("Password wajib diisi");

    setLoading(true);
    const formData = new FormData();
    formData.append("name", registerObj.name);
    formData.append("email", registerObj.email);
    formData.append("username", registerObj.username);
    formData.append("password", registerObj.password);
    formData.append("phone", registerObj.phone);
    if (registerObj.photo) formData.append("photo", registerObj.photo);

    api
      .post("/auth/register/candidate", formData)
      .then((res) => {
        localStorage.setItem("token", res.data.token);
        setLoading(false);
        window.location.href = "/app/welcome";
      })
      .catch((err) => {
        let msg = "Registrasi gagal";
        if (err?.response?.data?.message) {
          msg = err.response.data.message;
        } else if (err?.message) {
          msg = err.message;
        }
        setErrorMessage(msg);
        setLoading(false);
      });
  };

  const updateFormValue = ({ updateType, value }) => {
    setErrorMessage("");
    if (updateType === "photo") {
      setRegisterObj({ ...registerObj, photo: value });
      if (value) {
        const reader = new FileReader();
        reader.onloadend = () => setPhotoPreview(reader.result);
        reader.readAsDataURL(value);
      } else {
        setPhotoPreview(null);
      }
    } else {
      setRegisterObj({ ...registerObj, [updateType]: value });
    }
  };

  return (
    <div className="min-h-screen bg-base-200 flex items-center">
      <div className="card mx-auto w-full max-w-5xl  shadow-xl">
        <div className="py-24 px-10">
          <h2 className="text-2xl font-semibold mb-2 text-center">
            Registrasi Kandidat
          </h2>
          <form onSubmit={submitForm} encType="multipart/form-data">
            <div className="mb-4">
              <InputText
                defaultValue={registerObj.name}
                updateType="name"
                containerStyle="mt-4"
                labelTitle="Nama Lengkap"
                updateFormValue={updateFormValue}
              />
              <InputText
                defaultValue={registerObj.email}
                updateType="email"
                containerStyle="mt-4"
                labelTitle="Email"
                updateFormValue={updateFormValue}
              />
              <InputText
                defaultValue={registerObj.username}
                updateType="username"
                containerStyle="mt-4"
                labelTitle="Username"
                updateFormValue={updateFormValue}
              />
              <InputText
                defaultValue={registerObj.phone}
                updateType="phone"
                containerStyle="mt-4"
                labelTitle="Nomor HP"
                updateFormValue={updateFormValue}
              />
              <InputText
                defaultValue={registerObj.password}
                type="password"
                updateType="password"
                containerStyle="mt-4"
                labelTitle="Password"
                updateFormValue={updateFormValue}
              />
              <div className="mt-4">
                <label className="block mb-1 font-medium">
                  Foto Profil (opsional)
                </label>
                <input
                  type="file"
                  accept="image/*"
                  onChange={(e) =>
                    updateFormValue({
                      updateType: "photo",
                      value: e.target.files[0],
                    })
                  }
                />
                {photoPreview && (
                  <img
                    src={photoPreview}
                    alt="Preview"
                    className="mt-2 rounded-full w-20 h-20 object-cover border"
                  />
                )}
              </div>
            </div>
            <ErrorText styleClass="mt-8">{errorMessage}</ErrorText>
            <button
              type="submit"
              className={
                "btn mt-2 w-full btn-primary" + (loading ? " loading" : "")
              }
            >
              Daftar
            </button>
            <div className="text-center mt-4">
              Sudah punya akun?{" "}
              <Link to="/login?role=kandidat">
                <span className="  inline-block  hover:text-primary hover:underline hover:cursor-pointer transition duration-200">
                  Login
                </span>
              </Link>
            </div>
          </form>
        </div>
      </div>
    </div>
  );
}

export default Register;
