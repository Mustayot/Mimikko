.class public Lcom/mimikko/servant/utils/a;
.super Ljava/lang/Object;
.source "ActionCategoryUtils.java"


# static fields
.field private static abV:Z

.field private static final djS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/mimikko/servant/models/ActionCategory;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mimikko/servant/utils/a;->djS:Ljava/util/Map;

    const/4 v0, 0x1

    .line 26
    sput-boolean v0, Lcom/mimikko/servant/utils/a;->abV:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/servant/models/ActionCategory;Lcom/mimikko/servant/models/ActionCategory;)I
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/mimikko/servant/models/ActionCategory;->getMachineName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/mimikko/servant/models/ActionCategory;->getMachineName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static ayH()V
    .locals 5

    .line 30
    invoke-static {}, Lcom/mimikko/servant/utils/g;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 31
    sget-boolean v1, Lcom/mimikko/servant/utils/a;->abV:Z

    if-eqz v1, :cond_3

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    .line 34
    sput-boolean v1, Lcom/mimikko/servant/utils/a;->abV:Z

    .line 35
    sget-object v1, Lcom/mimikko/servant/utils/a;->djS:Ljava/util/Map;

    monitor-enter v1

    .line 36
    :try_start_0
    sget v2, Lcom/mimikko/servant/b$m;->action_categories_encrypt:I

    const-class v3, Lcom/mimikko/servant/models/ActionCategory;

    const/4 v4, 0x1

    invoke-static {v0, v2, v3, v4}, Lcom/mimikko/common/utils/g;->b(Landroid/content/Context;ILjava/lang/Class;Z)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 42
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/servant/models/ActionCategory;

    .line 43
    sget-object v3, Lcom/mimikko/servant/utils/a;->djS:Ljava/util/Map;

    invoke-virtual {v2}, Lcom/mimikko/servant/models/ActionCategory;->getMachineName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 45
    :cond_1
    monitor-exit v1

    return-void

    .line 40
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "can not parse action_categories_encrypt"

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    .line 45
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_3
    :goto_1
    return-void
.end method

.method public static ayI()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/models/ActionCategory;",
            ">;"
        }
    .end annotation

    .line 49
    invoke-static {}, Lcom/mimikko/servant/utils/a;->ayH()V

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/mimikko/servant/utils/a;->djS:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 51
    sget-object v1, Lcom/mimikko/servant/utils/-$$Lambda$a$b3XVAoWeerDFMgqIX4oEE_BVu-0;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$a$b3XVAoWeerDFMgqIX4oEE_BVu-0;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method public static jO(Ljava/lang/String;)Lcom/mimikko/servant/models/ActionCategory;
    .locals 1
    .annotation runtime Lio/requery/r;
    .end annotation

    .line 57
    invoke-static {}, Lcom/mimikko/servant/utils/a;->ayH()V

    .line 58
    sget-object v0, Lcom/mimikko/servant/utils/a;->djS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mimikko/servant/models/ActionCategory;

    return-object p0
.end method

.method public static jP(Ljava/lang/String;)Lcom/mimikko/servant/models/ActionCategory;
    .locals 4
    .annotation runtime Lio/requery/r;
    .end annotation

    .line 63
    invoke-static {}, Lcom/mimikko/servant/utils/a;->ayH()V

    .line 64
    sget-object v0, Lcom/mimikko/servant/utils/a;->djS:Ljava/util/Map;

    monitor-enter v0

    .line 65
    :try_start_0
    sget-object v1, Lcom/mimikko/servant/utils/a;->djS:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 66
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/servant/models/ActionCategory;

    invoke-virtual {v3}, Lcom/mimikko/servant/models/ActionCategory;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 67
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mimikko/servant/models/ActionCategory;

    monitor-exit v0

    return-object p0

    .line 70
    :cond_1
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static jQ(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 75
    invoke-static {p0}, Lcom/mimikko/servant/utils/a;->jP(Ljava/lang/String;)Lcom/mimikko/servant/models/ActionCategory;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 77
    invoke-virtual {p0}, Lcom/mimikko/servant/models/ActionCategory;->getMachineName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method public static synthetic lambda$b3XVAoWeerDFMgqIX4oEE_BVu-0(Lcom/mimikko/servant/models/ActionCategory;Lcom/mimikko/servant/models/ActionCategory;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/servant/utils/a;->a(Lcom/mimikko/servant/models/ActionCategory;Lcom/mimikko/servant/models/ActionCategory;)I

    move-result p0

    return p0
.end method
