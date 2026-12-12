.class public Lorg/slf4j/event/d;
.super Ljava/lang/Object;
.source "SubstituteLoggingEvent.java"

# interfaces
.implements Lorg/slf4j/event/c;


# instance fields
.field efA:[Ljava/lang/Object;

.field eft:Ldef/ckz;

.field efw:Lorg/slf4j/event/Level;

.field efx:Ldef/ckn;

.field efy:Ljava/lang/String;

.field efz:Ljava/lang/String;

.field message:Ljava/lang/String;

.field throwable:Ljava/lang/Throwable;

.field timeStamp:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public T(Ljava/lang/Throwable;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lorg/slf4j/event/d;->throwable:Ljava/lang/Throwable;

    return-void
.end method

.method public a(Ldef/ckn;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lorg/slf4j/event/d;->efx:Ldef/ckn;

    return-void
.end method

.method public a(Ldef/ckz;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lorg/slf4j/event/d;->eft:Ldef/ckz;

    return-void
.end method

.method public a(Lorg/slf4j/event/Level;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lorg/slf4j/event/d;->efw:Lorg/slf4j/event/Level;

    return-void
.end method

.method public az([Ljava/lang/Object;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lorg/slf4j/event/d;->efA:[Ljava/lang/Object;

    return-void
.end method

.method public baA()Lorg/slf4j/event/Level;
    .locals 1

    .line 19
    iget-object v0, p0, Lorg/slf4j/event/d;->efw:Lorg/slf4j/event/Level;

    return-object v0
.end method

.method public baB()Ldef/ckn;
    .locals 1

    .line 27
    iget-object v0, p0, Lorg/slf4j/event/d;->efx:Ldef/ckn;

    return-object v0
.end method

.method public baC()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lorg/slf4j/event/d;->efz:Ljava/lang/String;

    return-object v0
.end method

.method public baD()[Ljava/lang/Object;
    .locals 1

    .line 59
    iget-object v0, p0, Lorg/slf4j/event/d;->efA:[Ljava/lang/Object;

    return-object v0
.end method

.method public baE()Ldef/ckz;
    .locals 1

    .line 43
    iget-object v0, p0, Lorg/slf4j/event/d;->eft:Ldef/ckz;

    return-object v0
.end method

.method public getLoggerName()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lorg/slf4j/event/d;->efy:Ljava/lang/String;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lorg/slf4j/event/d;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getThrowable()Ljava/lang/Throwable;
    .locals 1

    .line 83
    iget-object v0, p0, Lorg/slf4j/event/d;->throwable:Ljava/lang/Throwable;

    return-object v0
.end method

.method public getTimeStamp()J
    .locals 2

    .line 67
    iget-wide v0, p0, Lorg/slf4j/event/d;->timeStamp:J

    return-wide v0
.end method

.method public pM(Ljava/lang/String;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lorg/slf4j/event/d;->efz:Ljava/lang/String;

    return-void
.end method

.method public setLoggerName(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lorg/slf4j/event/d;->efy:Ljava/lang/String;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lorg/slf4j/event/d;->message:Ljava/lang/String;

    return-void
.end method

.method public setTimeStamp(J)V
    .locals 0

    .line 71
    iput-wide p1, p0, Lorg/slf4j/event/d;->timeStamp:J

    return-void
.end method
