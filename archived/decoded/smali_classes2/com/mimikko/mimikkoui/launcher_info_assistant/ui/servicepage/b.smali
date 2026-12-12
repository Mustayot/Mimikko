.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;
.super Ljava/lang/Object;
.source "ServiceCardManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ServiceCardManager"

.field public static final cwH:Ljava/lang/String; = "sp_key_service_cards"

.field public static final cwI:Ljava/lang/String; = "0-0, 1-0, 2-0, 2-1, 2-2, 2-3"

.field private static volatile cwJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "StaticFieldLeak"
        }
    .end annotation
.end field


# instance fields
.field private final chM:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;",
            ">;"
        }
    .end annotation
.end field

.field private final cwK:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;",
            ">;"
        }
    .end annotation
.end field

.field private final cwL:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;",
            ">;"
        }
    .end annotation
.end field

.field private cwM:Z

.field private mContext:Landroid/content/Context;

.field private mSpanCount:I


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwK:Landroid/util/SparseArray;

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwL:Ljava/util/List;

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->chM:Ljava/util/List;

    const-string v0, "ServiceCardManager#init"

    .line 61
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 62
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->mContext:Landroid/content/Context;

    .line 63
    const-class p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;

    invoke-static {p1}, Ldef/ec;->l(Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x1

    .line 64
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->mSpanCount:I

    .line 65
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;

    const-string v1, "ServiceCardManager"

    .line 66
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "load provider="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwK:Landroid/util/SparseArray;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;->getType()I

    move-result v2

    invoke-virtual {v1, v2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 68
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;->getSpanCount()I

    move-result v1

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->mSpanCount:I

    if-le v1, v2, :cond_0

    .line 69
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;->getSpanCount()I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->mSpanCount:I

    goto :goto_0

    :cond_1
    const-string p1, "ServiceCardManager#init"

    .line 72
    invoke-static {p1}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method

.method private ZE()Landroid/content/SharedPreferences;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjo;->gI(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static synthetic a(Ljava/util/List;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)I
    .locals 0

    .line 200
    iget p1, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    iget p2, p2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p0, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    sub-int/2addr p1, p0

    return p1
.end method

.method private a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;
    .locals 4
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 95
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->anF()Ljava/util/List;

    .line 96
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwL:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    .line 97
    iget v2, v1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    iget v3, p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->type:I

    if-ne v2, v3, :cond_0

    iget v2, v1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->subType:I

    iget v3, p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->subType:I

    if-ne v2, v3, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private anD()Ljava/util/List;
    .locals 5
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;",
            ">;"
        }
    .end annotation

    .line 110
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->ZE()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "sp_key_service_cards"

    const-string v2, "0-0, 1-0, 2-0, 2-1, 2-2, 2-3"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 111
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 112
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 114
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->anJ()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 115
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 116
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 117
    invoke-static {v4}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->gJ(Ljava/lang/String;)Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 119
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method private bb(Ljava/util/List;)V
    .locals 3
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;",
            ">;)V"
        }
    .end annotation

    .line 126
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 127
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;

    .line 128
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->gh()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 130
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->ZE()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "sp_key_service_cards"

    .line 131
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->anJ()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 132
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static eL(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 50
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    if-nez v0, :cond_1

    .line 51
    const-class v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    monitor-enter v0

    .line 52
    :try_start_0
    sget-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    if-nez v1, :cond_0

    .line 53
    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    .line 55
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 57
    :cond_1
    :goto_0
    sget-object p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    return-object p0
.end method

.method public static synthetic lambda$x9oJZAas0SVfEglmHi5M1W0_feA(Ljava/util/List;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->a(Ljava/util/List;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)I

    move-result p0

    return p0
.end method


# virtual methods
.method public ahi()V
    .locals 3

    .line 223
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwK:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 225
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwK:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;

    .line 226
    invoke-interface {v2}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;->ahi()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public anC()V
    .locals 5

    .line 77
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->chM:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 78
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->anD()Ljava/util/List;

    move-result-object v0

    .line 79
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->chM:Ljava/util/List;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->anF()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void

    .line 83
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;

    .line 84
    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 86
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->chM:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const-string v2, "ServiceCardManager"

    .line 88
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "refreshModels: error cardType = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public anE()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;",
            ">;"
        }
    .end annotation

    .line 168
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->chM:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 169
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->anC()V

    .line 171
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->chM:Ljava/util/List;

    return-object v0
.end method

.method public anF()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;",
            ">;"
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwL:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwL:Ljava/util/List;

    return-object v0

    .line 182
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwK:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    .line 184
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwK:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;

    .line 185
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->mContext:Landroid/content/Context;

    invoke-interface {v3, v4}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;->eg(Landroid/content/Context;)Ljava/util/List;

    move-result-object v4

    .line 186
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    .line 187
    iget v6, v5, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    invoke-interface {v3}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;->getType()I

    move-result v7

    if-ne v6, v7, :cond_1

    .line 188
    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwL:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 190
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAllCardModels CardMode.type="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v5, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " is not equal IServiceCardProvider.getType="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    invoke-interface {v3}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;->getType()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x3

    .line 196
    new-array v0, v0, [Ljava/lang/Integer;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 197
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    .line 198
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    .line 196
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 199
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwL:Ljava/util/List;

    new-instance v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/-$$Lambda$b$x9oJZAas0SVfEglmHi5M1W0_feA;

    invoke-direct {v2, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/-$$Lambda$b$x9oJZAas0SVfEglmHi5M1W0_feA;-><init>(Ljava/util/List;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const-string v0, "ServiceCardManager"

    .line 202
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAllCardModels: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwL:Ljava/util/List;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwL:Ljava/util/List;

    return-object v0
.end method

.method public anG()Z
    .locals 1

    .line 215
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwM:Z

    return v0
.end method

.method public anH()V
    .locals 1

    const/4 v0, 0x0

    .line 219
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwM:Z

    return-void
.end method

.method public anI()V
    .locals 3

    .line 231
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwK:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 233
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwK:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;

    .line 234
    invoke-interface {v2}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;->dispatchDestroy()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bc(Ljava/util/List;)V
    .locals 4
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;",
            ">;)V"
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->chM:Ljava/util/List;

    invoke-static {p1, v0}, Ldef/bgz;->d(Ljava/util/List;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "ServiceCardManager"

    const-string v0, "updateCardModels: same card models"

    .line 141
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 144
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 145
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    .line 146
    new-instance v3, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;

    invoke-direct {v3, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    .line 148
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwM:Z

    .line 149
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->chM:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 150
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->chM:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 151
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->bb(Ljava/util/List;)V

    return-void
.end method

.method public getSpanCount()I
    .locals 1

    .line 207
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->mSpanCount:I

    return v0
.end method

.method public lY(I)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;
    .locals 3

    .line 156
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->cwK:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;

    if-eqz v0, :cond_0

    return-object v0

    .line 158
    :cond_0
    new-instance v0, Ljava/lang/NullPointerException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ICardProvider is null , type="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
