package com.mimikko.mimikkoui.note.model.entity;

/* loaded from: classes2.dex */
public class NoteContentEntity {
    private String content;
    private Long id;

    public NoteContentEntity(Long l, String str) {
        this.id = l;
        this.content = str;
    }

    public NoteContentEntity() {
    }

    public String toString() {
        return "NoteContentEntity{id=" + this.id + ", content='" + this.content + "'}";
    }

    public Long getId() {
        return this.id;
    }

    public void setId(long j) {
        this.id = Long.valueOf(j);
    }

    public String getContent() {
        return this.content;
    }

    public void setContent(String str) {
        this.content = str;
    }

    public void setId(Long l) {
        this.id = l;
    }
}
