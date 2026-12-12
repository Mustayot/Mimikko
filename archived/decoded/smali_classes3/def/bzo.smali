.class public Ldef/bzo;
.super Ldef/bzn;
.source "FunctionReferenceImpl.java"


# instance fields
.field private final name:Ljava/lang/String;

.field private final owner:Lkotlin/reflect/e;

.field private final signature:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILkotlin/reflect/e;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Ldef/bzn;-><init>(I)V

    .line 28
    iput-object p2, p0, Ldef/bzo;->owner:Lkotlin/reflect/e;

    .line 29
    iput-object p3, p0, Ldef/bzo;->name:Ljava/lang/String;

    .line 30
    iput-object p4, p0, Ldef/bzo;->signature:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Ldef/bzo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getOwner()Lkotlin/reflect/e;
    .locals 1

    .line 35
    iget-object v0, p0, Ldef/bzo;->owner:Lkotlin/reflect/e;

    return-object v0
.end method

.method public getSignature()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Ldef/bzo;->signature:Ljava/lang/String;

    return-object v0
.end method
