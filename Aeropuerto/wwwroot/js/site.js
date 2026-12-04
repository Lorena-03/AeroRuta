const search = document.querySelector("[data-flight-search]");

function createFlightDatePicker(field) {
    const value = field.querySelector("[data-date-value]");
    const picker = field.querySelector("[data-date-picker]");
    const summary = picker.querySelector("summary");
    const caption = field.querySelector("[data-date-caption]");
    const year = field.querySelector("[data-date-year]");
    const month = field.querySelector("[data-date-month]");
    const days = field.querySelector("[data-date-days]");
    const max = field.dataset.max;
    let min = field.dataset.min;

    const formatDate = new Intl.DateTimeFormat("es-MX", { day: "2-digit", month: "2-digit", year: "numeric", timeZone: "UTC" });
    const formatDay = new Intl.DateTimeFormat("es-MX", { dateStyle: "full", timeZone: "UTC" });
    const formatMonth = new Intl.DateTimeFormat("es-MX", { month: "long", timeZone: "UTC" });
    const fromIso = iso => new Date(iso + "T00:00:00Z");
    const makeDate = (y, m, d) => new Date(Date.UTC(y, m - 1, d));

    const updateCaption = () => {
        caption.textContent = value.value ? formatDate.format(fromIso(value.value)) : "Elige una fecha";
    };

    const render = (y, m) => {
        const [minYear, minMonth] = min.split("-").map(Number);
        const [maxYear, maxMonth] = max.split("-").map(Number);
        const firstMonth = y === minYear ? minMonth : 1;
        const lastMonth = y === maxYear ? maxMonth : 12;
        m = Math.max(firstMonth, Math.min(lastMonth, m));

        year.replaceChildren();
        for (let yOption = minYear; yOption <= maxYear; yOption++)
            year.add(new Option(yOption, yOption, false, yOption === y));

        month.replaceChildren();
        for (let mOption = firstMonth; mOption <= lastMonth; mOption++)
            month.add(new Option(formatMonth.format(makeDate(y, mOption, 1)), mOption, false, mOption === m));

        days.replaceChildren();
        const total = makeDate(y, m + 1, 0).getUTCDate();
        for (let d = 1; d <= total; d++) {
            const date = makeDate(y, m, d);
            const iso = date.toISOString().slice(0, 10);
            const button = document.createElement("button");
            button.type = "button";
            button.dataset.date = iso;
            button.textContent = d;
            button.disabled = iso < min || iso > max;
            button.setAttribute("aria-label", formatDay.format(date));
            button.setAttribute("aria-pressed", String(iso === value.value));
            if (d === 1)
                button.style.gridColumnStart = ((date.getUTCDay() + 6) % 7) + 1;
            days.append(button);
        }
    };

    const renderSelected = () => {
        const [y, m] = (value.value || min).split("-").map(Number);
        render(y, m);
    };

    picker.addEventListener("toggle", () => {
        if (picker.open)
            renderSelected();
    });
    summary.addEventListener("click", event => {
        if (value.disabled)
            event.preventDefault();
    });
    picker.addEventListener("keydown", event => {
        if (event.key === "Escape" && picker.open) {
            event.preventDefault();
            picker.open = false;
            summary.focus();
        }
    });
    year.addEventListener("change", () => render(Number(year.value), Number(month.value)));
    month.addEventListener("change", () => render(Number(year.value), Number(month.value)));
    days.addEventListener("click", event => {
        const button = event.target.closest("button[data-date]");
        if (!button || button.disabled)
            return;

        value.value = button.dataset.date;
        updateCaption();
        picker.open = false;
        summary.focus();
        value.dispatchEvent(new Event("change", { bubbles: true }));
    });
    document.addEventListener("pointerdown", event => {
        if (picker.open && !field.contains(event.target))
            picker.open = false;
    });
    const open = () => {
        picker.open = true;
        summary.focus();
    };
    value.addEventListener("invalid", event => {
        event.preventDefault();
        open();
    });

    value.hidden = true;
    picker.hidden = false;
    updateCaption();

    return {
        value,
        open,
        enable(enabled) {
            value.disabled = !enabled;
            value.required = enabled;
            summary.setAttribute("aria-disabled", String(!enabled));
            summary.tabIndex = enabled ? 0 : -1;
            if (!enabled)
                picker.open = false;
        },
        setMinimum(date) {
            if (date === min)
                return;

            min = date;
            if (value.value && value.value < min)
                value.value = "";
            updateCaption();
            if (picker.open)
                renderSelected();
        }
    };
}

if (search) {
    const departureField = search.querySelector('[data-flight-date="Salida"]');
    const returnField = search.querySelector('[data-flight-date="Regreso"]');
    const departure = createFlightDatePicker(departureField);
    const returning = createFlightDatePicker(returnField);
    const returnError = returnField.querySelector("[data-return-error]");
    const returnSummary = returnField.querySelector("summary");

    const showReturnError = show => {
        returnError.hidden = !show;
        returnSummary.toggleAttribute("aria-invalid", show);
        if (show) {
            returnSummary.setAttribute("aria-describedby", returnError.id);
            returning.open();
        } else {
            returnSummary.removeAttribute("aria-describedby");
        }
    };

    const updateReturn = () => {
        returning.enable(search.querySelector('[name="Viaje"]:checked')?.value === "redondo");
        returning.setMinimum(departure.value.value || departureField.dataset.min);
        if (returning.value.disabled || returning.value.value)
            showReturnError(false);
    };

    for (const tripType of search.querySelectorAll('[name="Viaje"]'))
        tripType.addEventListener("change", updateReturn);
    departure.value.addEventListener("change", updateReturn);
    returning.value.addEventListener("change", () => showReturnError(false));
    returning.value.addEventListener("invalid", () => showReturnError(true));
    search.addEventListener("submit", event => {
        updateReturn();
        if (!returning.value.disabled && !returning.value.value) {
            event.preventDefault();
            showReturnError(true);
        }
    });
    window.addEventListener("pageshow", updateReturn);
    updateReturn();
}

const booking = document.querySelector("[data-booking]");

if (booking) {
    const seats = [...booking.querySelectorAll("[data-seat]")];
    const total = booking.querySelector("[data-booking-total]");
    const seatTotal = booking.querySelector("[data-booking-seats]");
    const seatAmount = booking.querySelector("[data-seat-amount]");
    const paymentAmount = booking.querySelector("[data-payment-amount]");
    const payButton = booking.querySelector("[data-booking-pay]");
    const transportType = booking.querySelector("[data-transport-type]");
    const transportRow = booking.querySelector("[data-booking-transport]");
    const transportName = booking.querySelector("[data-booking-transport-label]");
    const transportPrice = booking.querySelector("[data-booking-transport-price]");
    const baseCents = Math.round(Number(total.dataset.base) * 100);
    const rate = Number(total.dataset.rate);
    const currency = total.dataset.currency.trim();
    const formatter = new Intl.NumberFormat("es-MX", { minimumFractionDigits: 2, maximumFractionDigits: 2 });
    const occupied = new Set(seats.filter(seat => seat.disabled));
    const maps = [...booking.querySelectorAll(".seat-selection")].map(group => ({
        label: group.querySelector("[data-auto-text]"),
        choice: group.querySelector("[data-seat-choice]"),
        detail: group.querySelector(".seat-class"),
        available: [...group.querySelectorAll("[data-seat]:not(:disabled)")].sort((a, b) =>
            Number(a.dataset.price) - Number(b.dataset.price) || Number(a.dataset.row) - Number(b.dataset.row) ||
            a.dataset.column.localeCompare(b.dataset.column) || Number(a.value) - Number(b.value))
    }));

    const updateBooking = () => {
        const selection = seats.filter(seat => seat.checked);
        const seatKey = seat => seat.dataset.flight + "/" + seat.value;
        const reserved = new Set(selection.map(seatKey));
        for (const seat of seats)
            seat.disabled = occupied.has(seat) || (!seat.checked && reserved.has(seatKey(seat)));

        let surchargeCents = 0;
        for (const map of maps) {
            const manual = map.available.find(seat => seat.checked);
            if (manual) {
                const price = Number(manual.dataset.price);
                surchargeCents += Math.round(price * 100);
                map.choice.textContent = " · " + manual.dataset.seatText;
                map.detail.textContent = manual.dataset.seatText + " · +" + formatter.format(price) + " " + currency;
                map.label.textContent = "";
                continue;
            }

            const automatic = map.available.find(seat => !reserved.has(seatKey(seat)));
            if (automatic)
                reserved.add(seatKey(automatic));
            map.label.textContent = automatic ? " · " + automatic.dataset.seatText : "";
            map.choice.textContent = "";
            map.detail.textContent = "Selecciona un asiento para ver el costo del cambio.";
        }

        seatAmount.value = (surchargeCents / 100).toFixed(2);
        const seatCentsMxn = Math.round(surchargeCents * rate + 1e-8);
        seatTotal.textContent = rate > 0 ? formatter.format(seatCentsMxn / 100) + " MXN" : "No disponible";
        const choice = transportType?.selectedOptions[0];
        const selected = Boolean(choice?.value);
        const amount = choice?.dataset.summaryMxn;
        const hasTransportPrice = Boolean(amount) && Number.isFinite(Number(amount));
        transportRow.hidden = !selected;
        transportName.textContent = selected
            ? "· " + [choice.dataset.summaryLabel, choice.dataset.summaryOriginal].filter(Boolean).join(" · ") : "";
        transportPrice.textContent = hasTransportPrice ? formatter.format(Number(amount)) + " MXN" : "No disponible";

        const canPay = rate > 0 && (!selected || hasTransportPrice);
        const transportCents = selected && hasTransportPrice ? Math.round(Number(amount) * 100) : 0;
        const payable = (baseCents + seatCentsMxn + transportCents) / 100;
        total.textContent = canPay ? formatter.format(payable) + " MXN" : "No disponible";
        paymentAmount.value = canPay ? payable.toFixed(2) : "";
        payButton.disabled = !canPay;
    };

    booking.addEventListener("change", updateBooking);
    booking.addEventListener("invalid", event => {
        const map = event.target.closest(".selector-asientos");
        if (map)
            map.open = true;
    }, true);
    updateBooking();
}

const transport = document.querySelector("[data-transport]");
if (transport) {
    const type = transport.querySelector("[data-transport-type]");
    const message = transport.querySelector("[data-transport-driver]");
    const price = transport.querySelector("[data-transport-price]");
    const firstName = booking.querySelector("[data-nombres-pasajero]");
    const lastName = booking.querySelector("[data-apellidos-pasajero]");

    const updateDriver = () => {
        const choice = type.selectedOptions[0];
        price.hidden = !choice?.value;
        price.textContent = choice?.value
            ? [choice.dataset.priceLabel, choice.dataset.destination].filter(Boolean).join(" · ")
            : "";
        if (!choice?.value) {
            message.textContent = "";
            return;
        }

        if (choice.dataset.passengerDriver === "si") {
            const passenger = [firstName.value.trim(), lastName.value.trim()].filter(Boolean).join(" ");
            message.textContent = passenger ? "Conductor indicado · " + passenger :
                "Completa el nombre del primer pasajero para identificar al conductor.";
            return;
        }

        message.textContent = choice.dataset.driver ? "Conductor de referencia · " + choice.dataset.driver :
            "El catálogo no tiene un conductor vigente para este tipo de traslado en este aeropuerto.";
    };

    type.addEventListener("change", updateDriver);
    firstName.addEventListener("input", updateDriver);
    lastName.addEventListener("input", updateDriver);
    updateDriver();
}

const filter = document.querySelector("[data-table-filter]");

if (filter) {
    const entries = document.querySelectorAll("[data-table-catalog] li");
    filter.addEventListener("input", () => {
        const value = filter.value.trim().toLowerCase();
        for (const entry of entries) {
            entry.hidden = !entry.textContent.toLowerCase().includes(value);
        }
    });
}
