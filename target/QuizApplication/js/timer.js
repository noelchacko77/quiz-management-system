document.addEventListener("DOMContentLoaded", function () {
  var timerEl = document.getElementById("timer");
  var quizForm = document.getElementById("quizForm");

  if (!timerEl || !quizForm) return;

  var remaining = parseInt(timerEl.getAttribute("data-seconds"), 10) || 0;

  function formatTime(totalSeconds) {
    var m = Math.floor(totalSeconds / 60);
    var s = totalSeconds % 60;
    return (m < 10 ? "0" + m : m) + ":" + (s < 10 ? "0" + s : s);
  }

  function tick() {
    timerEl.textContent = "Time left: " + formatTime(remaining);

    if (remaining <= 0) {
      clearInterval(intervalId);
      timerEl.textContent = "Time's up! Submitting...";
      quizForm.submit();
      return;
    }
    remaining--;
  }

  tick();
  var intervalId = setInterval(tick, 1000);
});
