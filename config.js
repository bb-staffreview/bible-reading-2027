/* 福氣教會 2027 一起讀經 — 連線設定
   supabaseKey 是公開（anon / publishable）金鑰，本來就會出現在網頁裡；
   實際保護來自資料庫 RLS 政策（見 db/schema.sql）。
   留空則自動退回單機模式（資料只存本機瀏覽器，供離線預覽）。 */
window.BR_CONFIG = {
  supabaseUrl: "https://iyvqejftdkruanxeuxsb.supabase.co",
  supabaseKey: "sb_publishable_hRg7qLOMEQr5wjbxeuI3Ww_HV4pW6Dz",
  adminPass: "chi2027"   // 後台一覽表密碼（可自行改；屬輕量保護）
};
