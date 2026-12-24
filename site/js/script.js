'use strict';

const leadForm = document.querySelector('#lead-form');
if (leadForm) {
  const endpoint = 'https://script.google.com/macros/s/AKfycbyD1Xm2fTQZ_cT-uFYWwDAcqJ60DT2VOOulllMTpsxDCfkGafN0yZSVTlmkHkEz5RT3KA/exec';
  const status = document.querySelector('#form-status');
  const submitFrame = document.querySelector('iframe[name="lead-submit-target"]');
  const query = new URLSearchParams(window.location.search);

  leadForm.action = endpoint;
  leadForm.elements.utm_source.value = query.get('utm_source') || 'direct';
  leadForm.elements.utm_medium.value = query.get('utm_medium') || 'none';
  leadForm.elements.utm_campaign.value = query.get('utm_campaign') || 'not_set';

  let submitInProgress = false;
  submitFrame.addEventListener('load', () => {
    if (!submitInProgress) return;
    status.textContent = 'Заявка отправлена. Проверьте её в учебной таблице.';
    submitInProgress = false;
  });

  leadForm.addEventListener('input', () => {
    if (typeof gtag === 'function') {
      gtag('event', 'form_start', { form_name: 'lead_form' });
    }
  }, { once: true });

  leadForm.addEventListener('submit', (event) => {
    if (endpoint.startsWith('PASTE_')) {
      event.preventDefault();
      status.textContent = 'Форма ещё не подключена к таблице.';
      return;
    }
    leadForm.elements.request_id.value = `REQ-${crypto.randomUUID().toUpperCase()}`;
    submitInProgress = true;
    if (typeof gtag === 'function') {
      gtag('event', 'generate_lead', {
        lead_source: 'contact_form',
        direction: leadForm.elements.direction.value,
        utm_source: leadForm.elements.utm_source.value,
        utm_medium: leadForm.elements.utm_medium.value,
        utm_campaign: leadForm.elements.utm_campaign.value
      });
    }
  });
}

const programCta = document.querySelector('#program-cta');
if (programCta) {
  programCta.addEventListener('click', () => {
    document.querySelector('#program-preview').hidden = false;
    if (typeof gtag === 'function') {
      gtag('event', 'cta_click', {
        button_name: 'program',
        page_section: 'hero'
      });
    }
  });
}
