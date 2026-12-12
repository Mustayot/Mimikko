.class final Ldef/yv;
.super Ljava/lang/Object;
.source "RealPreference.java"

# interfaces
.implements Ldef/yt;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/yt<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final aRK:Landroid/content/SharedPreferences;

.field private final aRL:Ldef/yt$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt$a<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final aRM:Lio/reactivex/Observable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final defaultValue:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final key:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;Ldef/yt$a;Lio/reactivex/Observable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/SharedPreferences;",
            "Ljava/lang/String;",
            "TT;",
            "Ldef/yt$a<",
            "TT;>;",
            "Lio/reactivex/Observable<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Ldef/yv;->aRK:Landroid/content/SharedPreferences;

    .line 22
    iput-object p2, p0, Ldef/yv;->key:Ljava/lang/String;

    .line 23
    iput-object p3, p0, Ldef/yv;->defaultValue:Ljava/lang/Object;

    .line 24
    iput-object p4, p0, Ldef/yv;->aRL:Ldef/yt$a;

    .line 25
    new-instance p1, Ldef/yv$2;

    invoke-direct {p1, p0, p2}, Ldef/yv$2;-><init>(Ldef/yv;Ljava/lang/String;)V

    .line 26
    invoke-virtual {p5, p1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    const-string p2, "<init>"

    .line 31
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->startWith(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Ldef/yv$1;

    invoke-direct {p2, p0}, Ldef/yv$1;-><init>(Ldef/yv;)V

    .line 32
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    iput-object p1, p0, Ldef/yv;->aRM:Lio/reactivex/Observable;

    return-void
.end method


# virtual methods
.method public GH()Ljava/lang/Object;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Ldef/yv;->defaultValue:Ljava/lang/Object;

    return-object v0
.end method

.method public GI()Z
    .locals 2

    .line 65
    iget-object v0, p0, Ldef/yv;->aRK:Landroid/content/SharedPreferences;

    iget-object v1, p0, Ldef/yv;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public GJ()Lio/reactivex/Observable;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 73
    iget-object v0, p0, Ldef/yv;->aRM:Lio/reactivex/Observable;

    return-object v0
.end method

.method public GK()Lio/reactivex/functions/Consumer;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/functions/Consumer<",
            "-TT;>;"
        }
    .end annotation

    .line 77
    new-instance v0, Ldef/yv$3;

    invoke-direct {v0, p0}, Ldef/yv$3;-><init>(Ldef/yv;)V

    return-object v0
.end method

.method public delete()V
    .locals 1

    const/4 v0, 0x0

    .line 69
    invoke-virtual {p0, v0}, Ldef/yv;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public get()Ljava/lang/Object;
    .locals 3
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 48
    iget-object v0, p0, Ldef/yv;->aRK:Landroid/content/SharedPreferences;

    iget-object v1, p0, Ldef/yv;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 49
    iget-object v0, p0, Ldef/yv;->defaultValue:Ljava/lang/Object;

    return-object v0

    .line 51
    :cond_0
    iget-object v0, p0, Ldef/yv;->aRL:Ldef/yt$a;

    iget-object v1, p0, Ldef/yv;->key:Ljava/lang/String;

    iget-object v2, p0, Ldef/yv;->aRK:Landroid/content/SharedPreferences;

    invoke-interface {v0, v1, v2}, Ldef/yt$a;->b(Ljava/lang/String;Landroid/content/SharedPreferences;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public key()Ljava/lang/String;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 40
    iget-object v0, p0, Ldef/yv;->key:Ljava/lang/String;

    return-object v0
.end method

.method public set(Ljava/lang/Object;)V
    .locals 3
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Ldef/yv;->aRK:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-nez p1, :cond_0

    .line 57
    iget-object p1, p0, Ldef/yv;->key:Ljava/lang/String;

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 59
    :cond_0
    iget-object v1, p0, Ldef/yv;->aRL:Ldef/yt$a;

    iget-object v2, p0, Ldef/yv;->key:Ljava/lang/String;

    invoke-interface {v1, v2, p1, v0}, Ldef/yt$a;->a(Ljava/lang/String;Ljava/lang/Object;Landroid/content/SharedPreferences$Editor;)V

    .line 61
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
