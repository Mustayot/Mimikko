.class public Lcom/android/launcher3/b;
.super Ljava/lang/Object;
.source "AllAppsList.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AllAppsList"

.field public static final pf:I = 0x2a


# instance fields
.field public final pg:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/e;",
            ">;"
        }
    .end annotation
.end field

.field public ph:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/e;",
            ">;"
        }
    .end annotation
.end field

.field public pi:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/e;",
            ">;"
        }
    .end annotation
.end field

.field public pj:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/e;",
            ">;"
        }
    .end annotation
.end field

.field protected pk:Lcom/android/launcher3/t;

.field private pl:Lcom/android/launcher3/d;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/t;Lcom/android/launcher3/d;)V
    .locals 2

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x2a

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/android/launcher3/b;->ph:Ljava/util/ArrayList;

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/b;->pi:Ljava/util/ArrayList;

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/b;->pj:Ljava/util/ArrayList;

    .line 64
    iput-object p1, p0, Lcom/android/launcher3/b;->pk:Lcom/android/launcher3/t;

    .line 65
    iput-object p2, p0, Lcom/android/launcher3/b;->pl:Lcom/android/launcher3/d;

    return-void
.end method

.method private a(Landroid/content/ComponentName;Landroid/os/UserHandle;)Lcom/android/launcher3/e;
    .locals 3
    .param p1    # Landroid/content/ComponentName;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/UserHandle;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 243
    iget-object v0, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/e;

    .line 244
    iget-object v2, v1, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    invoke-virtual {p1, v2}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, v1, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    invoke-virtual {p2, v2}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private static a(Ljava/util/List;Landroid/content/ComponentName;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/compat/f;",
            ">;",
            "Landroid/content/ComponentName;",
            ")Z"
        }
    .end annotation

    .line 227
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/compat/f;

    .line 228
    invoke-virtual {v0}, Lcom/android/launcher3/compat/f;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public K(I)Lcom/android/launcher3/e;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/e;

    return-object p1
.end method

.method public a(Landroid/content/Context;Lcom/android/launcher3/compat/m$a;)V
    .locals 3

    .line 90
    invoke-static {p1}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object p1

    iget-object v0, p2, Lcom/android/launcher3/compat/m$a;->packageName:Ljava/lang/String;

    .line 91
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Lcom/android/launcher3/compat/i;->getApplicationInfo(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    if-nez p1, :cond_0

    .line 94
    new-instance p1, Lcom/android/launcher3/az;

    invoke-direct {p1, p2}, Lcom/android/launcher3/az;-><init>(Lcom/android/launcher3/compat/m$a;)V

    .line 95
    iget-object p2, p0, Lcom/android/launcher3/b;->pk:Lcom/android/launcher3/t;

    iget-boolean v0, p1, Lcom/android/launcher3/az;->zj:Z

    invoke-virtual {p2, p1, v0}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Z)V

    .line 96
    iget-object p2, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 97
    iget-object p2, p0, Lcom/android/launcher3/b;->ph:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 2

    .line 127
    invoke-static {p1}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v0

    .line 128
    invoke-virtual {v0, p2, p3}, Lcom/android/launcher3/compat/i;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p2

    .line 131
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/compat/f;

    .line 132
    new-instance v1, Lcom/android/launcher3/e;

    invoke-direct {v1, p1, v0, p3}, Lcom/android/launcher3/e;-><init>(Landroid/content/Context;Lcom/android/launcher3/compat/f;Landroid/os/UserHandle;)V

    invoke-virtual {p0, v1, v0}, Lcom/android/launcher3/b;->a(Lcom/android/launcher3/e;Lcom/android/launcher3/compat/f;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(Lcom/android/launcher3/e;)V
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/android/launcher3/e;Lcom/android/launcher3/compat/f;)V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/android/launcher3/b;->pl:Lcom/android/launcher3/d;

    iget-object v1, p1, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/d;->a(Landroid/content/ComponentName;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 78
    :cond_0
    iget-object v0, p1, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    iget-object v1, p1, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    invoke-direct {p0, v0, v1}, Lcom/android/launcher3/b;->a(Landroid/content/ComponentName;Landroid/os/UserHandle;)Lcom/android/launcher3/e;

    move-result-object v0

    if-eqz v0, :cond_1

    return-void

    .line 81
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/b;->pk:Lcom/android/launcher3/t;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Lcom/android/launcher3/compat/f;Z)V

    .line 83
    iget-object p2, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 84
    iget-object p2, p0, Lcom/android/launcher3/b;->ph:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/android/launcher3/util/k;Lcom/android/launcher3/util/e;)V
    .locals 4

    .line 154
    iget-object v0, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    .line 155
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_1

    .line 156
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/e;

    .line 157
    iget-object v3, v2, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    invoke-virtual {p1, v2, v3}, Lcom/android/launcher3/util/k;->a(Lcom/android/launcher3/aa;Landroid/content/ComponentName;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 158
    iget v3, v2, Lcom/android/launcher3/e;->pt:I

    invoke-virtual {p2, v3}, Lcom/android/launcher3/util/e;->bB(I)I

    move-result v3

    iput v3, v2, Lcom/android/launcher3/e;->pt:I

    .line 159
    iget-object v3, p0, Lcom/android/launcher3/b;->pj:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public a(Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 4

    .line 140
    iget-object v0, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    .line 141
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_1

    .line 142
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/e;

    .line 143
    iget-object v3, v2, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    invoke-virtual {v3, p2}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, v2, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 144
    iget-object v3, p0, Lcom/android/launcher3/b;->pi:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 145
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public a(Ljava/util/HashSet;Landroid/os/UserHandle;Ljava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/UserHandle;",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 166
    iget-object v0, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/e;

    .line 167
    iget-object v2, v1, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    invoke-virtual {v2, p2}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, v1, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 168
    iget-object v2, p0, Lcom/android/launcher3/b;->pk:Lcom/android/launcher3/t;

    invoke-virtual {v2, v1}, Lcom/android/launcher3/t;->c(Lcom/android/launcher3/e;)V

    .line 169
    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method public b(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 6

    .line 178
    invoke-static {p1}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v0

    .line 179
    invoke-virtual {v0, p2, p3}, Lcom/android/launcher3/compat/i;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v0

    .line 181
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-lez v1, :cond_3

    .line 184
    iget-object v1, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v2

    :goto_0
    if-ltz v1, :cond_1

    .line 185
    iget-object v3, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/e;

    .line 186
    iget-object v4, v3, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    invoke-virtual {p3, v4}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, v3, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    .line 187
    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 188
    iget-object v4, v3, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    invoke-static {v0, v4}, Lcom/android/launcher3/b;->a(Ljava/util/List;Landroid/content/ComponentName;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "AllAppsList"

    const-string v5, "Shortcut will be removed due to app component name change."

    .line 189
    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    iget-object v4, p0, Lcom/android/launcher3/b;->pi:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 191
    iget-object v3, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 198
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/compat/f;

    .line 199
    invoke-virtual {v0}, Lcom/android/launcher3/compat/f;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-direct {p0, v1, p3}, Lcom/android/launcher3/b;->a(Landroid/content/ComponentName;Landroid/os/UserHandle;)Lcom/android/launcher3/e;

    move-result-object v1

    if-nez v1, :cond_2

    .line 201
    new-instance v1, Lcom/android/launcher3/e;

    invoke-direct {v1, p1, v0, p3}, Lcom/android/launcher3/e;-><init>(Landroid/content/Context;Lcom/android/launcher3/compat/f;Landroid/os/UserHandle;)V

    invoke-virtual {p0, v1, v0}, Lcom/android/launcher3/b;->a(Lcom/android/launcher3/e;Lcom/android/launcher3/compat/f;)V

    goto :goto_1

    .line 203
    :cond_2
    iget-object v3, p0, Lcom/android/launcher3/b;->pk:Lcom/android/launcher3/t;

    invoke-virtual {v3, v1, v0, v2}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Lcom/android/launcher3/compat/f;Z)V

    .line 204
    iget-object v0, p0, Lcom/android/launcher3/b;->pj:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 209
    :cond_3
    iget-object p1, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v2

    :goto_2
    if-ltz p1, :cond_5

    .line 210
    iget-object v0, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/e;

    .line 211
    iget-object v1, v0, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    invoke-virtual {p3, v1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, v0, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    .line 212
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 213
    iget-object v1, p0, Lcom/android/launcher3/b;->pi:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 214
    iget-object v1, p0, Lcom/android/launcher3/b;->pk:Lcom/android/launcher3/t;

    iget-object v0, v0, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v1, v0, p3}, Lcom/android/launcher3/t;->b(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    .line 215
    iget-object v0, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_4
    add-int/lit8 p1, p1, -0x1

    goto :goto_2

    :cond_5
    return-void
.end method

.method public clear()V
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 110
    iget-object v0, p0, Lcom/android/launcher3/b;->ph:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 111
    iget-object v0, p0, Lcom/android/launcher3/b;->pi:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 112
    iget-object v0, p0, Lcom/android/launcher3/b;->pj:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public size()I
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method
