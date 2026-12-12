.class public Ldef/oc;
.super Ljava/lang/Object;
.source "ModelCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/oc$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<A:",
        "Ljava/lang/Object;",
        "B:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final aBd:I = 0xfa


# instance fields
.field private final aDL:Ldef/ru;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ru<",
            "Ldef/oc$a<",
            "TA;>;TB;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    const-wide/16 v0, 0xfa

    .line 27
    invoke-direct {p0, v0, v1}, Ldef/oc;-><init>(J)V

    return-void
.end method

.method public constructor <init>(J)V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ldef/oc$1;

    invoke-direct {v0, p0, p1, p2}, Ldef/oc$1;-><init>(Ldef/oc;J)V

    iput-object v0, p0, Ldef/oc;->aDL:Ldef/ru;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;IILjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TA;IITB;)V"
        }
    .end annotation

    .line 64
    invoke-static {p1, p2, p3}, Ldef/oc$a;->d(Ljava/lang/Object;II)Ldef/oc$a;

    move-result-object p1

    .line 65
    iget-object p2, p0, Ldef/oc;->aDL:Ldef/ru;

    invoke-virtual {p2, p1, p4}, Ldef/ru;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public c(Ljava/lang/Object;II)Ljava/lang/Object;
    .locals 0
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TA;II)TB;"
        }
    .end annotation

    .line 49
    invoke-static {p1, p2, p3}, Ldef/oc$a;->d(Ljava/lang/Object;II)Ldef/oc$a;

    move-result-object p1

    .line 50
    iget-object p2, p0, Ldef/oc;->aDL:Ldef/ru;

    invoke-virtual {p2, p1}, Ldef/ru;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 51
    invoke-virtual {p1}, Ldef/oc$a;->release()V

    return-object p2
.end method

.method public clear()V
    .locals 1

    .line 72
    iget-object v0, p0, Ldef/oc;->aDL:Ldef/ru;

    invoke-virtual {v0}, Ldef/ru;->vL()V

    return-void
.end method
