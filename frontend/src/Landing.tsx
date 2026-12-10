import {useEffect,useState} from 'react';
import {Link} from 'react-router-dom';
import {Activity,ChevronRight,Droplets,Hospital,LockKeyhole,ShieldCheck,Users} from 'lucide-react';
import {Bar,BarChart,LabelList,ResponsiveContainer,Tooltip,XAxis,YAxis} from 'recharts';
import {api} from './api';

export default function Landing(){
 const [data,setData]=useState<any>(),[error,setError]=useState('');
 useEffect(()=>{api.get('/dashboard/stats').then(r=>setData(r.data)).catch(e=>setError(e.message))},[]);
 const groups=['O+','O−','A+','A−','B+','B−','AB+','AB−'];
 const availability=groups.map(group=>({group,units:data?.groups?.find((x:any)=>x.Blood_Group===group.replace('−','-'))?.count||0}));
 return <div className="landing">
  <header className="landing-nav">
   <Link to="/dashboard" className="landing-brand"><Droplets size={34} fill="currentColor" strokeWidth={1.5}/><span>HEMALINK</span></Link>
   <nav><a href="#how-it-works">How it works</a><Link to="/blood-units">Find blood</Link><Link to="/requests">For hospitals</Link><a href="#about">About</a></nav>
   <div className="landing-nav-actions"><Link to="/donors" className="admin-link">Admin portal</Link><Link to="/donors?new=1" className="landing-btn landing-btn-primary nav-donate">Become a donor</Link></div>
  </header>
  <main>
   <section className="landing-hero"><div className="hero-copy"><div className="hero-kicker">BLOOD, WHEN IT MATTERS <span/></div><h1>Every drop<br/>connects us.</h1><p>A trusted network bringing donors,<br className="desktop-break"/> blood banks and hospitals together.</p><div className="hero-actions"><Link to="/blood-units" className="landing-btn landing-btn-primary">Find blood</Link><Link to="/donors?new=1" className="landing-btn landing-btn-outline">Become a donor</Link></div></div><div className="hero-photo-label"><span><i/>LIVE NETWORK</span><b>Care that connects.</b></div></section>
   <section className="trust-strip" id="about"><div><ShieldCheck/><b>Verified blood banks</b></div><i/><div><Activity/><b>Live availability</b></div><i/><div><LockKeyhole/><b>Secure coordination</b></div></section>
   <section className="landing-snapshot"><div className="snapshot-metrics"><Link to="/donors" className="snapshot-card"><Users/><strong>{data?.counts?.donors??'—'}</strong><span>Donors</span></Link><Link to="/blood-banks" className="snapshot-card"><Hospital/><strong>{data?.counts?.banks??'—'}</strong><span>Blood banks</span></Link><Link to="/blood-units" className="snapshot-card"><Droplets/><strong>{data?.counts?.available??'—'}</strong><span>Available units</span></Link></div><div className="snapshot-chart"><div className="snapshot-title"><div><h2>Blood type availability</h2><p>Units ready across the care network</p></div><span><i/>Live</span></div><div className="availability-chart"><ResponsiveContainer width="100%" height="100%"><BarChart data={availability} margin={{top:20,right:4,bottom:0,left:0}}><XAxis dataKey="group" axisLine={false} tickLine={false} tick={{fill:'#392b2b',fontSize:13,fontWeight:600}}/><YAxis hide allowDecimals={false}/><Tooltip cursor={{fill:'#f5e7e2'}}/><Bar dataKey="units" fill="#861b2a" radius={[4,4,0,0]} maxBarSize={46}><LabelList dataKey="units" position="top" fill="#3b3030" fontSize={13}/></Bar></BarChart></ResponsiveContainer></div></div></section>
   <section className="how-section" id="how-it-works"><div className="how-intro"><span className="hero-kicker">A NETWORK BUILT AROUND PEOPLE</span><h2>From a generous act<br/>to a life-saving moment.</h2><p>One connected network helps blood banks, hospitals and donors act with clarity when every moment matters.</p></div><div className="how-steps"><article><span>01</span><h3>Find what’s available</h3><p>See live blood group availability across participating blood banks.</p></article><article><span>02</span><h3>Coordinate with care</h3><p>Hospitals and blood banks coordinate requests through one shared network.</p></article><article><span>03</span><h3>Make a difference</h3><p>Donors help keep the supply moving for patients who need it.</p></article></div></section>
   <footer className="landing-footer"><Link to="/dashboard" className="landing-brand"><Droplets size={24} fill="currentColor"/><span>HEMALINK</span></Link><span>Every drop connects us.</span><Link to="/donors">Open management portal <ChevronRight size={16}/></Link></footer>
   {error&&<div className="landing-error">Live availability could not load: {error}</div>}
  </main>
 </div>
}
