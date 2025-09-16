
const calendarEl = document.getElementById("calendar");
const email = document.getElementById("calendar").dataset.email;

const now = new Date();
const year = now.getFullYear();
const month = String(now.getMonth() + 1).padStart(2, '0');
const daysInMonth = new Date(year, now.getMonth() + 1, 0).getDate();

function createCalendar(presentDays) {
  calendarEl.innerHTML = "";
  for (let i = 1; i <= daysInMonth; i++) {
    const box = document.createElement("div");
    box.className = "calendar-day";
    box.textContent = i;

    const dateStr = year + '-' + month + '-' + String(i).padStart(2, '0');
    if (presentDays.includes(dateStr)) box.classList.add("present");

    box.addEventListener("click", () => {
      const status = !box.classList.contains("present");
      fetch("markAttendance.jsp?date=" + dateStr + "&status=" + status + "&email=" + email)
        .then(() => loadAttendance());
    });

    calendarEl.appendChild(box);
  }
}

function loadAttendance() {
  fetch("getAttendance.jsp")
    .then(res => res.json())
    .then(data => {
        console.log("Attendance Data:", data); 
      createCalendar(data.presentDays);
      document.getElementById("attendedCount").textContent = data.attendedCount;
      document.getElementById("missedCount").textContent = data.missedCount;
      document.getElementById("lastLogin").textContent = data.lastLogin;
      const percent = (data.attendedCount / data.totalDays) * 100;
      document.getElementById("progress").style.width = percent + "%";
    });
}

loadAttendance();
