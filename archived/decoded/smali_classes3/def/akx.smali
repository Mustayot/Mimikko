.class public final Ldef/akx;
.super Ljava/lang/Object;
.source "RxTextView.java"


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 277
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "No instances."

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public static a(Landroid/widget/TextView;Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;
    .locals 1
    .param p0    # Landroid/widget/TextView;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lio/reactivex/functions/Predicate;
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
            "Landroid/widget/TextView;",
            "Lio/reactivex/functions/Predicate<",
            "-",
            "Ljava/lang/Integer;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 51
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "handled == null"

    .line 52
    invoke-static {p1, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    new-instance v0, Ldef/alo;

    invoke-direct {v0, p0, p1}, Ldef/alo;-><init>(Landroid/widget/TextView;Lio/reactivex/functions/Predicate;)V

    return-object v0
.end method

.method public static b(Landroid/widget/TextView;)Lio/reactivex/Observable;
    .locals 1
    .param p0    # Landroid/widget/TextView;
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
            "Landroid/widget/TextView;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 32
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    sget-object v0, Lcom/jakewharton/rxbinding2/internal/a;->bpi:Lio/reactivex/functions/Predicate;

    invoke-static {p0, v0}, Ldef/akx;->a(Landroid/widget/TextView;Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/widget/TextView;Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;
    .locals 1
    .param p0    # Landroid/widget/TextView;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lio/reactivex/functions/Predicate;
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
            "Landroid/widget/TextView;",
            "Lio/reactivex/functions/Predicate<",
            "-",
            "Ldef/alm;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Ldef/alm;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 86
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "handled == null"

    .line 87
    invoke-static {p1, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    new-instance v0, Ldef/aln;

    invoke-direct {v0, p0, p1}, Ldef/aln;-><init>(Landroid/widget/TextView;Lio/reactivex/functions/Predicate;)V

    return-object v0
.end method

.method public static c(Landroid/widget/TextView;)Lio/reactivex/Observable;
    .locals 1
    .param p0    # Landroid/widget/TextView;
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
            "Landroid/widget/TextView;",
            ")",
            "Lio/reactivex/Observable<",
            "Ldef/alm;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 67
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    sget-object v0, Lcom/jakewharton/rxbinding2/internal/a;->bpi:Lio/reactivex/functions/Predicate;

    invoke-static {p0, v0}, Ldef/akx;->b(Landroid/widget/TextView;Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static d(Landroid/widget/TextView;)Ldef/ahj;
    .locals 1
    .param p0    # Landroid/widget/TextView;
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
            "Landroid/widget/TextView;",
            ")",
            "Ldef/ahj<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 107
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 108
    new-instance v0, Ldef/alr;

    invoke-direct {v0, p0}, Ldef/alr;-><init>(Landroid/widget/TextView;)V

    return-object v0
.end method

.method public static e(Landroid/widget/TextView;)Ldef/ahj;
    .locals 1
    .param p0    # Landroid/widget/TextView;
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
            "Landroid/widget/TextView;",
            ")",
            "Ldef/ahj<",
            "Ldef/alp;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 128
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    new-instance v0, Ldef/alq;

    invoke-direct {v0, p0}, Ldef/alq;-><init>(Landroid/widget/TextView;)V

    return-object v0
.end method

.method public static f(Landroid/widget/TextView;)Ldef/ahj;
    .locals 1
    .param p0    # Landroid/widget/TextView;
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
            "Landroid/widget/TextView;",
            ")",
            "Ldef/ahj<",
            "Ldef/alk;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 143
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 144
    new-instance v0, Ldef/all;

    invoke-direct {v0, p0}, Ldef/all;-><init>(Landroid/widget/TextView;)V

    return-object v0
.end method

.method public static g(Landroid/widget/TextView;)Ldef/ahj;
    .locals 1
    .param p0    # Landroid/widget/TextView;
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
            "Landroid/widget/TextView;",
            ")",
            "Ldef/ahj<",
            "Ldef/ali;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 159
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 160
    new-instance v0, Ldef/alj;

    invoke-direct {v0, p0}, Ldef/alj;-><init>(Landroid/widget/TextView;)V

    return-object v0
.end method

.method public static h(Landroid/widget/TextView;)Lio/reactivex/functions/Consumer;
    .locals 1
    .param p0    # Landroid/widget/TextView;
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
            "Landroid/widget/TextView;",
            ")",
            "Lio/reactivex/functions/Consumer<",
            "-",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 171
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 172
    new-instance v0, Ldef/akx$1;

    invoke-direct {v0, p0}, Ldef/akx$1;-><init>(Landroid/widget/TextView;)V

    return-object v0
.end method

.method public static i(Landroid/widget/TextView;)Lio/reactivex/functions/Consumer;
    .locals 1
    .param p0    # Landroid/widget/TextView;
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
            "Landroid/widget/TextView;",
            ")",
            "Lio/reactivex/functions/Consumer<",
            "-",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 187
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 188
    new-instance v0, Ldef/akx$2;

    invoke-direct {v0, p0}, Ldef/akx$2;-><init>(Landroid/widget/TextView;)V

    return-object v0
.end method

.method public static j(Landroid/widget/TextView;)Lio/reactivex/functions/Consumer;
    .locals 1
    .param p0    # Landroid/widget/TextView;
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
            "Landroid/widget/TextView;",
            ")",
            "Lio/reactivex/functions/Consumer<",
            "-",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 203
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 204
    new-instance v0, Ldef/akx$3;

    invoke-direct {v0, p0}, Ldef/akx$3;-><init>(Landroid/widget/TextView;)V

    return-object v0
.end method

.method public static k(Landroid/widget/TextView;)Lio/reactivex/functions/Consumer;
    .locals 1
    .param p0    # Landroid/widget/TextView;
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
            "Landroid/widget/TextView;",
            ")",
            "Lio/reactivex/functions/Consumer<",
            "-",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 219
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 220
    new-instance v0, Ldef/akx$4;

    invoke-direct {v0, p0}, Ldef/akx$4;-><init>(Landroid/widget/TextView;)V

    return-object v0
.end method

.method public static l(Landroid/widget/TextView;)Lio/reactivex/functions/Consumer;
    .locals 1
    .param p0    # Landroid/widget/TextView;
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
            "Landroid/widget/TextView;",
            ")",
            "Lio/reactivex/functions/Consumer<",
            "-",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 235
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 236
    new-instance v0, Ldef/akx$5;

    invoke-direct {v0, p0}, Ldef/akx$5;-><init>(Landroid/widget/TextView;)V

    return-object v0
.end method

.method public static m(Landroid/widget/TextView;)Lio/reactivex/functions/Consumer;
    .locals 1
    .param p0    # Landroid/widget/TextView;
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
            "Landroid/widget/TextView;",
            ")",
            "Lio/reactivex/functions/Consumer<",
            "-",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 251
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 252
    new-instance v0, Ldef/akx$6;

    invoke-direct {v0, p0}, Ldef/akx$6;-><init>(Landroid/widget/TextView;)V

    return-object v0
.end method

.method public static n(Landroid/widget/TextView;)Lio/reactivex/functions/Consumer;
    .locals 1
    .param p0    # Landroid/widget/TextView;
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
            "Landroid/widget/TextView;",
            ")",
            "Lio/reactivex/functions/Consumer<",
            "-",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 267
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 268
    new-instance v0, Ldef/akx$7;

    invoke-direct {v0, p0}, Ldef/akx$7;-><init>(Landroid/widget/TextView;)V

    return-object v0
.end method
