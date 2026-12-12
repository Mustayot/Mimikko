.class public abstract Ldef/byz;
.super Ljava/lang/Object;
.source "CallableReference.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Lkotlin/reflect/b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/byz$a;
    }
.end annotation


# static fields
.field public static final NO_RECEIVER:Ljava/lang/Object;
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation
.end field


# instance fields
.field private transient dPr:Lkotlin/reflect/b;

.field protected final receiver:Ljava/lang/Object;
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 47
    invoke-static {}, Ldef/byz$a;->access$000()Ldef/byz$a;

    move-result-object v0

    sput-object v0, Ldef/byz;->NO_RECEIVER:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 59
    sget-object v0, Ldef/byz;->NO_RECEIVER:Ljava/lang/Object;

    invoke-direct {p0, v0}, Ldef/byz;-><init>(Ljava/lang/Object;)V

    return-void
.end method

.method protected constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Ldef/byz;->receiver:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public varargs call([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 149
    invoke-virtual {p0}, Ldef/byz;->getReflected()Lkotlin/reflect/b;

    move-result-object v0

    invoke-interface {v0, p1}, Lkotlin/reflect/b;->call([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public callBy(Ljava/util/Map;)Ljava/lang/Object;
    .locals 1

    .line 154
    invoke-virtual {p0}, Ldef/byz;->getReflected()Lkotlin/reflect/b;

    move-result-object v0

    invoke-interface {v0, p1}, Lkotlin/reflect/b;->callBy(Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public compute()Lkotlin/reflect/b;
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 76
    iget-object v0, p0, Ldef/byz;->dPr:Lkotlin/reflect/b;

    if-nez v0, :cond_0

    .line 78
    invoke-virtual {p0}, Ldef/byz;->computeReflected()Lkotlin/reflect/b;

    move-result-object v0

    .line 79
    iput-object v0, p0, Ldef/byz;->dPr:Lkotlin/reflect/b;

    :cond_0
    return-object v0
.end method

.method protected abstract computeReflected()Lkotlin/reflect/b;
.end method

.method public getAnnotations()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/annotation/Annotation;",
            ">;"
        }
    .end annotation

    .line 138
    invoke-virtual {p0}, Ldef/byz;->getReflected()Lkotlin/reflect/b;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/reflect/b;->getAnnotations()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getBoundReceiver()Ljava/lang/Object;
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 71
    iget-object v0, p0, Ldef/byz;->receiver:Ljava/lang/Object;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 108
    new-instance v0, Ljava/lang/AbstractMethodError;

    invoke-direct {v0}, Ljava/lang/AbstractMethodError;-><init>()V

    throw v0
.end method

.method public getOwner()Lkotlin/reflect/e;
    .locals 1

    .line 100
    new-instance v0, Ljava/lang/AbstractMethodError;

    invoke-direct {v0}, Ljava/lang/AbstractMethodError;-><init>()V

    throw v0
.end method

.method public getParameters()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lkotlin/reflect/KParameter;",
            ">;"
        }
    .end annotation

    .line 128
    invoke-virtual {p0}, Ldef/byz;->getReflected()Lkotlin/reflect/b;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/reflect/b;->getParameters()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected getReflected()Lkotlin/reflect/b;
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 86
    invoke-virtual {p0}, Ldef/byz;->compute()Lkotlin/reflect/b;

    move-result-object v0

    if-eq v0, p0, :cond_0

    return-object v0

    .line 88
    :cond_0
    new-instance v0, Ldef/bxh;

    invoke-direct {v0}, Ldef/bxh;-><init>()V

    throw v0
.end method

.method public getReturnType()Lkotlin/reflect/o;
    .locals 1

    .line 133
    invoke-virtual {p0}, Ldef/byz;->getReflected()Lkotlin/reflect/b;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/reflect/b;->getReturnType()Lkotlin/reflect/o;

    move-result-object v0

    return-object v0
.end method

.method public getSignature()Ljava/lang/String;
    .locals 1

    .line 120
    new-instance v0, Ljava/lang/AbstractMethodError;

    invoke-direct {v0}, Ljava/lang/AbstractMethodError;-><init>()V

    throw v0
.end method

.method public getTypeParameters()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lkotlin/reflect/p;",
            ">;"
        }
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 144
    invoke-virtual {p0}, Ldef/byz;->getReflected()Lkotlin/reflect/b;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/reflect/b;->getTypeParameters()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getVisibility()Lkotlin/reflect/KVisibility;
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 160
    invoke-virtual {p0}, Ldef/byz;->getReflected()Lkotlin/reflect/b;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/reflect/b;->getVisibility()Lkotlin/reflect/KVisibility;

    move-result-object v0

    return-object v0
.end method

.method public isAbstract()Z
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 178
    invoke-virtual {p0}, Ldef/byz;->getReflected()Lkotlin/reflect/b;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/reflect/b;->isAbstract()Z

    move-result v0

    return v0
.end method

.method public isFinal()Z
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 166
    invoke-virtual {p0}, Ldef/byz;->getReflected()Lkotlin/reflect/b;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/reflect/b;->isFinal()Z

    move-result v0

    return v0
.end method

.method public isOpen()Z
    .locals 1
    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 172
    invoke-virtual {p0}, Ldef/byz;->getReflected()Lkotlin/reflect/b;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/reflect/b;->isOpen()Z

    move-result v0

    return v0
.end method
