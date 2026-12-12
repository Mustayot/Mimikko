.class public abstract Ldef/ckt;
.super Ldef/cky;
.source "MarkerIgnoringBase.java"

# interfaces
.implements Ldef/ckk;


# static fields
.field private static final serialVersionUID:J = 0x7d83b1554e5d279bL


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ldef/cky;-><init>()V

    return-void
.end method


# virtual methods
.method public debug(Ldef/ckn;Ljava/lang/String;)V
    .locals 0

    .line 71
    invoke-virtual {p0, p2}, Ldef/ckt;->debug(Ljava/lang/String;)V

    return-void
.end method

.method public debug(Ldef/ckn;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 75
    invoke-virtual {p0, p2, p3}, Ldef/ckt;->debug(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public debug(Ldef/ckn;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 79
    invoke-virtual {p0, p2, p3, p4}, Ldef/ckt;->debug(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public debug(Ldef/ckn;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 87
    invoke-virtual {p0, p2, p3}, Ldef/ckt;->debug(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public varargs debug(Ldef/ckn;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 83
    invoke-virtual {p0, p2, p3}, Ldef/ckt;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public error(Ldef/ckn;Ljava/lang/String;)V
    .locals 0

    .line 143
    invoke-virtual {p0, p2}, Ldef/ckt;->error(Ljava/lang/String;)V

    return-void
.end method

.method public error(Ldef/ckn;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 147
    invoke-virtual {p0, p2, p3}, Ldef/ckt;->error(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public error(Ldef/ckn;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 151
    invoke-virtual {p0, p2, p3, p4}, Ldef/ckt;->error(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public error(Ldef/ckn;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 159
    invoke-virtual {p0, p2, p3}, Ldef/ckt;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public varargs error(Ldef/ckn;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 155
    invoke-virtual {p0, p2, p3}, Ldef/ckt;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic getName()Ljava/lang/String;
    .locals 1

    .line 38
    invoke-super {p0}, Ldef/cky;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public info(Ldef/ckn;Ljava/lang/String;)V
    .locals 0

    .line 95
    invoke-virtual {p0, p2}, Ldef/ckt;->info(Ljava/lang/String;)V

    return-void
.end method

.method public info(Ldef/ckn;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 99
    invoke-virtual {p0, p2, p3}, Ldef/ckt;->info(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public info(Ldef/ckn;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 103
    invoke-virtual {p0, p2, p3, p4}, Ldef/ckt;->info(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public info(Ldef/ckn;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 111
    invoke-virtual {p0, p2, p3}, Ldef/ckt;->info(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public varargs info(Ldef/ckn;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 107
    invoke-virtual {p0, p2, p3}, Ldef/ckt;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public isDebugEnabled(Ldef/ckn;)Z
    .locals 0

    .line 67
    invoke-virtual {p0}, Ldef/ckt;->isDebugEnabled()Z

    move-result p1

    return p1
.end method

.method public isErrorEnabled(Ldef/ckn;)Z
    .locals 0

    .line 139
    invoke-virtual {p0}, Ldef/ckt;->isErrorEnabled()Z

    move-result p1

    return p1
.end method

.method public isInfoEnabled(Ldef/ckn;)Z
    .locals 0

    .line 91
    invoke-virtual {p0}, Ldef/ckt;->isInfoEnabled()Z

    move-result p1

    return p1
.end method

.method public isTraceEnabled(Ldef/ckn;)Z
    .locals 0

    .line 43
    invoke-virtual {p0}, Ldef/ckt;->isTraceEnabled()Z

    move-result p1

    return p1
.end method

.method public isWarnEnabled(Ldef/ckn;)Z
    .locals 0

    .line 115
    invoke-virtual {p0}, Ldef/ckt;->isWarnEnabled()Z

    move-result p1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/ckt;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public trace(Ldef/ckn;Ljava/lang/String;)V
    .locals 0

    .line 47
    invoke-virtual {p0, p2}, Ldef/ckt;->trace(Ljava/lang/String;)V

    return-void
.end method

.method public trace(Ldef/ckn;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 51
    invoke-virtual {p0, p2, p3}, Ldef/ckt;->trace(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public trace(Ldef/ckn;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 55
    invoke-virtual {p0, p2, p3, p4}, Ldef/ckt;->trace(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public trace(Ldef/ckn;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 63
    invoke-virtual {p0, p2, p3}, Ldef/ckt;->trace(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public varargs trace(Ldef/ckn;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 59
    invoke-virtual {p0, p2, p3}, Ldef/ckt;->trace(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public warn(Ldef/ckn;Ljava/lang/String;)V
    .locals 0

    .line 119
    invoke-virtual {p0, p2}, Ldef/ckt;->warn(Ljava/lang/String;)V

    return-void
.end method

.method public warn(Ldef/ckn;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 123
    invoke-virtual {p0, p2, p3}, Ldef/ckt;->warn(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public warn(Ldef/ckn;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 127
    invoke-virtual {p0, p2, p3, p4}, Ldef/ckt;->warn(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public warn(Ldef/ckn;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 135
    invoke-virtual {p0, p2, p3}, Ldef/ckt;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public varargs warn(Ldef/ckn;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 131
    invoke-virtual {p0, p2, p3}, Ldef/ckt;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
