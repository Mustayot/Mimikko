.class public Ldef/cez;
.super Ljava/lang/Object;
.source "DeclareErrorOrWarningImpl.java"

# interfaces
.implements Lorg/aspectj/lang/reflect/h;


# instance fields
.field private dZW:Lorg/aspectj/lang/reflect/c;

.field private daA:Z

.field private eab:Lorg/aspectj/lang/reflect/z;

.field private msg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ZLorg/aspectj/lang/reflect/c;)V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ldef/cfj;

    invoke-direct {v0, p1}, Ldef/cfj;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ldef/cez;->eab:Lorg/aspectj/lang/reflect/z;

    .line 31
    iput-object p2, p0, Ldef/cez;->msg:Ljava/lang/String;

    .line 32
    iput-boolean p3, p0, Ldef/cez;->daA:Z

    .line 33
    iput-object p4, p0, Ldef/cez;->dZW:Lorg/aspectj/lang/reflect/c;

    return-void
.end method


# virtual methods
.method public aVp()Lorg/aspectj/lang/reflect/c;
    .locals 1

    .line 36
    iget-object v0, p0, Ldef/cez;->dZW:Lorg/aspectj/lang/reflect/c;

    return-object v0
.end method

.method public aVt()Lorg/aspectj/lang/reflect/z;
    .locals 1

    .line 42
    iget-object v0, p0, Ldef/cez;->eab:Lorg/aspectj/lang/reflect/z;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Ldef/cez;->msg:Ljava/lang/String;

    return-object v0
.end method

.method public isError()Z
    .locals 1

    .line 56
    iget-boolean v0, p0, Ldef/cez;->daA:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 60
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "declare "

    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 62
    invoke-virtual {p0}, Ldef/cez;->isError()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "error : "

    goto :goto_0

    :cond_0
    const-string v1, "warning : "

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 63
    invoke-virtual {p0}, Ldef/cez;->aVt()Lorg/aspectj/lang/reflect/z;

    move-result-object v1

    invoke-interface {v1}, Lorg/aspectj/lang/reflect/z;->aWi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " : "

    .line 64
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "\""

    .line 65
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 66
    invoke-virtual {p0}, Ldef/cez;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "\""

    .line 67
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 68
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
