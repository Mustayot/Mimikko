package com.liulishuo.filedownloader.event;

/* loaded from: classes.dex */
public class DownloadServiceConnectChangedEvent extends c {
    public static final String ID = "event.service.connect.changed";
    private final ConnectStatus bzl;
    private final Class<?> bzm;

    public enum ConnectStatus {
        connected,
        disconnected,
        lost
    }

    public DownloadServiceConnectChangedEvent(ConnectStatus connectStatus, Class<?> cls) {
        super(ID);
        this.bzl = connectStatus;
        this.bzm = cls;
    }

    public ConnectStatus Ux() {
        return this.bzl;
    }

    public boolean U(Class<?> cls) {
        return this.bzm != null && this.bzm.getName().equals(cls.getName());
    }
}
