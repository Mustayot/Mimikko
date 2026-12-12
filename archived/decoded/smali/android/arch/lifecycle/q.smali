.class public Landroid/arch/lifecycle/q;
.super Ljava/lang/Object;
.source "ViewModelProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/arch/lifecycle/q$a;,
        Landroid/arch/lifecycle/q$c;,
        Landroid/arch/lifecycle/q$b;
    }
.end annotation


# static fields
.field private static final bV:Ljava/lang/String; = "android.arch.lifecycle.ViewModelProvider.DefaultKey"


# instance fields
.field private final bW:Landroid/arch/lifecycle/q$b;

.field private final mViewModelStore:Landroid/arch/lifecycle/r;


# direct methods
.method public constructor <init>(Landroid/arch/lifecycle/r;Landroid/arch/lifecycle/q$b;)V
    .locals 0
    .param p1    # Landroid/arch/lifecycle/r;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/arch/lifecycle/q$b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-object p2, p0, Landroid/arch/lifecycle/q;->bW:Landroid/arch/lifecycle/q$b;

    .line 79
    iput-object p1, p0, Landroid/arch/lifecycle/q;->mViewModelStore:Landroid/arch/lifecycle/r;

    return-void
.end method

.method public constructor <init>(Landroid/arch/lifecycle/s;Landroid/arch/lifecycle/q$b;)V
    .locals 0
    .param p1    # Landroid/arch/lifecycle/s;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/arch/lifecycle/q$b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 66
    invoke-interface {p1}, Landroid/arch/lifecycle/s;->getViewModelStore()Landroid/arch/lifecycle/r;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Landroid/arch/lifecycle/q;-><init>(Landroid/arch/lifecycle/r;Landroid/arch/lifecycle/q$b;)V

    return-void
.end method


# virtual methods
.method public b(Ljava/lang/String;Ljava/lang/Class;)Landroid/arch/lifecycle/p;
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Class;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/arch/lifecycle/p;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 122
    iget-object v0, p0, Landroid/arch/lifecycle/q;->mViewModelStore:Landroid/arch/lifecycle/r;

    invoke-virtual {v0, p1}, Landroid/arch/lifecycle/r;->k(Ljava/lang/String;)Landroid/arch/lifecycle/p;

    move-result-object v0

    .line 124
    invoke-virtual {p2, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 134
    :cond_0
    iget-object v0, p0, Landroid/arch/lifecycle/q;->bW:Landroid/arch/lifecycle/q$b;

    invoke-interface {v0, p2}, Landroid/arch/lifecycle/q$b;->create(Ljava/lang/Class;)Landroid/arch/lifecycle/p;

    move-result-object p2

    .line 135
    iget-object v0, p0, Landroid/arch/lifecycle/q;->mViewModelStore:Landroid/arch/lifecycle/r;

    invoke-virtual {v0, p1, p2}, Landroid/arch/lifecycle/r;->a(Ljava/lang/String;Landroid/arch/lifecycle/p;)V

    return-object p2
.end method

.method public i(Ljava/lang/Class;)Landroid/arch/lifecycle/p;
    .locals 3
    .param p1    # Ljava/lang/Class;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/arch/lifecycle/p;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 98
    invoke-virtual {p1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 102
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "android.arch.lifecycle.ViewModelProvider.DefaultKey:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Landroid/arch/lifecycle/q;->b(Ljava/lang/String;Ljava/lang/Class;)Landroid/arch/lifecycle/p;

    move-result-object p1

    return-object p1

    .line 100
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Local and anonymous classes can not be ViewModels"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
