.class public final Ldef/akt;
.super Ljava/lang/Object;
.source "RxRatingBar.java"


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "No instances."

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public static a(Landroid/widget/RatingBar;)Ldef/ahj;
    .locals 1
    .param p0    # Landroid/widget/RatingBar;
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
            "Landroid/widget/RatingBar;",
            ")",
            "Ldef/ahj<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 22
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    new-instance v0, Ldef/akj;

    invoke-direct {v0, p0}, Ldef/akj;-><init>(Landroid/widget/RatingBar;)V

    return-object v0
.end method

.method public static b(Landroid/widget/RatingBar;)Ldef/ahj;
    .locals 1
    .param p0    # Landroid/widget/RatingBar;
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
            "Landroid/widget/RatingBar;",
            ")",
            "Ldef/ahj<",
            "Ldef/akh;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 37
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    new-instance v0, Ldef/aki;

    invoke-direct {v0, p0}, Ldef/aki;-><init>(Landroid/widget/RatingBar;)V

    return-object v0
.end method

.method public static c(Landroid/widget/RatingBar;)Lio/reactivex/functions/Consumer;
    .locals 1
    .param p0    # Landroid/widget/RatingBar;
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
            "Landroid/widget/RatingBar;",
            ")",
            "Lio/reactivex/functions/Consumer<",
            "-",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 49
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    new-instance v0, Ldef/akt$1;

    invoke-direct {v0, p0}, Ldef/akt$1;-><init>(Landroid/widget/RatingBar;)V

    return-object v0
.end method

.method public static d(Landroid/widget/RatingBar;)Lio/reactivex/functions/Consumer;
    .locals 1
    .param p0    # Landroid/widget/RatingBar;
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
            "Landroid/widget/RatingBar;",
            ")",
            "Lio/reactivex/functions/Consumer<",
            "-",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 65
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    new-instance v0, Ldef/akt$2;

    invoke-direct {v0, p0}, Ldef/akt$2;-><init>(Landroid/widget/RatingBar;)V

    return-object v0
.end method
