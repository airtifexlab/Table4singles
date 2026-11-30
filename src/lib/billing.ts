// Cobro a restaurantes activo: 10 €/mes desde el primer día, sin periodos gratis.
// Poner a true para volver a mostrar suscripción, avisos y página de pago a todos los restaurantes.
// Los restaurantes que ya tienen una suscripción en Stripe la siguen viendo y gestionando.
export const BILLING_ENABLED = true

export const showBilling = (status?: string | null) => BILLING_ENABLED || !!status
