.class abstract Ldef/cky;
.super Ljava/lang/Object;
.source "NamedLoggerBase.java"

# interfaces
.implements Ldef/ckk;
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x68929dc81c4e557dL


# instance fields
.field protected name:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Ldef/cky;->name:Ljava/lang/String;

    return-object v0
.end method

.method protected readResolve()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/ObjectStreamException;
        }
    .end annotation

    .line 67
    invoke-virtual {p0}, Ldef/cky;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/ckl;->pG(Ljava/lang/String;)Ldef/ckk;

    move-result-object v0

    return-object v0
.end method
