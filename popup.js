const api = typeof browser !== 'undefined' ? browser : chrome;
document.querySelectorAll('button[data-a]').forEach((btn) => {
  btn.addEventListener('click', async () => {
    const msg = document.getElementById('msg');
    try {
      const [tab] = await api.tabs.query({ active: true, currentWindow: true });
      await api.tabs.sendMessage(tab.id, { action: btn.dataset.a });
      msg.textContent = '';
    } catch (e) {
      msg.textContent = 'افتح صفحة فيديو على يوتيوب (وحدّثها إذا كانت مفتوحة قبل التثبيت).';
    }
  });
});
