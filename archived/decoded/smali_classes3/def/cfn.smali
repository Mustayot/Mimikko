.class public Ldef/cfn;
.super Ldef/cfh;
.source "TypePatternBasedPerClauseImpl.java"

# interfaces
.implements Lorg/aspectj/lang/reflect/ad;


# instance fields
.field private dZY:Lorg/aspectj/lang/reflect/ac;


# direct methods
.method public constructor <init>(Lorg/aspectj/lang/reflect/PerClauseKind;Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Ldef/cfh;-><init>(Lorg/aspectj/lang/reflect/PerClauseKind;)V

    .line 29
    new-instance p1, Ldef/cfo;

    invoke-direct {p1, p2}, Ldef/cfo;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Ldef/cfn;->dZY:Lorg/aspectj/lang/reflect/ac;

    return-void
.end method


# virtual methods
.method public aVW()Lorg/aspectj/lang/reflect/ac;
    .locals 1

    .line 36
    iget-object v0, p0, Ldef/cfn;->dZY:Lorg/aspectj/lang/reflect/ac;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pertypewithin("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/cfn;->dZY:Lorg/aspectj/lang/reflect/ac;

    invoke-interface {v1}, Lorg/aspectj/lang/reflect/ac;->aWi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
