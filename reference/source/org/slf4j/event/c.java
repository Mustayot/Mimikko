package org.slf4j.event;

import def.ckn;

/* compiled from: LoggingEvent.java */
/* loaded from: classes2.dex */
public interface c {
    Level baA();

    ckn baB();

    String baC();

    Object[] baD();

    String getLoggerName();

    String getMessage();

    Throwable getThrowable();

    long getTimeStamp();
}
