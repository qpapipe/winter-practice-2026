function group(text) {
  const [header, ...rows] = text.trim().split(/\r?\n/);
  if (header !== "date,minutes") throw Error("Проверь заголовок date,minutes");
  const days = new Map();
  let skipped = 0;
  for (const row of rows) {
    const match = /^(\d{4}-\d{2}-\d{2}),(\d+)$/.exec(row.trim());
    if (!match) { skipped++; continue; }
    const [, date, value] = match;
    const time = Date.parse(date);
    const minutes = Number(value);
    if (!Number.isFinite(time) ||
        new Date(time).toISOString().slice(0, 10) !== date ||
        minutes < 1 || minutes > 90) {
      skipped++;
      continue;
    }
    days.set(date, (days.get(date) || 0) + minutes);
  }
  return { days, skipped };
}

function show(text) {
  const { days, skipped } = group(text);
  const chart = document.getElementById("chart");
  const summary = document.getElementById("summary");
  chart.replaceChildren();
  summary.replaceChildren();
  const total = [...days.values()].reduce((sum, minutes) => sum + minutes, 0);
  const totalBox = document.createElement("strong");
  totalBox.textContent = `${total} мин`;
  const daysBox = document.createElement("span");
  daysBox.textContent = `${days.size} дней · пропущено строк: ${skipped}`;
  summary.append(totalBox, daysBox);
  const max = Math.max(1, ...days.values());
  for (const [date, minutes] of [...days.entries()].sort(([a], [b]) => a.localeCompare(b))) {
    const row = document.createElement("article");
    row.className = "bar-row";
    const label = document.createElement("span");
    label.className = "date";
    label.textContent = date;
    const track = document.createElement("div");
    track.className = "track";
    const bar = document.createElement("div");
    bar.className = "bar";
    bar.style.width = `${minutes / max * 100}%`;
    const value = document.createElement("strong");
    value.className = "minutes";
    value.textContent = `${minutes} мин`;
    track.append(bar);
    row.append(label, track, value);
    chart.append(row);
  }
  document.getElementById("status").textContent = "Готово. Повторные сессии за день сложены.";
}

const sample = `date,minutes
2026-12-14,25
2026-12-14,15
2026-12-15,30
2026-12-16,45
2026-12-16,25
2026-12-17,20
2026-12-18,25`;
document.getElementById("demo").addEventListener("click", () => show(sample));
document.getElementById("file").addEventListener("change", async event => {
  const file = event.target.files[0];
  if (!file) return;
  try { show(await file.text()); }
  catch (error) { document.getElementById("status").textContent = error.message || "Не удалось прочитать CSV"; }
});
