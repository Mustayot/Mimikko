.class public final Ldef/aks;
.super Ljava/lang/Object;
.source "RxRadioGroup.java"


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "No instances."

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public static a(Landroid/widget/RadioGroup;)Ldef/ahj;
    .locals 1
    .param p0    # Landroid/widget/RadioGroup;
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
            "Landroid/widget/RadioGroup;",
            ")",
            "Ldef/ahj<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 22
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    new-instance v0, Ldef/akg;

    invoke-direct {v0, p0}, Ldef/akg;-><init>(Landroid/widget/RadioGroup;)V

    return-object v0
.end method

.method public static b(Landroid/widget/RadioGroup;)Lio/reactivex/functions/Consumer;
    .locals 1
    .param p0    # Landroid/widget/RadioGroup;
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
            "Landroid/widget/RadioGroup;",
            ")",
            "Lio/reactivex/functions/Consumer<",
            "-",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "view == null"

    .line 35
    invoke-static {p0, v0}, Lcom/jakewharton/rxbinding2/internal/c;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    new-instance v0, Ldef/aks$1;

    invoke-direct {v0, p0}, Ldef/aks$1;-><init>(Landroid/widget/RadioGroup;)V

    return-object v0
.end method
