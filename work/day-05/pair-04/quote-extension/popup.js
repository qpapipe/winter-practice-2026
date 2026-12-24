const list = document.querySelector('#quotes');
const status = document.querySelector('#status');
const search = document.querySelector('#search');

async function getQuotes() {
  const { quotes = [] } = await chrome.storage.local.get('quotes');
  return quotes;
}

async function saveQuotes(quotes) {
  await chrome.storage.local.set({ quotes });
  render();
}

async function render() {
  const quotes = await getQuotes();
  const query = search.value.trim().toLocaleLowerCase();
  const visible = quotes.filter(item => `${item.text} ${item.title} ${item.url}`.toLocaleLowerCase().includes(query));
  document.querySelector('#count').textContent = `${quotes.length} сохранено`;
  list.replaceChildren();
  for (const item of visible) {
    const li = document.createElement('li');
    const text = document.createElement('p');
    text.textContent = `“${item.text}”`;
    const link = document.createElement('a');
    link.href = item.url;
    link.textContent = item.title || item.url;
    link.target = '_blank';
    link.rel = 'noopener noreferrer';
    const time = document.createElement('small');
    time.textContent = new Date(item.createdAt).toLocaleString();
    const favorite = document.createElement('button');
    favorite.className = 'favorite';
    favorite.textContent = item.favorite ? '★' : '☆';
    favorite.title = item.favorite ? 'Убрать из избранного' : 'В избранное';
    favorite.addEventListener('click', async () => {
      await saveQuotes(quotes.map(q => q.id === item.id ? { ...q, favorite: !q.favorite } : q));
    });
    li.append(text, link, favorite, time);
    list.append(li);
  }
  if (!visible.length) {
    const empty = document.createElement('li');
    empty.textContent = quotes.length ? 'Ничего не найдено.' : 'Пока нет сохранённых цитат.';
    list.append(empty);
  }
}

document.querySelector('#save').addEventListener('click', async () => {
  const [tab] = await chrome.tabs.query({ active: true, currentWindow: true });
  if (!tab?.id || !/^https?:/.test(tab.url || '')) {
    status.textContent = 'Откройте обычную веб-страницу и выделите текст.';
    return;
  }
  const [{ result = '' } = {}] = await chrome.scripting.executeScript({
    target: { tabId: tab.id },
    func: () => window.getSelection()?.toString().trim() || ''
  });
  if (!result) {
    status.textContent = 'Сначала выделите фразу на странице.';
    return;
  }
  const quotes = await getQuotes();
  const duplicate = quotes.some(q => q.text === result && q.url === tab.url);
  if (duplicate) {
    status.textContent = 'Эта цитата с этой страницы уже сохранена.';
    return;
  }
  quotes.unshift({ id: crypto.randomUUID(), text: result, url: tab.url, title: tab.title || '', createdAt: new Date().toISOString(), favorite: false });
  await saveQuotes(quotes);
  status.textContent = 'Цитата сохранена.';
});

search.addEventListener('input', render);
document.querySelector('#export').addEventListener('click', async () => {
  const quotes = await getQuotes();
  const body = quotes.map(q => `${q.favorite ? '★ ' : ''}${q.text}\n${q.title}\n${q.url}\n`).join('\n');
  const url = `data:text/plain;charset=utf-8,${encodeURIComponent(body)}`;
  await chrome.downloads.download({ url, filename: 'quotes.txt', saveAs: true });
});
render();
