package com.android.launcher3;

import java.util.Objects;

/** One editor's in-memory gallery preview, confirmed image and scoped picker ownership. */
final class PhotoSession<Image, Source> {
    enum Request {
        PICK(1), CAMERA(2), COPY(3);

        final int code;

        Request(int code) {
            this.code = code;
        }

        static Request from(int code) {
            for (Request kind : values()) if (kind.code == code) return kind;
            return null;
        }
    }

    static final class Selection<I, S> {
        final I image;
        final S source;

        Selection(I image, S source) {
            this.image = Objects.requireNonNull(image);
            this.source = source;
        }
    }

    static final class Handoff<I, S> {
        final Request request;
        final Selection<I, S> copy;

        Handoff(Request request, Selection<I, S> copy) {
            this.request = request;
            this.copy = copy;
        }
    }

    private Handoff<Image, Source> pending;
    private Selection<Image, Source> offer;
    private Selection<Image, Source> confirmed;
    private Image base, shown;

    boolean available() {
        return pending == null && offer == null;
    }

    boolean begin(Request request) {
        if (request == null || !available() || (request == Request.COPY && shown == null)) return false;
        pending = new Handoff<>(request, request == Request.COPY
                ? new Selection<>(shown, confirmed.source) : null);
        return true;
    }

    int pendingCode() {
        return pending == null ? 0 : pending.request.code;
    }

    void restorePending(int code) {
        Request request = Request.from(code);
        if (request != null && available() && confirmed == null) {
            // A restored callback has a known owner, not a restored image or write authorization.
            pending = new Handoff<>(request, null);
        }
    }

    Handoff<Image, Source> finish(int code) {
        if (pending == null || pending.request.code != code) return null;
        Handoff<Image, Source> result = pending;
        pending = null;
        return result;
    }

    static <S> S singleSource(S data, int count, S item) {
        if (count < 0 || count > 1) throw new IllegalArgumentException();
        if (count == 0) return Objects.requireNonNull(data);
        if (item == null || (data != null && !Objects.equals(data, item))) throw new IllegalArgumentException();
        return item;
    }

    Selection<Image, Source> stage(Image image, Source source) {
        if (!available()) return null;
        offer = new Selection<>(image, source);
        return offer;
    }

    boolean confirm(Selection<Image, Source> candidate) {
        if (candidate == null || offer != candidate) return false;
        offer = null;
        confirmed = candidate;
        base = shown = candidate.image;
        return true;
    }

    void cancel(Selection<Image, Source> candidate) {
        if (offer == candidate) offer = null;
    }

    Image shown() {
        return shown;
    }

    Image base() {
        return base;
    }

    boolean crop(Image source, Image result) {
        if (!available() || source == null || shown != source || result == null) return false;
        base = shown = result;
        return true;
    }

    boolean filter(Image source, Image result) {
        if (!available() || source == null || base != source || result == null) return false;
        shown = result;
        return true;
    }

    void reset() {
        if (available() && confirmed != null) base = shown = confirmed.image;
    }
}
