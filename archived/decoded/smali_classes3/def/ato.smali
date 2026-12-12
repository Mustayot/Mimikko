.class public Ldef/ato;
.super Ljava/lang/Object;
.source "ARouterAction.java"

# interfaces
.implements Ldef/atq;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Ldef/ato;Ldef/fb;)Ldef/att;
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Ldef/ato;->g(Ldef/fb;)Ldef/att;

    move-result-object p0

    return-object p0
.end method

.method private a(Ldef/ats;)Ldef/fi;
    .locals 1

    .line 61
    new-instance v0, Ldef/ato$1;

    invoke-direct {v0, p0, p1}, Ldef/ato$1;-><init>(Ldef/ato;Ldef/ats;)V

    return-object v0
.end method

.method private g(Ldef/fb;)Ldef/att;
    .locals 2
    .param p1    # Ldef/fb;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 85
    new-instance v0, Ldef/att;

    invoke-virtual {p1}, Ldef/fb;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/att;-><init>(Ljava/lang/String;)V

    .line 86
    invoke-virtual {p1}, Ldef/fb;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    iput-object v1, v0, Ldef/att;->mBundle:Landroid/os/Bundle;

    .line 87
    invoke-virtual {p1}, Ldef/fb;->getFlags()I

    move-result p1

    iput p1, v0, Ldef/att;->mFlags:I

    return-object v0
.end method


# virtual methods
.method public b(Landroid/app/Application;)V
    .locals 0

    .line 20
    invoke-static {p1}, Ldef/ga;->b(Landroid/app/Application;)V

    return-void
.end method

.method public e(Ldef/att;)V
    .locals 6
    .param p1    # Ldef/att;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 35
    iget-object v0, p1, Ldef/att;->mContext:Landroid/content/Context;

    .line 37
    iget-object v1, p1, Ldef/att;->bKr:Ldef/ats;

    if-eqz v1, :cond_0

    iget-object v1, p1, Ldef/att;->bKr:Ldef/ats;

    .line 38
    invoke-direct {p0, v1}, Ldef/ato;->a(Ldef/ats;)Ldef/fi;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 39
    :goto_0
    iget-object v2, p1, Ldef/att;->mUri:Landroid/net/Uri;

    if-eqz v2, :cond_1

    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object v2

    iget-object v3, p1, Ldef/att;->mUri:Landroid/net/Uri;

    .line 40
    invoke-virtual {v2, v3}, Ldef/ga;->d(Landroid/net/Uri;)Ldef/fb;

    move-result-object v2

    goto :goto_1

    :cond_1
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object v2

    iget-object v3, p1, Ldef/att;->mPath:Ljava/lang/String;

    .line 41
    invoke-virtual {v2, v3}, Ldef/ga;->R(Ljava/lang/String;)Ldef/fb;

    move-result-object v2

    .line 42
    :goto_1
    iget-object v3, p1, Ldef/att;->mTag:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ldef/fb;->m(Ljava/lang/Object;)Ldef/fb;

    move-result-object v3

    iget-object v4, p1, Ldef/att;->mBundle:Landroid/os/Bundle;

    .line 43
    invoke-virtual {v3, v4}, Ldef/fb;->c(Landroid/os/Bundle;)Ldef/fb;

    move-result-object v3

    iget v4, p1, Ldef/att;->mFlags:I

    .line 44
    invoke-virtual {v3, v4}, Ldef/fb;->z(I)Ldef/fb;

    move-result-object v3

    iget-object v4, p1, Ldef/att;->bKs:Landroid/support/v4/app/ActivityOptionsCompat;

    .line 45
    invoke-virtual {v3, v4}, Ldef/fb;->a(Landroid/support/v4/app/ActivityOptionsCompat;)Ldef/fb;

    move-result-object v3

    iget v4, p1, Ldef/att;->mEnterAnim:I

    iget v5, p1, Ldef/att;->bKt:I

    .line 46
    invoke-virtual {v3, v4, v5}, Ldef/fb;->e(II)Ldef/fb;

    .line 47
    instance-of v3, v0, Landroid/app/Activity;

    if-eqz v3, :cond_2

    .line 48
    check-cast v0, Landroid/app/Activity;

    iget p1, p1, Ldef/att;->mRequestCode:I

    invoke-virtual {v2, v0, p1, v1}, Ldef/fb;->a(Landroid/app/Activity;ILdef/fi;)V

    goto :goto_2

    .line 50
    :cond_2
    invoke-virtual {v2, v0, v1}, Ldef/fb;->a(Landroid/content/Context;Ldef/fi;)Ljava/lang/Object;

    :goto_2
    return-void
.end method

.method public fg()V
    .locals 0

    .line 30
    invoke-static {}, Ldef/ga;->fg()V

    return-void
.end method

.method public fi()V
    .locals 0

    .line 25
    invoke-static {}, Ldef/ga;->fi()V

    return-void
.end method

.method public inject(Ljava/lang/Object;)V
    .locals 1
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 57
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/ga;->inject(Ljava/lang/Object;)V

    return-void
.end method
