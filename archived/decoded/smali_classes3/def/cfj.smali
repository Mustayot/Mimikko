.class public Ldef/cfj;
.super Ljava/lang/Object;
.source "PointcutExpressionImpl.java"

# interfaces
.implements Lorg/aspectj/lang/reflect/z;


# instance fields
.field private eax:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Ldef/cfj;->eax:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public aWi()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Ldef/cfj;->eax:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 31
    invoke-virtual {p0}, Ldef/cfj;->aWi()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
