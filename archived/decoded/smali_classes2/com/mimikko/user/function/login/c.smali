.class Lcom/mimikko/user/function/login/c;
.super Ljava/lang/Object;
.source "UserIdHintHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/user/function/login/c$a;
    }
.end annotation


# static fields
.field private static volatile dqt:Lcom/mimikko/user/function/login/c;


# instance fields
.field private ddb:Ljava/text/SimpleDateFormat;

.field private dqu:Ldef/blu;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/blu<",
            "Ljava/lang/String;",
            "Ljava/util/Date;",
            ">;"
        }
    .end annotation
.end field

.field dqv:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mimikko/common/utils/AutoAdapter<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field dqw:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/PopupWindow;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Ldef/blu;

    invoke-direct {v0}, Ldef/blu;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/login/c;->dqu:Ldef/blu;

    .line 45
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimikko/user/function/login/c;->ddb:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method private synthetic I(Ljava/lang/Runnable;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 188
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    const/4 p1, 0x0

    .line 190
    iput-object p1, p0, Lcom/mimikko/user/function/login/c;->dqv:Ljava/lang/ref/WeakReference;

    .line 191
    iput-object p1, p0, Lcom/mimikko/user/function/login/c;->dqw:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private static synthetic a(Ljava/util/Map$Entry;Ljava/util/Map$Entry;)I
    .locals 0

    .line 209
    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Date;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Date;

    invoke-virtual {p0, p1}, Ljava/util/Date;->compareTo(Ljava/util/Date;)I

    move-result p0

    neg-int p0, p0

    return p0
.end method

.method private a(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;Ldef/ij;)Lcom/mimikko/common/utils/AutoAdapter;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/support/v7/widget/RecyclerView;",
            "Ldef/ij<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/mimikko/common/utils/AutoAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 208
    iget-object v0, p0, Lcom/mimikko/user/function/login/c;->dqu:Ldef/blu;

    invoke-static {v0}, Ldef/ib;->i(Ljava/util/Map;)Ldef/ib;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/function/login/-$$Lambda$c$EHR5Evy2jeHu0FNDvHbG6VLDWQs;->INSTANCE:Lcom/mimikko/user/function/login/-$$Lambda$c$EHR5Evy2jeHu0FNDvHbG6VLDWQs;

    .line 209
    invoke-virtual {v0, v1}, Ldef/ib;->i(Ljava/util/Comparator;)Ldef/ib;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/function/login/-$$Lambda$c$hL7wDAbZKchdRNgBIPn3knrhQyY;->INSTANCE:Lcom/mimikko/user/function/login/-$$Lambda$c$hL7wDAbZKchdRNgBIPn3knrhQyY;

    .line 210
    invoke-virtual {v0, v1}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object v0

    .line 211
    invoke-virtual {v0}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 213
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 218
    :cond_0
    invoke-static {p1}, Lcom/mimikko/common/utils/AutoAdapter$a;->cp(Landroid/content/Context;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object v1

    .line 219
    invoke-virtual {v1, v0}, Lcom/mimikko/common/utils/AutoAdapter$a;->ag(Ljava/util/List;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object v1

    .line 220
    invoke-virtual {v1, p2}, Lcom/mimikko/common/utils/AutoAdapter$a;->a(Landroid/support/v7/widget/RecyclerView;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p2

    sget v1, Lcom/mimikko/user/b$l;->item_user_login_id:I

    .line 221
    invoke-virtual {p2, v1}, Lcom/mimikko/common/utils/AutoAdapter$a;->jq(I)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p2

    sget v1, Lcom/mimikko/user/b$i;->et_username:I

    sget-object v2, Lcom/mimikko/user/function/login/-$$Lambda$c$CZ5_xoQAVbWOV_z_oqE3VNv27qY;->INSTANCE:Lcom/mimikko/user/function/login/-$$Lambda$c$CZ5_xoQAVbWOV_z_oqE3VNv27qY;

    .line 222
    invoke-virtual {p2, v1, v2}, Lcom/mimikko/common/utils/AutoAdapter$a;->a(ILdef/is;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p2

    sget v1, Lcom/mimikko/user/b$i;->user_right_icon:I

    new-instance v2, Lcom/mimikko/user/function/login/-$$Lambda$c$LVtJCZfv_fb7RK6OK3Jc12ZD3bc;

    invoke-direct {v2, p0, v0}, Lcom/mimikko/user/function/login/-$$Lambda$c$LVtJCZfv_fb7RK6OK3Jc12ZD3bc;-><init>(Lcom/mimikko/user/function/login/c;Ljava/util/List;)V

    .line 223
    invoke-virtual {p2, v1, v2}, Lcom/mimikko/common/utils/AutoAdapter$a;->a(ILdef/ij;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p2

    new-instance v1, Lcom/mimikko/user/function/login/-$$Lambda$c$460Ayd3BTGX9BqvICSm-VqJRajw;

    invoke-direct {v1, p0, p3, v0, p1}, Lcom/mimikko/user/function/login/-$$Lambda$c$460Ayd3BTGX9BqvICSm-VqJRajw;-><init>(Lcom/mimikko/user/function/login/c;Ldef/ij;Ljava/util/List;Landroid/app/Activity;)V

    .line 251
    invoke-virtual {p2, v1}, Lcom/mimikko/common/utils/AutoAdapter$a;->a(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p1

    .line 262
    invoke-virtual {p1}, Lcom/mimikko/common/utils/AutoAdapter$a;->XQ()Lcom/mimikko/common/utils/AutoAdapter;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private synthetic a(Ldef/ij;Ljava/util/List;Landroid/app/Activity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    if-eqz p1, :cond_0

    .line 253
    invoke-interface {p2, p6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, p2}, Ldef/ij;->accept(Ljava/lang/Object;)V

    .line 256
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/login/c;->dqw:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/PopupWindow;

    if-eqz p1, :cond_2

    .line 257
    invoke-virtual {p3}, Landroid/app/Activity;->isDestroyed()Z

    move-result p2

    if-nez p2, :cond_2

    invoke-virtual {p3}, Landroid/app/Activity;->isFinishing()Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    .line 260
    :cond_1
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method private synthetic a(Ljava/util/List;Ljava/util/Map$Entry;)V
    .locals 2

    .line 224
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 225
    iget-object v1, p0, Lcom/mimikko/user/function/login/c;->dqv:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/common/utils/AutoAdapter;

    if-nez v1, :cond_0

    return-void

    .line 229
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    .line 230
    invoke-virtual {v1, v0}, Lcom/mimikko/common/utils/AutoAdapter;->remove(I)V

    .line 231
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/mimikko/user/function/login/c;->kN(Ljava/lang/String;)V

    .line 232
    iget-object p2, p0, Lcom/mimikko/user/function/login/c;->dqw:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/PopupWindow;

    if-eqz p2, :cond_2

    const/4 v0, 0x1

    if-le p1, v0, :cond_1

    .line 237
    invoke-virtual {p2}, Landroid/widget/PopupWindow;->getHeight()I

    move-result p2

    div-int/2addr p2, p1

    sub-int/2addr p1, v0

    mul-int p2, p2, p1

    .line 238
    new-instance p1, Lcom/mimikko/user/function/login/-$$Lambda$c$5k9jBMAnoRPb9tnQ8pCJtz6-HZU;

    invoke-direct {p1, p0, p2}, Lcom/mimikko/user/function/login/-$$Lambda$c$5k9jBMAnoRPb9tnQ8pCJtz6-HZU;-><init>(Lcom/mimikko/user/function/login/c;I)V

    const-wide/16 v0, 0x190

    invoke-static {p1, v0, v1}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    goto :goto_0

    :cond_1
    if-ne p1, v0, :cond_2

    .line 246
    invoke-virtual {p2}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_2
    :goto_0
    return-void
.end method

.method public static aAP()Lcom/mimikko/user/function/login/c;
    .locals 2

    .line 51
    sget-object v0, Lcom/mimikko/user/function/login/c;->dqt:Lcom/mimikko/user/function/login/c;

    if-nez v0, :cond_1

    .line 52
    const-class v0, Lcom/mimikko/user/function/login/c;

    monitor-enter v0

    .line 53
    :try_start_0
    sget-object v1, Lcom/mimikko/user/function/login/c;->dqt:Lcom/mimikko/user/function/login/c;

    if-nez v1, :cond_0

    .line 54
    new-instance v1, Lcom/mimikko/user/function/login/c;

    invoke-direct {v1}, Lcom/mimikko/user/function/login/c;-><init>()V

    sput-object v1, Lcom/mimikko/user/function/login/c;->dqt:Lcom/mimikko/user/function/login/c;

    .line 56
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 58
    :cond_1
    :goto_0
    sget-object v0, Lcom/mimikko/user/function/login/c;->dqt:Lcom/mimikko/user/function/login/c;

    return-object v0
.end method

.method private aAS()Ljava/lang/String;
    .locals 3

    .line 122
    iget-object v0, p0, Lcom/mimikko/user/function/login/c;->dqu:Ldef/blu;

    invoke-virtual {v0}, Ldef/blu;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 126
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/login/c;->dqu:Ldef/blu;

    invoke-static {v0}, Ldef/ib;->i(Ljava/util/Map;)Ldef/ib;

    move-result-object v0

    new-instance v2, Lcom/mimikko/user/function/login/-$$Lambda$c$2OwVV6A8hpkCLCNw8mGuihzg4dM;

    invoke-direct {v2, p0}, Lcom/mimikko/user/function/login/-$$Lambda$c$2OwVV6A8hpkCLCNw8mGuihzg4dM;-><init>(Lcom/mimikko/user/function/login/c;)V

    .line 127
    invoke-virtual {v0, v2}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object v0

    sget-object v2, Lcom/mimikko/user/function/login/-$$Lambda$c$sTZDOfnrM9g8z5aIXMdIjpx-N8Q;->INSTANCE:Lcom/mimikko/user/function/login/-$$Lambda$c$sTZDOfnrM9g8z5aIXMdIjpx-N8Q;

    .line 136
    invoke-virtual {v0, v2}, Ldef/ib;->b(Ldef/id;)Ldef/hv;

    move-result-object v0

    sget-object v2, Lcom/mimikko/user/function/login/-$$Lambda$c$O0AaFoKhlUlTFVP0fZokmwzqXhI;->INSTANCE:Lcom/mimikko/user/function/login/-$$Lambda$c$O0AaFoKhlUlTFVP0fZokmwzqXhI;

    .line 137
    invoke-virtual {v0, v2}, Ldef/hv;->h(Ldef/is;)Ldef/hv;

    move-result-object v0

    .line 138
    invoke-virtual {v0, v1}, Ldef/hv;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private static synthetic am(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private ao(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "input_method"

    .line 274
    invoke-virtual {p1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-nez v0, :cond_0

    return-void

    .line 277
    :cond_0
    invoke-virtual {p1}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_1

    .line 279
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 280
    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method private static synthetic d(Ljava/util/Map$Entry;)Ljava/lang/String;
    .locals 0

    .line 210
    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private synthetic e(Ljava/util/Map$Entry;)Ljava/lang/String;
    .locals 2

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 130
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "@"

    .line 131
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    iget-object v1, p0, Lcom/mimikko/user/function/login/c;->ddb:Ljava/text/SimpleDateFormat;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Date;

    invoke-virtual {v1, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "#"

    .line 133
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private kN(Ljava/lang/String;)V
    .locals 1

    .line 107
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/login/c;->dqu:Ldef/blu;

    invoke-virtual {v0, p1}, Ldef/blu;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 115
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/login/c;->dqu:Ldef/blu;

    invoke-virtual {v0, p1}, Ldef/blu;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    invoke-direct {p0}, Lcom/mimikko/user/function/login/c;->aAS()Ljava/lang/String;

    move-result-object p1

    .line 117
    invoke-static {}, Ldef/blz;->aCQ()Ldef/blz;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/blz;->lz(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic kO(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    return-object p0
.end method

.method private static synthetic kP(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 137
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$2OwVV6A8hpkCLCNw8mGuihzg4dM(Lcom/mimikko/user/function/login/c;Ljava/util/Map$Entry;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/c;->e(Ljava/util/Map$Entry;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$460Ayd3BTGX9BqvICSm-VqJRajw(Lcom/mimikko/user/function/login/c;Ldef/ij;Ljava/util/List;Landroid/app/Activity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/mimikko/user/function/login/c;->a(Ldef/ij;Ljava/util/List;Landroid/app/Activity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$5k9jBMAnoRPb9tnQ8pCJtz6-HZU(Lcom/mimikko/user/function/login/c;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/c;->oZ(I)V

    return-void
.end method

.method public static synthetic lambda$CZ5_xoQAVbWOV_z_oqE3VNv27qY(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/login/c;->kO(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$EHR5Evy2jeHu0FNDvHbG6VLDWQs(Ljava/util/Map$Entry;Ljava/util/Map$Entry;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/user/function/login/c;->a(Ljava/util/Map$Entry;Ljava/util/Map$Entry;)I

    move-result p0

    return p0
.end method

.method public static synthetic lambda$LVtJCZfv_fb7RK6OK3Jc12ZD3bc(Lcom/mimikko/user/function/login/c;Ljava/util/List;Ljava/util/Map$Entry;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/login/c;->a(Ljava/util/List;Ljava/util/Map$Entry;)V

    return-void
.end method

.method public static synthetic lambda$NzC8fy8BkajuQOkO1FPSWySFHRQ(Lcom/mimikko/user/function/login/c;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/c;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic lambda$O0AaFoKhlUlTFVP0fZokmwzqXhI(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/login/c;->kP(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$hL7wDAbZKchdRNgBIPn3knrhQyY(Ljava/util/Map$Entry;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/login/c;->d(Ljava/util/Map$Entry;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$sTZDOfnrM9g8z5aIXMdIjpx-N8Q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/user/function/login/c;->am(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic oZ(I)V
    .locals 2

    .line 239
    iget-object v0, p0, Lcom/mimikko/user/function/login/c;->dqw:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/PopupWindow;

    if-nez v0, :cond_0

    return-void

    .line 243
    :cond_0
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/widget/PopupWindow;->update(II)V

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;Ldef/ij;)Landroid/widget/PopupWindow;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/view/View;",
            "Ljava/lang/Runnable;",
            "Ldef/ij<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/widget/PopupWindow;"
        }
    .end annotation

    .line 150
    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 154
    :cond_0
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/c;->ao(Landroid/app/Activity;)V

    .line 156
    invoke-virtual {p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget v2, Lcom/mimikko/user/b$l;->dialog_recyclerview:I

    .line 157
    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    .line 159
    new-instance v1, Lcom/mimikko/user/function/login/c$a;

    const/high16 v2, 0x3f800000    # 1.0f

    .line 160
    invoke-static {p1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x1

    invoke-direct {v1, p1, v3, v2}, Lcom/mimikko/user/function/login/c$a;-><init>(Landroid/content/Context;II)V

    .line 161
    sget v2, Lcom/mimikko/user/b$h;->preference_divider:I

    invoke-static {p1, v2}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimikko/user/function/login/c$a;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 162
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 164
    invoke-direct {p0, p1, v0, p4}, Lcom/mimikko/user/function/login/c;->a(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;Ldef/ij;)Lcom/mimikko/common/utils/AutoAdapter;

    move-result-object p4

    .line 166
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/mimikko/user/function/login/c;->dqv:Ljava/lang/ref/WeakReference;

    .line 167
    invoke-virtual {v0, p4}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 168
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result p4

    const/4 v1, 0x0

    .line 170
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 171
    invoke-virtual {v0, p4, v2}, Landroid/support/v7/widget/RecyclerView;->measure(II)V

    .line 173
    new-instance v2, Landroid/widget/PopupWindow;

    .line 176
    invoke-virtual {v0}, Landroid/support/v7/widget/RecyclerView;->getMeasuredHeight()I

    move-result v4

    invoke-direct {v2, v0, p4, v4}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    .line 180
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v0, Lcom/mimikko/user/b$h;->bg_user_accounts_popup_window:I

    .line 182
    invoke-virtual {p1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    .line 179
    invoke-static {p4, v0, p1}, Landroid/support/v4/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 178
    invoke-virtual {v2, p1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 184
    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 185
    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 186
    new-instance p1, Lcom/mimikko/user/function/login/-$$Lambda$c$NzC8fy8BkajuQOkO1FPSWySFHRQ;

    invoke-direct {p1, p0, p3}, Lcom/mimikko/user/function/login/-$$Lambda$c$NzC8fy8BkajuQOkO1FPSWySFHRQ;-><init>(Lcom/mimikko/user/function/login/c;Ljava/lang/Runnable;)V

    invoke-virtual {v2, p1}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 194
    sget p1, Lcom/mimikko/user/b$r;->anim_popup_window:I

    invoke-virtual {v2, p1}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    const/4 p1, 0x2

    .line 195
    new-array p1, p1, [I

    .line 196
    invoke-virtual {p2, p1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 197
    aget p3, p1, v1

    aget p1, p1, v3

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p4

    add-int/2addr p1, p4

    invoke-virtual {v2, p2, v1, p3, p1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 198
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/mimikko/user/function/login/c;->dqw:Ljava/lang/ref/WeakReference;

    return-object v2

    :cond_1
    :goto_0
    return-object v1
.end method

.method public aAQ()Z
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/mimikko/user/function/login/c;->dqu:Ldef/blu;

    invoke-virtual {v0}, Ldef/blu;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aAR()V
    .locals 7

    .line 83
    invoke-static {}, Ldef/blz;->aCQ()Ldef/blz;

    move-result-object v0

    invoke-virtual {v0}, Ldef/blz;->aCT()Ljava/lang/String;

    move-result-object v0

    .line 84
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const-string v1, "#"

    .line 88
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 90
    array-length v1, v0

    const/4 v2, 0x1

    if-ge v1, v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    const/4 v3, 0x0

    .line 94
    :goto_0
    array-length v4, v0

    if-ge v3, v4, :cond_2

    .line 96
    :try_start_0
    aget-object v4, v0, v3

    const-string v5, "@"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 97
    iget-object v5, p0, Lcom/mimikko/user/function/login/c;->ddb:Ljava/text/SimpleDateFormat;

    aget-object v6, v4, v2

    invoke-virtual {v5, v6}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v5

    .line 98
    iget-object v6, p0, Lcom/mimikko/user/function/login/c;->dqu:Ldef/blu;

    aget-object v4, v4, v1

    invoke-virtual {v6, v4, v5}, Ldef/blu;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/regex/PatternSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public aAT()V
    .locals 1

    const/4 v0, 0x0

    .line 267
    iput-object v0, p0, Lcom/mimikko/user/function/login/c;->dqw:Ljava/lang/ref/WeakReference;

    .line 268
    iput-object v0, p0, Lcom/mimikko/user/function/login/c;->dqv:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public kM(Ljava/lang/String;)V
    .locals 2

    .line 63
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 66
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/login/c;->dqu:Ldef/blu;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, p1, v1}, Ldef/blu;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    invoke-direct {p0}, Lcom/mimikko/user/function/login/c;->aAS()Ljava/lang/String;

    move-result-object p1

    .line 70
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 73
    :cond_1
    invoke-static {}, Ldef/blz;->aCQ()Ldef/blz;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/blz;->lz(Ljava/lang/String;)V

    return-void
.end method
