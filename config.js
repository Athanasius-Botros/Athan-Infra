// From Supabase > Project Settings > API. Use the anon / publishable key only, never service_role.
const SUPABASE_URL='https://mhgbtorxeqmijfyattpw.supabase.co';
const SUPABASE_KEY='sb_publishable_kJMqZour6dC0ZALhMiPPuQ_RIWxN2_c';
const USER_DOMAIN='@athan.app';
let db=null;
if(SUPABASE_URL&&SUPABASE_KEY&&window.supabase)db=supabase.createClient(SUPABASE_URL,SUPABASE_KEY);
const $=id=>document.getElementById(id);
const esc=t=>String(t??'').replace(/[&<>"']/g,c=>'&#'+c.charCodeAt(0)+';');
const email=u=>u.includes('@')?u.trim():u.trim().toLowerCase()+USER_DOMAIN;
const rows=r=>{if(r.error)throw r.error;return r.data};
