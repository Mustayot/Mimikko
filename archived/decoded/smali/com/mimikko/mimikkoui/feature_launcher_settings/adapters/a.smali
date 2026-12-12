.class public final Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "BackupListAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;,
        Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$e;,
        Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;,
        Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;,
        Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0008\u0006\u0018\u0000 )2\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0005()*+,B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005J\u000e\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0008J\u0011\u0010\u0017\u001a\u00020\u00082\u0006\u0010\u0018\u001a\u00020\u0019H\u0086\u0002J\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u00082\u0006\u0010\u0018\u001a\u00020\u0019J\u0008\u0010\u001b\u001a\u00020\u0019H\u0016J\u0010\u0010\u001c\u001a\u00020\u00192\u0006\u0010\u0018\u001a\u00020\u0019H\u0016J\u0010\u0010\u001d\u001a\u00020\u00192\u0006\u0010\u001e\u001a\u00020\u0019H\u0002J\u0018\u0010\u001f\u001a\u00020\u00152\u0006\u0010 \u001a\u00020\u00022\u0006\u0010\u0018\u001a\u00020\u0019H\u0016J\u0018\u0010!\u001a\u00020\u00022\u0006\u0010\"\u001a\u00020#2\u0006\u0010\u001e\u001a\u00020\u0019H\u0016J\u000e\u0010$\u001a\u00020\u00152\u0006\u0010\u0018\u001a\u00020\u0019J\u0014\u0010%\u001a\u00020\u00152\u000c\u0010&\u001a\u0008\u0012\u0004\u0012\u00020\u00080\'R\u001e\u0010\u0006\u001a\u0012\u0012\u0004\u0012\u00020\u00080\u0007j\u0008\u0012\u0004\u0012\u00020\u0008`\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010\n\u001a\u0012\u0012\u0004\u0012\u00020\u000b0\u0007j\u0008\u0012\u0004\u0012\u00020\u000b`\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\u00a8\u0006-"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter;",
        "Landroid/support/v7/widget/RecyclerView$Adapter;",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Holder;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "backupList",
        "Ljava/util/ArrayList;",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/backup/MimikkoBackupManager;",
        "Lkotlin/collections/ArrayList;",
        "backupMetaLoaderList",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/backup/MimikkoBackupManager$MetaLoader;",
        "callbacks",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Callbacks;",
        "getCallbacks",
        "()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Callbacks;",
        "setCallbacks",
        "(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Callbacks;)V",
        "getContext",
        "()Landroid/content/Context;",
        "addItem",
        "",
        "backup",
        "get",
        "position",
        "",
        "getIndexOfData",
        "getItemCount",
        "getItemViewType",
        "getLayoutId",
        "viewType",
        "onBindViewHolder",
        "holder",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "removeItem",
        "setData",
        "data",
        "",
        "Callbacks",
        "Companion",
        "Holder",
        "ItemHolder",
        "MenuHolder",
        "launcher_settings_feature_release"
    }
    k = 0x1
.end annotation


# static fields
.field public static final TYPE_ITEM:I = 0x1

.field public static final cao:I = 0x0

.field public static final cap:I = 0x2

.field public static final caq:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$b;


# instance fields
.field private final cal:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/axn;",
            ">;"
        }
    .end annotation
.end field

.field private final cam:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/axn$a;",
            ">;"
        }
    .end annotation
.end field

.field private can:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;
    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private final context:Landroid/content/Context;
    .annotation build Ldef/cka;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$b;-><init>(Ldef/bzf;)V

    sput-object v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->caq:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$b;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->context:Landroid/content/Context;

    .line 17
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cal:Ljava/util/ArrayList;

    .line 18
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cam:Ljava/util/ArrayList;

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;)Ljava/util/ArrayList;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 15
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cam:Ljava/util/ArrayList;

    return-object p0
.end method

.method private final getLayoutId(I)I
    .locals 0

    packed-switch p1, :pswitch_data_0

    .line 64
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->backup_blank:I

    goto :goto_0

    .line 63
    :pswitch_0
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->backup_item:I

    goto :goto_0

    .line 62
    :pswitch_1
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->backup_menu:I

    :goto_0
    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final a(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;)V
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 20
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->can:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;I)V
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "holder"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;->kn(I)V

    return-void
.end method

.method public final a(Ldef/axn;)V
    .locals 3
    .param p1    # Ldef/axn;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "backup"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cal:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 40
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cam:Ljava/util/ArrayList;

    new-instance v2, Ldef/axn$a;

    invoke-direct {v2, p1}, Ldef/axn$a;-><init>(Ldef/axn;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 41
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->notifyDataSetChanged()V

    return-void
.end method

.method public final adQ()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 20
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->can:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$a;

    return-object v0
.end method

.method public d(Landroid/view/ViewGroup;I)Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;
    .locals 3
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "parent"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->getLayoutId(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    packed-switch p2, :pswitch_data_0

    .line 57
    new-instance p2, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;

    const-string v0, "view"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;-><init>(Landroid/view/View;)V

    goto :goto_0

    .line 56
    :pswitch_0
    new-instance p2, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;

    const-string v0, "view"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$d;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;Landroid/view/View;)V

    check-cast p2, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;

    goto :goto_0

    .line 55
    :pswitch_1
    new-instance p2, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$e;

    const-string v0, "view"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$e;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;Landroid/view/View;)V

    check-cast p2, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;

    :goto_0
    return-object p2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final getContext()Landroid/content/Context;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 15
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->context:Landroid/content/Context;

    return-object v0
.end method

.method public getItemCount()I
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cal:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cal:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    :goto_0
    return v0
.end method

.method public getItemViewType(I)I
    .locals 0

    if-eqz p1, :cond_1

    .line 76
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cal:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final kj(I)Ldef/axn;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    if-ltz p1, :cond_1

    .line 32
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cal:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 35
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cal:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/axn;

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final kk(I)Ldef/axn;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 50
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cal:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "backupList[position]"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ldef/axn;

    return-object p1
.end method

.method public synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 15
    check-cast p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;I)V

    return-void
.end method

.method public synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 15
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->d(Landroid/view/ViewGroup;I)Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a$c;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public final removeItem(I)V
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cal:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 46
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cam:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    .line 47
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->notifyItemRemoved(I)V

    return-void
.end method

.method public final setData(Ljava/util/List;)V
    .locals 3
    .param p1    # Ljava/util/List;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ldef/axn;",
            ">;)V"
        }
    .end annotation

    const-string v0, "data"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cal:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 24
    check-cast p1, Ljava/lang/Iterable;

    .line 163
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/axn;

    .line 25
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cal:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 26
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/a;->cam:Ljava/util/ArrayList;

    new-instance v2, Ldef/axn$a;

    invoke-direct {v2, v0}, Ldef/axn$a;-><init>(Ldef/axn;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method
