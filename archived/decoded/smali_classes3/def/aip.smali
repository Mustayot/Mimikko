.class public abstract Ldef/aip;
.super Ljava/lang/Object;
.source "ViewLayoutChangeEvent.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/view/View;IIIIIIII)Ldef/aip;
    .locals 11
    .param p0    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 20
    new-instance v10, Ldef/ahr;

    move-object v0, v10

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Ldef/ahr;-><init>(Landroid/view/View;IIIIIIII)V

    return-object v10
.end method


# virtual methods
.method public abstract OD()Landroid/view/View;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end method

.method public abstract OG()I
.end method

.method public abstract OH()I
.end method

.method public abstract OI()I
.end method

.method public abstract OJ()I
.end method

.method public abstract OK()I
.end method

.method public abstract OL()I
.end method

.method public abstract OM()I
.end method

.method public abstract ON()I
.end method
