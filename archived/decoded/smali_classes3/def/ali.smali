.class public abstract Ldef/ali;
.super Ljava/lang/Object;
.source "TextViewAfterTextChangeEvent.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/widget/TextView;Landroid/text/Editable;)Ldef/ali;
    .locals 1
    .param p0    # Landroid/widget/TextView;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/text/Editable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 22
    new-instance v0, Ldef/ajz;

    invoke-direct {v0, p0, p1}, Ldef/ajz;-><init>(Landroid/widget/TextView;Landroid/text/Editable;)V

    return-object v0
.end method


# virtual methods
.method public abstract Pn()Landroid/widget/TextView;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end method

.method public abstract Po()Landroid/text/Editable;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end method
