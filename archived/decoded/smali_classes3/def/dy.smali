.class public Ldef/dy;
.super Ljava/lang/Object;
.source "LottieValueCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final hS:Ldef/dq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/dq<",
            "TT;>;"
        }
    .end annotation
.end field

.field private ly:Ldef/af;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "**>;"
        }
    .end annotation
.end field

.field protected value:Ljava/lang/Object;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ldef/dq;

    invoke-direct {v0}, Ldef/dq;-><init>()V

    iput-object v0, p0, Ldef/dy;->hS:Ldef/dq;

    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, Ldef/dy;->value:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ldef/dq;

    invoke-direct {v0}, Ldef/dq;-><init>()V

    iput-object v0, p0, Ldef/dy;->hS:Ldef/dq;

    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, Ldef/dy;->value:Ljava/lang/Object;

    .line 27
    iput-object p1, p0, Ldef/dy;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ldef/dq;)Ljava/lang/Object;
    .locals 0
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/dq<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 37
    iget-object p1, p0, Ldef/dy;->value:Ljava/lang/Object;

    return-object p1
.end method

.method public final b(FFLjava/lang/Object;Ljava/lang/Object;FFF)Ljava/lang/Object;
    .locals 8
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFTT;TT;FFF)TT;"
        }
    .end annotation

    .line 58
    iget-object v0, p0, Ldef/dy;->hS:Ldef/dq;

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    .line 59
    invoke-virtual/range {v0 .. v7}, Ldef/dq;->a(FFLjava/lang/Object;Ljava/lang/Object;FFF)Ldef/dq;

    move-result-object p1

    .line 58
    invoke-virtual {p0, p1}, Ldef/dy;->a(Ldef/dq;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final b(Ldef/af;)V
    .locals 0
    .param p1    # Ldef/af;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/af<",
            "**>;)V"
        }
    .end annotation

    .line 73
    iput-object p1, p0, Ldef/dy;->ly:Ldef/af;

    return-void
.end method

.method public final setValue(Ljava/lang/Object;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 41
    iput-object p1, p0, Ldef/dy;->value:Ljava/lang/Object;

    .line 42
    iget-object p1, p0, Ldef/dy;->ly:Ldef/af;

    if-eqz p1, :cond_0

    .line 43
    iget-object p1, p0, Ldef/dy;->ly:Ldef/af;

    invoke-virtual {p1}, Ldef/af;->bH()V

    :cond_0
    return-void
.end method
