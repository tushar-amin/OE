import React, { useState } from 'react';
import { Activity, Droplets, Eye, EyeOff, Hospital, LockKeyhole, LogIn, Mail, Users } from 'lucide-react';
import { api } from './api';

export default function Login({ onLogin }: { onLogin: (token: string, role: 'admin' | 'hospital') => void }) {
  const [role, setRole] = useState<'admin' | 'hospital'>('admin');
  const [username, setUsername] = useState('');
  const [password, setPassword] = useState('');
  const [showPassword, setShowPassword] = useState(false);
  const [error, setError] = useState('');
  const [busy, setBusy] = useState(false);

  async function submit(e: React.FormEvent) {
    e.preventDefault(); setError(''); setBusy(true);
    try { const { data } = await api.post('/auth/login', { username, password, role }); onLogin(data.token, data.role); }
    catch (err: any) { setError(err.message || 'Unable to sign in. Please try again.'); }
    finally { setBusy(false); }
  }

  return <main className="login-page">
    <section className="login-story">
      <div className="login-photo-wash" />
      <div className="login-brand"><span><Droplets size={20}/></span> hemora<span className="login-brand-dot">.</span></div>
      <div className="login-story-copy"><div className="login-mark"><Droplets size={46}/><span>♥</span></div><h1>Blood Bank<br/>Management System</h1><p>A centralized platform to manage blood donors, blood banks, hospitals, and blood requests.</p>
        <div className="login-features"><div><span><Users/></span><b>Manage Donors</b></div><div><span><Droplets/></span><b>Track Inventory</b></div><div><span><Hospital/></span><b>Handle Requests</b></div></div>
      </div>
      <div className="login-pulse"><Activity/></div>
    </section>
    <section className="login-form-side"><form className="login-card" onSubmit={submit}>
      <div className="login-tabs"><button type="button" className={role==='admin'?'active':''} onClick={()=>{setRole('admin');setError('')}}><Users size={19}/> Admin</button><button type="button" className={role==='hospital'?'active':''} onClick={()=>{setRole('hospital');setError('')}}><Hospital size={19}/> Hospital</button></div>
      <h2>{role==='admin'?'Admin':'Hospital'} Login</h2><p className="login-subtitle">{role==='admin'?'Access the system as an administrator':'Access the hospital demo workspace'}</p>
      <label className="login-input"><Mail/><input autoComplete="username" placeholder={role==='admin'?'Username':'Hospital username'} value={username} onChange={e=>setUsername(e.target.value)} required/></label>
      <label className="login-input"><LockKeyhole/><input autoComplete="current-password" type={showPassword?'text':'password'} placeholder="Password" value={password} onChange={e=>setPassword(e.target.value)} required/><button type="button" aria-label={showPassword?'Hide password':'Show password'} onClick={()=>setShowPassword(v=>!v)}>{showPassword?<EyeOff/>:<Eye/>}</button></label>
      {error&&<div className="login-error" role="alert">{error}</div>}
      <button className="login-submit" disabled={busy}>{busy?'Signing in…':<><LogIn size={20}/> Login</>}</button>
      <div className="login-secure"><LockKeyhole size={14}/>{role==='admin'?'Secure administrator access':'Demo hospital access · hospital.demo / 123456'}</div>
    </form></section>
  </main>;
}
