.class public Lcom/android/launcher3/popup/a;
.super Ljava/lang/Object;
.source "PopupDataProvider.java"

# interfaces
.implements Lcom/android/launcher3/notification/NotificationListener$b;


# static fields
.field private static final LOGD:Z = false

.field private static final TAG:Ljava/lang/String; = "PopupDataProvider"

.field private static final ahL:[Lcom/android/launcher3/popup/b;

.field public static final ahM:Lcom/android/launcher3/popup/b;


# instance fields
.field private ahN:Lcom/android/launcher3/util/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/launcher3/util/r<",
            "Lcom/android/launcher3/util/b;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ahO:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/launcher3/util/u;",
            "Ldef/gs;",
            ">;"
        }
    .end annotation
.end field

.field private final pD:Lcom/android/launcher3/Launcher;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x2

    .line 53
    new-array v0, v0, [Lcom/android/launcher3/popup/b;

    new-instance v1, Lcom/android/launcher3/popup/b$a;

    invoke-direct {v1}, Lcom/android/launcher3/popup/b$a;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/android/launcher3/popup/b$b;

    invoke-direct {v1}, Lcom/android/launcher3/popup/b$b;-><init>()V

    const/4 v3, 0x1

    aput-object v1, v0, v3

    sput-object v0, Lcom/android/launcher3/popup/a;->ahL:[Lcom/android/launcher3/popup/b;

    .line 58
    sget-object v0, Lcom/android/launcher3/popup/a;->ahL:[Lcom/android/launcher3/popup/b;

    aget-object v0, v0, v2

    sput-object v0, Lcom/android/launcher3/popup/a;->ahM:Lcom/android/launcher3/popup/b;

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/Launcher;)V
    .locals 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Lcom/android/launcher3/util/r;

    invoke-direct {v0}, Lcom/android/launcher3/util/r;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/popup/a;->ahN:Lcom/android/launcher3/util/r;

    .line 65
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/popup/a;->ahO:Ljava/util/Map;

    .line 68
    iput-object p1, p0, Lcom/android/launcher3/popup/a;->pD:Lcom/android/launcher3/Launcher;

    return-void
.end method

.method private a(Ljava/util/Set;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/android/launcher3/util/u;",
            ">;Z)V"
        }
    .end annotation

    .line 168
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 169
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 170
    iget-object v1, p0, Lcom/android/launcher3/popup/a;->ahO:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/gs;

    if-eqz v1, :cond_0

    .line 171
    invoke-direct {p0, v1}, Lcom/android/launcher3/popup/a;->d(Ldef/gs;)Z

    move-result v1

    if-nez v1, :cond_0

    if-nez p2, :cond_0

    .line 174
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 177
    :cond_1
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    .line 178
    iget-object p2, p0, Lcom/android/launcher3/popup/a;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/Launcher;->c(Ljava/util/Set;)V

    :cond_2
    return-void
.end method

.method private d(Ldef/gs;)Z
    .locals 9

    .line 189
    invoke-virtual {p1}, Ldef/gs;->oI()Z

    move-result v0

    .line 191
    invoke-static {}, Lcom/android/launcher3/notification/NotificationListener;->rQ()Lcom/android/launcher3/notification/NotificationListener;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    .line 192
    invoke-virtual {p1}, Ldef/gs;->oG()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-lt v5, v4, :cond_1

    .line 194
    invoke-virtual {p1}, Ldef/gs;->oG()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/notification/c;

    .line 195
    iget-object v6, v6, Lcom/android/launcher3/notification/c;->afQ:Ljava/lang/String;

    .line 196
    new-array v7, v4, [Ljava/lang/String;

    aput-object v6, v7, v3

    .line 197
    invoke-virtual {v1, v7}, Lcom/android/launcher3/notification/NotificationListener;->getActiveNotifications([Ljava/lang/String;)[Landroid/service/notification/StatusBarNotification;

    move-result-object v6

    if-eqz v6, :cond_0

    .line 198
    array-length v7, v6

    if-ne v7, v4, :cond_0

    .line 199
    new-instance v7, Lcom/android/launcher3/notification/b;

    iget-object v8, p0, Lcom/android/launcher3/popup/a;->pD:Lcom/android/launcher3/Launcher;

    aget-object v6, v6, v3

    invoke-direct {v7, v8, v6}, Lcom/android/launcher3/notification/b;-><init>(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;)V

    .line 200
    invoke-virtual {v7}, Lcom/android/launcher3/notification/b;->rP()Z

    move-result v6

    if-eqz v6, :cond_0

    move-object v2, v7

    .line 210
    :cond_1
    invoke-virtual {p1, v2}, Ldef/gs;->a(Lcom/android/launcher3/notification/b;)V

    if-nez v0, :cond_2

    .line 211
    invoke-virtual {p1}, Ldef/gs;->oI()Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    const/4 v3, 0x1

    :cond_3
    return v3
.end method

.method private e(Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/android/launcher3/util/u;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 155
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/popup/a;->a(Ljava/util/Set;Z)V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/util/u;Lcom/android/launcher3/notification/c;)V
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/android/launcher3/popup/a;->ahO:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/gs;

    if-eqz v0, :cond_1

    .line 101
    invoke-virtual {v0, p2}, Ldef/gs;->b(Lcom/android/launcher3/notification/c;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 102
    invoke-virtual {v0}, Ldef/gs;->oG()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-nez p2, :cond_0

    .line 103
    iget-object p2, p0, Lcom/android/launcher3/popup/a;->ahO:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    :cond_0
    invoke-static {p1}, Lcom/android/launcher3/bf;->o(Ljava/lang/Object;)Ljava/util/HashSet;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/launcher3/popup/a;->e(Ljava/util/Set;)V

    .line 107
    iget-object p1, p0, Lcom/android/launcher3/popup/a;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->h(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/popup/PopupContainerWithArrow;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 109
    iget-object p2, p0, Lcom/android/launcher3/popup/a;->ahO:Ljava/util/Map;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->f(Ljava/util/Map;)V

    :cond_1
    return-void
.end method

.method public a(Lcom/android/launcher3/util/u;Lcom/android/launcher3/notification/c;Z)V
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/android/launcher3/popup/a;->ahO:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/gs;

    if-nez v0, :cond_1

    if-nez p3, :cond_0

    .line 78
    new-instance p3, Ldef/gs;

    invoke-direct {p3, p1}, Ldef/gs;-><init>(Lcom/android/launcher3/util/u;)V

    .line 79
    invoke-virtual {p3, p2}, Ldef/gs;->a(Lcom/android/launcher3/notification/c;)Z

    .line 80
    iget-object p2, p0, Lcom/android/launcher3/popup/a;->ahO:Ljava/util/Map;

    invoke-interface {p2, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p2, 0x1

    goto :goto_1

    :cond_0
    const/4 p2, 0x0

    goto :goto_1

    :cond_1
    if-eqz p3, :cond_2

    .line 87
    invoke-virtual {v0, p2}, Ldef/gs;->b(Lcom/android/launcher3/notification/c;)Z

    move-result p2

    goto :goto_0

    .line 88
    :cond_2
    invoke-virtual {v0, p2}, Ldef/gs;->a(Lcom/android/launcher3/notification/c;)Z

    move-result p2

    .line 89
    :goto_0
    invoke-virtual {v0}, Ldef/gs;->oG()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-nez p3, :cond_3

    .line 90
    iget-object p3, p0, Lcom/android/launcher3/popup/a;->ahO:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    :cond_3
    :goto_1
    invoke-static {p1}, Lcom/android/launcher3/bf;->o(Ljava/lang/Object;)Ljava/util/HashSet;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/popup/a;->a(Ljava/util/Set;Z)V

    return-void
.end method

.method public c(Lcom/android/launcher3/util/r;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/r<",
            "Lcom/android/launcher3/util/b;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 215
    iput-object p1, p0, Lcom/android/launcher3/popup/a;->ahN:Lcom/android/launcher3/util/r;

    return-void
.end method

.method public cancelNotification(Ljava/lang/String;)V
    .locals 2

    .line 267
    invoke-static {}, Lcom/android/launcher3/notification/NotificationListener;->rQ()Lcom/android/launcher3/notification/NotificationListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 268
    sget-boolean v1, Lcom/android/launcher3/bf;->Jv:Z

    if-nez v1, :cond_0

    goto :goto_0

    .line 271
    :cond_0
    invoke-virtual {v0, p1}, Lcom/android/launcher3/notification/NotificationListener;->cancelNotification(Ljava/lang/String;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public o(Lcom/android/launcher3/aa;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/aa;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 220
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-nez v0, :cond_0

    .line 221
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p1

    .line 223
    :cond_0
    invoke-static {p1}, Lcom/android/launcher3/shortcuts/a;->s(Lcom/android/launcher3/aa;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 224
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p1

    .line 226
    :cond_1
    invoke-virtual {p1}, Lcom/android/launcher3/aa;->iQ()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_2

    .line 228
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p1

    .line 231
    :cond_2
    iget-object v1, p0, Lcom/android/launcher3/popup/a;->ahN:Lcom/android/launcher3/util/r;

    new-instance v2, Lcom/android/launcher3/util/b;

    iget-object p1, p1, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-direct {v2, v0, p1}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-virtual {v1, v2}, Lcom/android/launcher3/util/r;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-nez p1, :cond_3

    .line 232
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_3
    return-object p1
.end method

.method public p(Lcom/android/launcher3/aa;)Ldef/gs;
    .locals 1

    .line 236
    invoke-static {p1}, Lcom/android/launcher3/shortcuts/a;->s(Lcom/android/launcher3/aa;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 240
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/popup/a;->ahO:Ljava/util/Map;

    invoke-static {p1}, Lcom/android/launcher3/util/u;->u(Lcom/android/launcher3/aa;)Lcom/android/launcher3/util/u;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/gs;

    return-object p1
.end method

.method public q(Lcom/android/launcher3/aa;)Ljava/util/List;
    .locals 0
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/aa;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/launcher3/notification/c;",
            ">;"
        }
    .end annotation

    .line 244
    invoke-virtual {p0, p1}, Lcom/android/launcher3/popup/a;->p(Lcom/android/launcher3/aa;)Ldef/gs;

    move-result-object p1

    if-nez p1, :cond_0

    .line 245
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ldef/gs;->oG()Ljava/util/List;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public r(Lcom/android/launcher3/aa;)Ljava/util/List;
    .locals 6
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/aa;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/launcher3/popup/b;",
            ">;"
        }
    .end annotation

    .line 257
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 258
    sget-object v1, Lcom/android/launcher3/popup/a;->ahL:[Lcom/android/launcher3/popup/b;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 259
    iget-object v5, p0, Lcom/android/launcher3/popup/a;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v4, v5, p1}, Lcom/android/launcher3/popup/b;->b(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)Landroid/view/View$OnClickListener;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 260
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public s(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 118
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lcom/android/launcher3/popup/a;->ahO:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 119
    iget-object v1, p0, Lcom/android/launcher3/popup/a;->ahO:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 120
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/service/notification/StatusBarNotification;

    .line 121
    invoke-static {v1}, Lcom/android/launcher3/util/u;->d(Landroid/service/notification/StatusBarNotification;)Lcom/android/launcher3/util/u;

    move-result-object v2

    .line 122
    iget-object v3, p0, Lcom/android/launcher3/popup/a;->ahO:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/gs;

    if-nez v3, :cond_1

    .line 124
    new-instance v3, Ldef/gs;

    invoke-direct {v3, v2}, Ldef/gs;-><init>(Lcom/android/launcher3/util/u;)V

    .line 125
    iget-object v4, p0, Lcom/android/launcher3/popup/a;->ahO:Ljava/util/Map;

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    :cond_1
    invoke-static {v1}, Lcom/android/launcher3/notification/c;->a(Landroid/service/notification/StatusBarNotification;)Lcom/android/launcher3/notification/c;

    move-result-object v1

    .line 127
    invoke-virtual {v3, v1}, Ldef/gs;->a(Lcom/android/launcher3/notification/c;)Z

    goto :goto_0

    .line 132
    :cond_2
    iget-object p1, p0, Lcom/android/launcher3/popup/a;->ahO:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/util/u;

    .line 133
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/gs;

    .line 134
    iget-object v3, p0, Lcom/android/launcher3/popup/a;->ahO:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/gs;

    if-nez v2, :cond_4

    .line 136
    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 138
    :cond_4
    invoke-virtual {v2, v3}, Ldef/gs;->a(Ldef/gs;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 139
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 144
    :cond_5
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6

    .line 145
    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/launcher3/popup/a;->e(Ljava/util/Set;)V

    .line 148
    :cond_6
    iget-object p1, p0, Lcom/android/launcher3/popup/a;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->h(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/popup/PopupContainerWithArrow;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 150
    invoke-virtual {p1, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->f(Ljava/util/Map;)V

    :cond_7
    return-void
.end method

.method public t(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/notification/c;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;"
        }
    .end annotation

    .line 251
    invoke-static {}, Lcom/android/launcher3/notification/NotificationListener;->rQ()Lcom/android/launcher3/notification/NotificationListener;

    move-result-object v0

    if-nez v0, :cond_0

    .line 252
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_0

    .line 253
    :cond_0
    invoke-virtual {v0, p1}, Lcom/android/launcher3/notification/NotificationListener;->r(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    :goto_0
    return-object p1
.end method
