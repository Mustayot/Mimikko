.class public final Ldef/aku;
.super Ljava/lang/Object;
.source "RxSearchView.java"


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "No instances."

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public static a(Landroid/widget/SearchView;)Ldef/ahj;
    .locals 1
    .param p0    # Landroid/widget/SearchView;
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
            "Landroid/widget/SearchView;",
            ")",
            "Ldef/ahj<",
            "Ldef/alb;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 29
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    new-instance v0, Ldef/akz;

    invoke-direct {v0, p0}, Ldef/akz;-><init>(Landroid/widget/SearchView;)V

    return-object v0
.end method

.method public static a(Landroid/widget/SearchView;Z)Lio/reactivex/functions/Consumer;
    .locals 1
    .param p0    # Landroid/widget/SearchView;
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
            "Landroid/widget/SearchView;",
            "Z)",
            "Lio/reactivex/functions/Consumer<",
            "-",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 58
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    new-instance v0, Ldef/aku$1;

    invoke-direct {v0, p0, p1}, Ldef/aku$1;-><init>(Landroid/widget/SearchView;Z)V

    return-object v0
.end method

.method public static b(Landroid/widget/SearchView;)Ldef/ahj;
    .locals 1
    .param p0    # Landroid/widget/SearchView;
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
            "Landroid/widget/SearchView;",
            ")",
            "Ldef/ahj<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 43
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    new-instance v0, Ldef/ala;

    invoke-direct {v0, p0}, Ldef/ala;-><init>(Landroid/widget/SearchView;)V

    return-object v0
.end method
