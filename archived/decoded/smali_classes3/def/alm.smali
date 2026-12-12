.class public abstract Ldef/alm;
.super Ljava/lang/Object;
.source "TextViewEditorActionEvent.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Ldef/alm;
    .locals 1
    .param p0    # Landroid/widget/TextView;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/KeyEvent;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 16
    new-instance v0, Ldef/akb;

    invoke-direct {v0, p0, p1, p2}, Ldef/akb;-><init>(Landroid/widget/TextView;ILandroid/view/KeyEvent;)V

    return-object v0
.end method


# virtual methods
.method public abstract Pn()Landroid/widget/TextView;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end method

.method public abstract Pr()I
.end method

.method public abstract Ps()Landroid/view/KeyEvent;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end method
