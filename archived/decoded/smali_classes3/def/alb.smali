.class public abstract Ldef/alb;
.super Ljava/lang/Object;
.source "SearchViewQueryTextEvent.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/widget/SearchView;Ljava/lang/CharSequence;Z)Ldef/alb;
    .locals 1
    .param p0    # Landroid/widget/SearchView;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/CharSequence;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 13
    new-instance v0, Ldef/ajv;

    invoke-direct {v0, p0, p1, p2}, Ldef/ajv;-><init>(Landroid/widget/SearchView;Ljava/lang/CharSequence;Z)V

    return-object v0
.end method


# virtual methods
.method public abstract Pi()Landroid/widget/SearchView;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end method

.method public abstract Pj()Ljava/lang/CharSequence;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end method

.method public abstract Pk()Z
.end method
