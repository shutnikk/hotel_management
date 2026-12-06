function setupBookingForm() {
  const form = document.querySelector("#booking-form");
  if (!form || form.dataset.ready === "true") return;

  const room = form.querySelector("#booking_room_id");
  const checkIn = form.querySelector("#booking_check_in");
  const checkOut = form.querySelector("#booking_check_out");
  const total = form.querySelector("#booking-total");
  const formatter = new Intl.NumberFormat("ru-RU", {
    style: "currency",
    currency: "RUB"
  });

  function updateTotal() {
    const price = Number(room.selectedOptions[0]?.dataset.price);
    const start = Date.parse(checkIn.value);
    const end = Date.parse(checkOut.value);
    const nights = (end - start) / 86400000;

    if (!room.value || !Number.isFinite(price) || !Number.isFinite(nights) || nights <= 0) {
      total.textContent = "Выберите номер. Дата выезда должна быть позже даты заезда.";
      return;
    }

    total.textContent = `${nights} ноч. × ${formatter.format(price)} = ${formatter.format(price * nights)}`;
  }

  if (window.jQuery?.fn.datepicker) {
    window.jQuery([checkIn, checkOut]).datepicker({
      dateFormat: "yy-mm-dd",
      onSelect: updateTotal
    });
  }

  form.addEventListener("input", updateTotal);
  form.addEventListener("change", updateTotal);
  form.dataset.ready = "true";
  updateTotal();
}

document.addEventListener("DOMContentLoaded", setupBookingForm);
document.addEventListener("turbo:load", setupBookingForm);

document.addEventListener("turbo:before-cache", () => {
  const form = document.querySelector("#booking-form");
  if (!form) return;

  if (window.jQuery?.fn.datepicker) {
    window.jQuery(form).find(".hasDatepicker").datepicker("destroy");
  }

  delete form.dataset.ready;
});
