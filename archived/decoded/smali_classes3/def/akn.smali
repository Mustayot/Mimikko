.class public final Ldef/akn;
.super Ljava/lang/Object;
.source "RxAutoCompleteTextView.java"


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

.method public static a(Landroid/widget/AutoCompleteTextView;)Lio/reactivex/Observable;
    .locals 1
    .param p0    # Landroid/widget/AutoCompleteTextView;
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
            "Landroid/widget/AutoCompleteTextView;",
            ")",
            "Lio/reactivex/Observable<",
            "Ldef/ajd;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 25
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    new-instance v0, Ldef/ajo;

    invoke-direct {v0, p0}, Ldef/ajo;-><init>(Landroid/widget/AutoCompleteTextView;)V

    return-object v0
.end method

.method public static b(Landroid/widget/AutoCompleteTextView;)Lio/reactivex/functions/Consumer;
    .locals 1
    .param p0    # Landroid/widget/AutoCompleteTextView;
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
            "Landroid/widget/AutoCompleteTextView;",
            ")",
            "Lio/reactivex/functions/Consumer<",
            "-",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 40
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    new-instance v0, Ldef/akn$1;

    invoke-direct {v0, p0}, Ldef/akn$1;-><init>(Landroid/widget/AutoCompleteTextView;)V

    return-object v0
.end method

.method public static c(Landroid/widget/AutoCompleteTextView;)Lio/reactivex/functions/Consumer;
    .locals 1
    .param p0    # Landroid/widget/AutoCompleteTextView;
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
            "Landroid/widget/AutoCompleteTextView;",
            ")",
            "Lio/reactivex/functions/Consumer<",
            "-",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 58
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    new-instance v0, Ldef/akn$2;

    invoke-direct {v0, p0}, Ldef/akn$2;-><init>(Landroid/widget/AutoCompleteTextView;)V

    return-object v0
.end method
