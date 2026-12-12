.class public final Ldef/yw;
.super Ljava/lang/Object;
.source "RxSharedPreferences.java"


# static fields
.field private static final aRP:Ljava/lang/Float;

.field private static final aRQ:Ljava/lang/Integer;

.field private static final aRR:Ljava/lang/Boolean;

.field private static final aRS:Ljava/lang/Long;


# instance fields
.field private final aRK:Landroid/content/SharedPreferences;

.field private final aRT:Lio/reactivex/Observable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Observable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    .line 21
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    sput-object v0, Ldef/yw;->aRP:Ljava/lang/Float;

    const/4 v0, 0x0

    .line 22
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sput-object v1, Ldef/yw;->aRQ:Ljava/lang/Integer;

    .line 23
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Ldef/yw;->aRR:Ljava/lang/Boolean;

    const-wide/16 v0, 0x0

    .line 24
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Ldef/yw;->aRS:Ljava/lang/Long;

    return-void
.end method

.method private constructor <init>(Landroid/content/SharedPreferences;)V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Ldef/yw;->aRK:Landroid/content/SharedPreferences;

    .line 38
    new-instance v0, Ldef/yw$1;

    invoke-direct {v0, p0, p1}, Ldef/yw$1;-><init>(Ldef/yw;Landroid/content/SharedPreferences;)V

    invoke-static {v0}, Lio/reactivex/Observable;->create(Lio/reactivex/ObservableOnSubscribe;)Lio/reactivex/Observable;

    move-result-object p1

    .line 55
    invoke-virtual {p1}, Lio/reactivex/Observable;->share()Lio/reactivex/Observable;

    move-result-object p1

    iput-object p1, p0, Ldef/yw;->aRT:Lio/reactivex/Observable;

    return-void
.end method

.method public static b(Landroid/content/SharedPreferences;)Ldef/yw;
    .locals 1
    .param p0    # Landroid/content/SharedPreferences;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    const-string v0, "preferences == null"

    .line 29
    invoke-static {p0, v0}, Ldef/ys;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    new-instance v0, Ldef/yw;

    invoke-direct {v0, p0}, Ldef/yw;-><init>(Landroid/content/SharedPreferences;)V

    return-object v0
.end method


# virtual methods
.method public B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;
    .locals 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "key == null"

    .line 155
    invoke-static {p1, v0}, Ldef/ys;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 156
    new-instance v0, Ldef/yv;

    iget-object v2, p0, Ldef/yw;->aRK:Landroid/content/SharedPreferences;

    sget-object v5, Ldef/yx;->aRZ:Ldef/yx;

    iget-object v6, p0, Ldef/yw;->aRT:Lio/reactivex/Observable;

    move-object v1, v0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Ldef/yv;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;Ldef/yt$a;Lio/reactivex/Observable;)V

    return-object v0
.end method

.method public a(Ljava/lang/String;Ldef/yt$a;)Ldef/yt;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/yt$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ldef/yt$a<",
            "TT;>;)",
            "Ldef/yt<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 132
    invoke-virtual {p0, p1, v0, p2}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Object;Ldef/yt$a;)Ldef/yt;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/Boolean;)Ldef/yt;
    .locals 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Boolean;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ")",
            "Ldef/yt<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    const-string v0, "key == null"

    .line 67
    invoke-static {p1, v0}, Ldef/ys;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    new-instance v0, Ldef/yv;

    iget-object v2, p0, Ldef/yw;->aRK:Landroid/content/SharedPreferences;

    sget-object v5, Ldef/ym;->aRF:Ldef/ym;

    iget-object v6, p0, Ldef/yw;->aRT:Lio/reactivex/Observable;

    move-object v1, v0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Ldef/yv;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;Ldef/yt$a;Lio/reactivex/Observable;)V

    return-object v0
.end method

.method public a(Ljava/lang/String;Ljava/lang/Enum;Ljava/lang/Class;)Ldef/yt;
    .locals 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Enum;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Class;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "TT;>;>(",
            "Ljava/lang/String;",
            "TT;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ldef/yt<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "key == null"

    .line 82
    invoke-static {p1, v0}, Ldef/ys;->b(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "enumClass == null"

    .line 83
    invoke-static {p3, v0}, Ldef/ys;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    new-instance v5, Ldef/yo;

    invoke-direct {v5, p3}, Ldef/yo;-><init>(Ljava/lang/Class;)V

    .line 85
    new-instance p3, Ldef/yv;

    iget-object v2, p0, Ldef/yw;->aRK:Landroid/content/SharedPreferences;

    iget-object v6, p0, Ldef/yw;->aRT:Lio/reactivex/Observable;

    move-object v1, p3

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Ldef/yv;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;Ldef/yt$a;Lio/reactivex/Observable;)V

    return-object p3
.end method

.method public a(Ljava/lang/String;Ljava/lang/Float;)Ldef/yt;
    .locals 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Float;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ")",
            "Ldef/yt<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    const-string v0, "key == null"

    .line 97
    invoke-static {p1, v0}, Ldef/ys;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 98
    new-instance v0, Ldef/yv;

    iget-object v2, p0, Ldef/yw;->aRK:Landroid/content/SharedPreferences;

    sget-object v5, Ldef/yp;->aRH:Ldef/yp;

    iget-object v6, p0, Ldef/yw;->aRT:Lio/reactivex/Observable;

    move-object v1, v0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Ldef/yv;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;Ldef/yt$a;Lio/reactivex/Observable;)V

    return-object v0
.end method

.method public a(Ljava/lang/String;Ljava/lang/Object;Ldef/yt$a;)Ldef/yt;
    .locals 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Ldef/yt$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "TT;",
            "Ldef/yt$a<",
            "TT;>;)",
            "Ldef/yt<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "key == null"

    .line 141
    invoke-static {p1, v0}, Ldef/ys;->b(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adapter == null"

    .line 142
    invoke-static {p3, v0}, Ldef/ys;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 143
    new-instance v0, Ldef/yv;

    iget-object v2, p0, Ldef/yw;->aRK:Landroid/content/SharedPreferences;

    iget-object v6, p0, Ldef/yw;->aRT:Lio/reactivex/Observable;

    move-object v1, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Ldef/yv;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;Ldef/yt$a;Lio/reactivex/Observable;)V

    return-object v0
.end method

.method public a(Ljava/lang/String;Ljava/util/Set;)Ldef/yt;
    .locals 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/Set;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/TargetApi;
        value = 0xb
    .end annotation

    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ldef/yt<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    const-string v0, "key == null"

    .line 171
    invoke-static {p1, v0}, Ldef/ys;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 172
    new-instance v0, Ldef/yv;

    iget-object v2, p0, Ldef/yw;->aRK:Landroid/content/SharedPreferences;

    sget-object v5, Ldef/yy;->aSa:Ldef/yy;

    iget-object v6, p0, Ldef/yw;->aRT:Lio/reactivex/Observable;

    move-object v1, v0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Ldef/yv;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;Ldef/yt$a;Lio/reactivex/Observable;)V

    return-object v0
.end method

.method public b(Ljava/lang/String;Ljava/lang/Integer;)Ldef/yt;
    .locals 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Integer;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ")",
            "Ldef/yt<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "key == null"

    .line 111
    invoke-static {p1, v0}, Ldef/ys;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 112
    new-instance v0, Ldef/yv;

    iget-object v2, p0, Ldef/yw;->aRK:Landroid/content/SharedPreferences;

    sget-object v5, Ldef/yq;->aRI:Ldef/yq;

    iget-object v6, p0, Ldef/yw;->aRT:Lio/reactivex/Observable;

    move-object v1, v0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Ldef/yv;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;Ldef/yt$a;Lio/reactivex/Observable;)V

    return-object v0
.end method

.method public b(Ljava/lang/String;Ljava/lang/Long;)Ldef/yt;
    .locals 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Long;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ")",
            "Ldef/yt<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    const-string v0, "key == null"

    .line 125
    invoke-static {p1, v0}, Ldef/ys;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 126
    new-instance v0, Ldef/yv;

    iget-object v2, p0, Ldef/yw;->aRK:Landroid/content/SharedPreferences;

    sget-object v5, Ldef/yr;->aRJ:Ldef/yr;

    iget-object v6, p0, Ldef/yw;->aRT:Lio/reactivex/Observable;

    move-object v1, v0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Ldef/yv;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;Ldef/yt$a;Lio/reactivex/Observable;)V

    return-object v0
.end method

.method public bZ(Ljava/lang/String;)Ldef/yt;
    .locals 1
    .param p1    # Ljava/lang/String;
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
            "Ljava/lang/String;",
            ")",
            "Ldef/yt<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 61
    sget-object v0, Ldef/yw;->aRR:Ljava/lang/Boolean;

    invoke-virtual {p0, p1, v0}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Boolean;)Ldef/yt;

    move-result-object p1

    return-object p1
.end method

.method public ca(Ljava/lang/String;)Ldef/yt;
    .locals 1
    .param p1    # Ljava/lang/String;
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
            "Ljava/lang/String;",
            ")",
            "Ldef/yt<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 91
    sget-object v0, Ldef/yw;->aRP:Ljava/lang/Float;

    invoke-virtual {p0, p1, v0}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Float;)Ldef/yt;

    move-result-object p1

    return-object p1
.end method

.method public cb(Ljava/lang/String;)Ldef/yt;
    .locals 1
    .param p1    # Ljava/lang/String;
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
            "Ljava/lang/String;",
            ")",
            "Ldef/yt<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 105
    sget-object v0, Ldef/yw;->aRQ:Ljava/lang/Integer;

    invoke-virtual {p0, p1, v0}, Ldef/yw;->b(Ljava/lang/String;Ljava/lang/Integer;)Ldef/yt;

    move-result-object p1

    return-object p1
.end method

.method public cc(Ljava/lang/String;)Ldef/yt;
    .locals 1
    .param p1    # Ljava/lang/String;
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
            "Ljava/lang/String;",
            ")",
            "Ldef/yt<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 119
    sget-object v0, Ldef/yw;->aRS:Ljava/lang/Long;

    invoke-virtual {p0, p1, v0}, Ldef/yw;->b(Ljava/lang/String;Ljava/lang/Long;)Ldef/yt;

    move-result-object p1

    return-object p1
.end method

.method public cd(Ljava/lang/String;)Ldef/yt;
    .locals 1
    .param p1    # Ljava/lang/String;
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
            "Ljava/lang/String;",
            ")",
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 149
    invoke-virtual {p0, p1, v0}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object p1

    return-object p1
.end method

.method public ce(Ljava/lang/String;)Ldef/yt;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/TargetApi;
        value = 0xb
    .end annotation

    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ldef/yt<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 163
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Ldef/yw;->a(Ljava/lang/String;Ljava/util/Set;)Ldef/yt;

    move-result-object p1

    return-object p1
.end method

.method public d(Ljava/lang/String;Ljava/lang/Class;)Ldef/yt;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Class;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "TT;>;>(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ldef/yt<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 75
    invoke-virtual {p0, p1, v0, p2}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Enum;Ljava/lang/Class;)Ldef/yt;

    move-result-object p1

    return-object p1
.end method
