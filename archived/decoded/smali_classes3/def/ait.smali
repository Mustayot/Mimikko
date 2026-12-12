.class public abstract Ldef/ait;
.super Ljava/lang/Object;
.source "ViewScrollChangeEvent.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/view/View;IIII)Ldef/ait;
    .locals 7
    .param p0    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 19
    new-instance v6, Ldef/ahs;

    move-object v0, v6

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Ldef/ahs;-><init>(Landroid/view/View;IIII)V

    return-object v6
.end method


# virtual methods
.method public abstract OD()Landroid/view/View;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end method

.method public abstract OO()I
.end method

.method public abstract OP()I
.end method

.method public abstract OQ()I
.end method

.method public abstract OR()I
.end method
