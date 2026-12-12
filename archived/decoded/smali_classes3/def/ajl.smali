.class public abstract Ldef/ajl;
.super Ldef/ajm;
.source "AdapterViewNothingSelectionEvent.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ldef/ajm;-><init>()V

    return-void
.end method

.method public static a(Landroid/widget/AdapterView;)Ldef/ajm;
    .locals 1
    .param p0    # Landroid/widget/AdapterView;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)",
            "Ldef/ajm;"
        }
    .end annotation

    .line 12
    new-instance v0, Ldef/ajt;

    invoke-direct {v0, p0}, Ldef/ajt;-><init>(Landroid/widget/AdapterView;)V

    return-object v0
.end method
