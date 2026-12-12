.class public Ldef/cfo;
.super Ljava/lang/Object;
.source "TypePatternImpl.java"

# interfaces
.implements Lorg/aspectj/lang/reflect/ac;


# instance fields
.field private eaC:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Ldef/cfo;->eaC:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public aWi()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Ldef/cfo;->eaC:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 35
    invoke-virtual {p0}, Ldef/cfo;->aWi()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
