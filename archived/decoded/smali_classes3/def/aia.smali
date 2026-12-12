.class public final Ldef/aia;
.super Ljava/lang/Object;
.source "RxViewGroup.java"


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "No instances."

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public static g(Landroid/view/ViewGroup;)Lio/reactivex/Observable;
    .locals 1
    .param p0    # Landroid/view/ViewGroup;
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
            "Landroid/view/ViewGroup;",
            ")",
            "Lio/reactivex/Observable<",
            "Ldef/aij;",
            ">;"
        }
    .end annotation

    const-string v0, "viewGroup == null"

    .line 23
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    new-instance v0, Ldef/aik;

    invoke-direct {v0, p0}, Ldef/aik;-><init>(Landroid/view/ViewGroup;)V

    return-object v0
.end method
