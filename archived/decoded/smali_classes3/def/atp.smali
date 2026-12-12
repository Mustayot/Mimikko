.class public Ldef/atp;
.super Ljava/lang/Object;
.source "AppLinkAction.java"

# interfaces
.implements Ldef/atq;


# static fields
.field public static final bKk:Ljava/lang/String; = "/"

.field public static final bKl:Ljava/lang/String; = "://"

.field public static final bKm:I = 0x42

.field public static final nA:Ljava/lang/String; = "$$MRouter$$Autowired"


# instance fields
.field private bKn:Ljava/lang/String;

.field private bmv:Z

.field private mContext:Landroid/content/Context;

.field private mHost:Ljava/lang/String;

.field private ml:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Ldef/atw;",
            ">;"
        }
    .end annotation
.end field

.field private mm:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "https"

    .line 33
    iput-object v0, p0, Ldef/atp;->bKn:Ljava/lang/String;

    const-string v0, "mimikko.cn"

    .line 34
    iput-object v0, p0, Ldef/atp;->mHost:Ljava/lang/String;

    .line 39
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x42

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Ldef/atp;->ml:Landroid/util/LruCache;

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/atp;->mm:Ljava/util/List;

    const/4 v0, 0x0

    .line 41
    iput-boolean v0, p0, Ldef/atp;->bmv:Z

    return-void
.end method


# virtual methods
.method public b(Landroid/app/Application;)V
    .locals 0
    .param p1    # Landroid/app/Application;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 46
    iput-object p1, p0, Ldef/atp;->mContext:Landroid/content/Context;

    return-void
.end method

.method public e(Ldef/att;)V
    .locals 7
    .param p1    # Ldef/att;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 61
    iget-object v0, p1, Ldef/att;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    iget-object v0, p1, Ldef/att;->mContext:Landroid/content/Context;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/atp;->mContext:Landroid/content/Context;

    .line 63
    :goto_0
    iget-object v1, p1, Ldef/att;->mPath:Ljava/lang/String;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 64
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ldef/atp;->bKn:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "://"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/atp;->mHost:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Ldef/att;->mPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 66
    :cond_1
    iget-object v1, p1, Ldef/att;->mPath:Ljava/lang/String;

    .line 68
    :goto_1
    iget-object v2, p1, Ldef/att;->bKr:Ldef/ats;

    .line 69
    invoke-static {v0, v1}, Ldef/bhj;->ab(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    if-eqz v2, :cond_2

    .line 71
    invoke-interface {v2, p1}, Ldef/ats;->a(Ldef/att;)V

    :cond_2
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_6

    .line 76
    :try_start_0
    iget-object v5, p1, Ldef/att;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v1, v5}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 77
    instance-of v5, v0, Landroid/app/Activity;

    if-eqz v5, :cond_4

    .line 78
    move-object v5, v0

    check-cast v5, Landroid/app/Activity;

    iget v6, p1, Ldef/att;->mRequestCode:I

    invoke-virtual {v5, v1, v6}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 79
    iget v1, p1, Ldef/att;->mEnterAnim:I

    if-nez v1, :cond_3

    iget v1, p1, Ldef/att;->bKt:I

    if-eqz v1, :cond_5

    .line 80
    :cond_3
    move-object v1, v0

    check-cast v1, Landroid/app/Activity;

    iget v5, p1, Ldef/att;->mEnterAnim:I

    iget v6, p1, Ldef/att;->bKt:I

    invoke-virtual {v1, v5, v6}, Landroid/app/Activity;->overridePendingTransition(II)V

    goto :goto_2

    :cond_4
    const/high16 v5, 0x10000000

    .line 83
    invoke-virtual {v1, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 84
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_5
    :goto_2
    if-eqz v2, :cond_7

    .line 87
    invoke-interface {v2, p1}, Ldef/ats;->c(Ldef/att;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    :cond_6
    const/4 v3, 0x0

    :cond_7
    :goto_3
    if-nez v3, :cond_8

    if-eqz v2, :cond_8

    .line 97
    invoke-interface {v2, p1}, Ldef/ats;->b(Ldef/att;)V

    :cond_8
    if-nez v3, :cond_9

    .line 100
    iget-boolean v1, p0, Ldef/atp;->bmv:Z

    if-eqz v1, :cond_9

    .line 101
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u76ee\u6807\u8def\u5f84"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Ldef/att;->mPath:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u4e0d\u5b58\u5728"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_9
    return-void
.end method

.method public fg()V
    .locals 1

    const/4 v0, 0x1

    .line 56
    iput-boolean v0, p0, Ldef/atp;->bmv:Z

    return-void
.end method

.method public fi()V
    .locals 0

    return-void
.end method

.method public inject(Ljava/lang/Object;)V
    .locals 4

    .line 107
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 108
    iget-object v1, p0, Ldef/atp;->mm:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 112
    :cond_0
    :try_start_0
    iget-object v1, p0, Ldef/atp;->ml:Landroid/util/LruCache;

    invoke-virtual {v1, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/atw;

    if-nez v1, :cond_1

    .line 114
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "$$MRouter$$Autowired"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/atw;

    .line 116
    :cond_1
    invoke-interface {v1, p1}, Ldef/atw;->inject(Ljava/lang/Object;)V

    .line 117
    iget-object p1, p0, Ldef/atp;->ml:Landroid/util/LruCache;

    invoke-virtual {p1, v0, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 119
    :catch_0
    iget-object p1, p0, Ldef/atp;->mm:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method
