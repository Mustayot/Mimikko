.class public Lcom/mimikko/servant/function/debug/ServantDebugActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "ServantDebugActivity.java"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;
.implements Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/servant/debug"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ServantDebugActivity"


# instance fields
.field Ua:Landroid/widget/ImageView;

.field private dfV:Ldef/bky;

.field private dgA:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field dgB:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/servant/models/ActionCategory;",
            ">;"
        }
    .end annotation
.end field

.field dgC:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/servant/models/ServantAction;",
            ">;"
        }
    .end annotation
.end field

.field dgD:Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;

.field dgv:Landroid/widget/TextView;

.field dgw:Landroid/widget/TextView;

.field dgx:Landroid/widget/TextView;

.field dgy:Landroid/widget/TextView;

.field dgz:Landroid/widget/RadioGroup;

.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 82
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 94
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgA:Ljava/util/Map;

    .line 98
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgB:Ljava/util/List;

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgC:Ljava/util/List;

    return-void
.end method

.method private static synthetic a(Ljava/util/List;Ljava/lang/Integer;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 349
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 350
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "(\u9700\u8981\u4e0b\u8f7d)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 352
    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)Ljava/util/Map;
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgA:Ljava/util/Map;

    return-object p0
.end method

.method private synthetic a(ILdef/bgh;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 307
    iget p4, p2, Ldef/bgh;->value:I

    if-eq p1, p4, :cond_0

    .line 308
    iget p1, p2, Ldef/bgh;->value:I

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/models/ServantEntity;

    invoke-virtual {p1}, Lcom/mimikko/servant/models/ServantEntity;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->jq(Ljava/lang/String;)V

    .line 309
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axK()V

    :cond_0
    return-void
.end method

.method private static synthetic a(Ldef/bgh;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 305
    iput p2, p0, Ldef/bgh;->value:I

    return-void
.end method

.method private synthetic a(Ldef/bgh;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 238
    iget p3, p1, Ldef/bgh;->value:I

    if-ltz p3, :cond_1

    .line 239
    iget p1, p1, Ldef/bgh;->value:I

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 240
    invoke-static {p1}, Lcom/mimikko/servant/function/debug/a;->jo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 241
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_0

    const-string p1, "ServantDebugActivity"

    const-string p2, " servant id is null"

    .line 242
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, " servant id is null"

    .line 243
    invoke-static {p0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void

    .line 246
    :cond_0
    invoke-static {p2}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 247
    invoke-static {}, Lcom/mimikko/servant/beans/ServantFileAction;->newBuilder()Lcom/mimikko/servant/beans/ServantFileAction$Builder;

    move-result-object p4

    .line 248
    invoke-virtual {p4, p2}, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->setServantId(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantFileAction$Builder;

    move-result-object p2

    const-string p4, "tag_for_test"

    .line 249
    invoke-virtual {p2, p4}, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->setTag(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantFileAction$Builder;

    move-result-object p2

    const-string p4, "servant"

    .line 250
    invoke-virtual {p2, p4}, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->setHandler(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantFileAction$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->build()Lcom/mimikko/servant/beans/ServantFileAction;

    move-result-object p2

    .line 251
    sget-object p4, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    invoke-static {p0, p1, p3, p4, p2}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Parcelable;)V

    :cond_1
    return-void
.end method

.method private synthetic a(Ljava/util/List;ILjava/util/List;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 360
    invoke-interface {p1, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, p2, :cond_1

    .line 362
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p3, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 363
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object p2

    invoke-interface {p1, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/mimikko/servant/utils/f;->setServantLevel(I)V

    .line 364
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->aoW()V

    .line 365
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axK()V

    goto :goto_0

    .line 367
    :cond_0
    invoke-direct {p0, v0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->oH(I)V

    .line 370
    :cond_1
    :goto_0
    invoke-interface {p4}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private synthetic a(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 441
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/mimikko/common/config/enums/Language;->from(Ljava/lang/String;)Lcom/mimikko/common/config/enums/Language;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/utils/f;->b(Lcom/mimikko/common/config/enums/Language;)V

    .line 442
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->aoW()V

    .line 443
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axK()V

    .line 444
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private synthetic a(Ljava/util/List;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-gez p4, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 186
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt p4, p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    or-int p1, v2, v0

    if-eqz p1, :cond_2

    .line 187
    invoke-interface {p3}, Landroid/content/DialogInterface;->dismiss()V

    .line 189
    :cond_2
    invoke-interface {p2, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/beans/ServantAppearance;

    invoke-static {p0, p1}, Lcom/mimikko/servant/utils/g;->a(Landroid/content/Context;Lcom/mimikko/servant/beans/ServantAppearance;)Z

    .line 190
    invoke-interface {p3}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private static synthetic a([ZLandroid/content/DialogInterface;IZ)V
    .locals 0

    const/4 p1, 0x0

    if-nez p2, :cond_0

    if-eqz p3, :cond_1

    .line 485
    invoke-static {p0, p1}, Ljava/util/Arrays;->fill([ZZ)V

    const/4 p2, 0x1

    .line 486
    aput-boolean p2, p0, p1

    goto :goto_0

    .line 489
    :cond_0
    aput-boolean p1, p0, p1

    .line 490
    aput-boolean p3, p0, p2

    :cond_1
    :goto_0
    return-void
.end method

.method private synthetic a([ZLjava/util/List;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 494
    iget-object p3, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgB:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->clear()V

    const/4 p3, 0x0

    .line 495
    aget-boolean p3, p1, p3

    if-nez p3, :cond_1

    const/4 p3, 0x1

    .line 496
    :goto_0
    array-length p4, p1

    if-ge p3, p4, :cond_1

    .line 497
    aget-boolean p4, p1, p3

    if-eqz p4, :cond_0

    .line 498
    iget-object p4, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgB:Ljava/util/List;

    add-int/lit8 v0, p3, -0x1

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 502
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axK()V

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/servant/models/ServantEntity;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 295
    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantEntity;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private synthetic aK(Landroid/view/View;)V
    .locals 1

    .line 134
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/servant/my"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic aN(Landroid/view/View;)V
    .locals 0

    .line 171
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axD()V

    return-void
.end method

.method private synthetic aO(Landroid/view/View;)V
    .locals 0

    .line 169
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axC()V

    return-void
.end method

.method private synthetic aP(Landroid/view/View;)V
    .locals 0

    .line 167
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axB()V

    return-void
.end method

.method private aoW()V
    .locals 3

    .line 284
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azo()Lcom/mimikko/servant/models/ServantEntity;

    move-result-object v0

    .line 285
    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgv:Landroid/widget/TextView;

    invoke-interface {v0}, Lcom/mimikko/servant/models/Servant;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 286
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgw:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7b49\u7ea7: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 287
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgx:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bed\u8a00: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/common/config/enums/Language;->getDisplayName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 289
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    invoke-static {}, Lcom/mimikko/servant/utils/g;->azq()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->Ua:Landroid/widget/ImageView;

    invoke-virtual {v0, p0, v1, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method private axB()V
    .locals 5

    .line 178
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azr()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mimikko/servant/function/debug/a;->ak(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 179
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 180
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/servant/beans/ServantAppearance;

    .line 181
    invoke-virtual {v3}, Lcom/mimikko/servant/beans/ServantAppearance;->getDisplayName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 183
    :cond_0
    new-instance v2, Ldef/bfz$a;

    invoke-direct {v2, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v3, Lcom/mimikko/servant/b$n;->servant_appearance:I

    .line 184
    invoke-virtual {v2, v3}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v2

    const/4 v3, -0x1

    new-instance v4, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$oz3FTsOJ2vov0Fe5fFqVfrzUiog;

    invoke-direct {v4, p0, v1, v0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$oz3FTsOJ2vov0Fe5fFqVfrzUiog;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Ljava/util/List;Ljava/util/List;)V

    .line 185
    invoke-virtual {v2, v1, v3, v4}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 192
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method private axC()V
    .locals 6

    .line 201
    invoke-static {}, Lcom/mimikko/servant/function/debug/a;->axA()Ljava/util/List;

    move-result-object v0

    .line 202
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u672a\u627e\u5230\u4efb\u4f55zip\u6587\u4ef6"

    .line 203
    invoke-static {p0, v1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    .line 205
    :cond_0
    invoke-static {v0}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object v1

    sget-object v2, Lcom/mimikko/servant/function/debug/-$$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw;

    .line 206
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v1

    .line 207
    invoke-virtual {v1}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object v1

    invoke-virtual {v1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 208
    new-instance v2, Ldef/bgh;

    const/4 v3, -0x1

    invoke-direct {v2, v3}, Ldef/bgh;-><init>(I)V

    .line 209
    new-instance v4, Ldef/bfz$a;

    invoke-direct {v4, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v5, "\u8bf7\u9009\u62e9\u76ae\u80a4\u6587\u4ef6"

    .line 210
    invoke-virtual {v4, v5}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v4

    new-instance v5, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$VzW5yriUTkOKIWeF_kINQY43BFw;

    invoke-direct {v5, v2}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$VzW5yriUTkOKIWeF_kINQY43BFw;-><init>(Ldef/bgh;)V

    .line 211
    invoke-virtual {v4, v1, v3, v5}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v1

    const v3, 0x104000a

    new-instance v4, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$l6ET8267CpVBiFkJDFRgujYhU6U;

    invoke-direct {v4, p0, v2, v0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$l6ET8267CpVBiFkJDFRgujYhU6U;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Ldef/bgh;Ljava/util/List;)V

    .line 212
    invoke-virtual {v1, v3, v4}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 217
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 218
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method private axD()V
    .locals 6

    .line 226
    invoke-static {}, Lcom/mimikko/servant/function/debug/a;->axA()Ljava/util/List;

    move-result-object v0

    .line 227
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u672a\u627e\u5230\u4efb\u4f55zip\u6587\u4ef6"

    .line 228
    invoke-static {p0, v1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    .line 230
    :cond_0
    invoke-static {v0}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object v1

    sget-object v2, Lcom/mimikko/servant/function/debug/-$$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw;

    .line 231
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v1

    .line 232
    invoke-virtual {v1}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object v1

    invoke-virtual {v1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 233
    new-instance v2, Ldef/bgh;

    const/4 v3, -0x1

    invoke-direct {v2, v3}, Ldef/bgh;-><init>(I)V

    .line 234
    new-instance v4, Ldef/bfz$a;

    invoke-direct {v4, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v5, "\u8bf7\u9009\u62e9\u52a9\u624b\u6587\u4ef6"

    .line 235
    invoke-virtual {v4, v5}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v4

    new-instance v5, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$F1Ou7phc6brvpyAwSC_sHSE8erA;

    invoke-direct {v5, v2}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$F1Ou7phc6brvpyAwSC_sHSE8erA;-><init>(Ldef/bgh;)V

    .line 236
    invoke-virtual {v4, v1, v3, v5}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v1

    const v3, 0x104000a

    new-instance v4, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$neO5kIuPpNSRdXD2pzmvz7-vxAo;

    invoke-direct {v4, p0, v2, v0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$neO5kIuPpNSRdXD2pzmvz7-vxAo;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Ldef/bgh;Ljava/util/List;)V

    .line 237
    invoke-virtual {v1, v3, v4}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 256
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 257
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method private axE()V
    .locals 3

    .line 267
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 268
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v0

    .line 269
    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dfV:Ldef/bky;

    invoke-interface {v1, v0}, Ldef/bky;->jy(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcom/mimikko/servant/function/debug/ServantDebugActivity$1;

    invoke-direct {v2, p0, v0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$1;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Ljava/lang/String;)V

    .line 275
    invoke-virtual {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->agL()Ldef/bnu;

    move-result-object v0

    .line 269
    invoke-static {v1, v2, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    :cond_0
    return-void
.end method

.method private axF()Lcom/mimikko/servant/utils/f;
    .locals 1

    .line 280
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    return-object v0
.end method

.method private axG()V
    .locals 6

    .line 294
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axp()Ldef/bra;

    move-result-object v0

    const-class v1, Lcom/mimikko/servant/models/ServantEntity;

    const/4 v2, 0x0

    new-array v2, v2, [Lio/requery/meta/n;

    invoke-virtual {v0, v1, v2}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v0

    .line 295
    invoke-interface {v0}, Lio/requery/query/aq;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/brc;

    invoke-virtual {v0}, Ldef/brc;->aJl()Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fCt3W7LQy1UGSO10bgqdU2KsQCI;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fCt3W7LQy1UGSO10bgqdU2KsQCI;

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    .line 296
    invoke-virtual {v0}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 298
    invoke-static {v0}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object v1

    sget-object v2, Lcom/mimikko/servant/function/debug/-$$Lambda$8gVp_QsHXXCebeldOBFf8sEGAqk;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$8gVp_QsHXXCebeldOBFf8sEGAqk;

    .line 299
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v1

    .line 300
    invoke-virtual {v1}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object v1

    invoke-virtual {v1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 301
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azo()Lcom/mimikko/servant/models/ServantEntity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/servant/models/ServantEntity;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 302
    new-instance v3, Ldef/bgh;

    invoke-direct {v3, v2}, Ldef/bgh;-><init>(I)V

    .line 303
    new-instance v4, Ldef/bfz$a;

    invoke-direct {v4, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v5, "\u9009\u62e9\u52a9\u624b"

    .line 304
    invoke-virtual {v4, v5}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v4

    new-instance v5, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$P7pK12B_xXW0XsFwbnkUDCIRLUQ;

    invoke-direct {v5, v3}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$P7pK12B_xXW0XsFwbnkUDCIRLUQ;-><init>(Ldef/bgh;)V

    .line 305
    invoke-virtual {v4, v1, v2, v5}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v1

    new-instance v4, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$gIY9Z3sfDHcIS-urZCuxTgh9s4w;

    invoke-direct {v4, p0, v2, v3, v0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$gIY9Z3sfDHcIS-urZCuxTgh9s4w;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;ILdef/bgh;Ljava/util/List;)V

    const v0, 0x104000a

    .line 306
    invoke-virtual {v1, v0, v4}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 312
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 313
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method private axH()V
    .locals 8

    .line 329
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 330
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v1

    .line 331
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v2

    .line 332
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axp()Ldef/bra;

    move-result-object v3

    const/4 v4, 0x1

    new-array v5, v4, [Lio/requery/query/l;

    sget-object v6, Lcom/mimikko/servant/models/ServantActionEntity;->LEVEL:Lio/requery/meta/n;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v3, v5}, Ldef/bra;->a([Lio/requery/query/l;)Lio/requery/query/aq;

    move-result-object v3

    .line 333
    invoke-interface {v3}, Lio/requery/query/aq;->aHR()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/requery/query/j;

    sget-object v5, Lcom/mimikko/servant/models/ServantActionEntity;->SERVANT_ID:Lio/requery/meta/n;

    .line 334
    invoke-interface {v5, v0}, Lio/requery/meta/n;->bS(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/query/f;

    invoke-interface {v3, v5}, Lio/requery/query/j;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v3

    sget-object v5, Lcom/mimikko/servant/models/ServantActionEntity;->LANGUAGE:Lio/requery/meta/n;

    .line 335
    invoke-interface {v5, v2}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/query/f;

    invoke-interface {v3, v2}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/query/ay;

    .line 336
    invoke-interface {v2}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/brc;

    invoke-virtual {v2}, Ldef/brc;->aJl()Lio/reactivex/Observable;

    move-result-object v2

    sget-object v3, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fj605T4FtWBDoSCuvLysbkHEnBo;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$fj605T4FtWBDoSCuvLysbkHEnBo;

    invoke-virtual {v2, v3}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v2

    .line 337
    invoke-virtual {v2}, Lio/reactivex/Observable;->sorted()Lio/reactivex/Observable;

    move-result-object v2

    .line 338
    invoke-virtual {v2}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object v2

    invoke-virtual {v2}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 340
    iget-object v3, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgA:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_0

    .line 342
    invoke-static {v4, v0}, Lio/reactivex/Observable;->range(II)Lio/reactivex/Observable;

    move-result-object v0

    .line 343
    invoke-virtual {v0}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    goto :goto_0

    .line 345
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 347
    :goto_0
    invoke-static {v0}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object v3

    new-instance v4, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$mN-xsVawBzV_3U2V5N25VCxIeB8;

    invoke-direct {v4, v2}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$mN-xsVawBzV_3U2V5N25VCxIeB8;-><init>(Ljava/util/List;)V

    .line 348
    invoke-virtual {v3, v4}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v3

    .line 354
    invoke-virtual {v3}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object v3

    invoke-virtual {v3}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 355
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    .line 357
    new-instance v5, Ldef/bfz$a;

    invoke-direct {v5, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v6, "\u9009\u62e9\u7b49\u7ea7"

    .line 358
    invoke-virtual {v5, v6}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v5

    new-instance v6, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$hvfdFUwYiWL_q8aAwnpAD7Ir_Sk;

    invoke-direct {v6, p0, v0, v1, v2}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$hvfdFUwYiWL_q8aAwnpAD7Ir_Sk;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Ljava/util/List;ILjava/util/List;)V

    .line 359
    invoke-virtual {v5, v3, v4, v6}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 371
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method private axI()V
    .locals 7

    .line 426
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 427
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v1

    .line 428
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v2

    .line 429
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axp()Ldef/bra;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Lio/requery/query/l;

    sget-object v5, Lcom/mimikko/servant/models/ServantActionEntity;->LANGUAGE:Lio/requery/meta/n;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v3, v4}, Ldef/bra;->a([Lio/requery/query/l;)Lio/requery/query/aq;

    move-result-object v3

    .line 430
    invoke-interface {v3}, Lio/requery/query/aq;->aHR()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/requery/query/j;

    sget-object v4, Lcom/mimikko/servant/models/ServantActionEntity;->SERVANT_ID:Lio/requery/meta/n;

    .line 431
    invoke-interface {v4, v0}, Lio/requery/meta/n;->bS(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/f;

    invoke-interface {v3, v0}, Lio/requery/query/j;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v0

    sget-object v3, Lcom/mimikko/servant/models/ServantActionEntity;->LEVEL:Lio/requery/meta/n;

    .line 432
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v3, v1}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {v0, v1}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/ay;

    .line 433
    invoke-interface {v0}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/brc;

    invoke-virtual {v0}, Ldef/brc;->aJl()Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$HZx1Y0MNpJEVKbWU2WcfJW1ue70;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$HZx1Y0MNpJEVKbWU2WcfJW1ue70;

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    .line 434
    invoke-virtual {v0}, Lio/reactivex/Observable;->sorted()Lio/reactivex/Observable;

    move-result-object v0

    .line 435
    invoke-virtual {v0}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 436
    invoke-interface {v0, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    .line 438
    new-instance v2, Ldef/bfz$a;

    invoke-direct {v2, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v3, "\u9009\u62e9\u8bed\u8a00"

    .line 439
    invoke-virtual {v2, v3}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v2

    new-instance v3, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$1c3EBqnF20waeBJdQRP10ik1u4A;

    invoke-direct {v3, p0, v0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$1c3EBqnF20waeBJdQRP10ik1u4A;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Ljava/util/List;)V

    .line 440
    invoke-virtual {v2, v0, v1, v3}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 445
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method private axJ()V
    .locals 7

    .line 465
    invoke-static {}, Lcom/mimikko/servant/utils/a;->ayI()Ljava/util/List;

    move-result-object v0

    .line 467
    invoke-static {v0}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object v1

    sget-object v2, Lcom/mimikko/servant/function/debug/-$$Lambda$IyS_Pd5lSGbduv2pRQVb-3Hc4Jw;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$IyS_Pd5lSGbduv2pRQVb-3Hc4Jw;

    .line 468
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v1

    .line 469
    invoke-virtual {v1}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object v1

    invoke-virtual {v1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const-string v2, "\u6240\u6709"

    const/4 v3, 0x0

    .line 470
    invoke-interface {v1, v3, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 471
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Z

    const/4 v4, 0x0

    .line 472
    :goto_0
    array-length v5, v2

    if-ge v4, v5, :cond_1

    if-nez v4, :cond_0

    .line 474
    iget-object v5, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgB:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    aput-boolean v5, v2, v3

    goto :goto_1

    .line 476
    :cond_0
    iget-object v5, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgB:Ljava/util/List;

    add-int/lit8 v6, v4, -0x1

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    aput-boolean v5, v2, v4

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 480
    :cond_1
    new-instance v3, Ldef/bfz$a;

    invoke-direct {v3, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v4, "\u9009\u62e9\u7c7b\u522b"

    .line 481
    invoke-virtual {v3, v4}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v3

    new-instance v4, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$WIc2H1Fgn6BFySNzphaDxLi4MXw;

    invoke-direct {v4, v2}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$WIc2H1Fgn6BFySNzphaDxLi4MXw;-><init>([Z)V

    .line 482
    invoke-virtual {v3, v1, v2, v4}, Ldef/bfz$a;->a(Ljava/util/List;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Ldef/bfz$a;

    move-result-object v1

    const v3, 0x104000a

    new-instance v4, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$_kE4CYlBCPN4i1j06oulLv0OxfE;

    invoke-direct {v4, p0, v2, v0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$_kE4CYlBCPN4i1j06oulLv0OxfE;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;[ZLjava/util/List;)V

    .line 493
    invoke-virtual {v1, v3, v4}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 504
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 505
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method private axK()V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    const-string v0, "refreshCategories"

    .line 511
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 512
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgB:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 513
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgy:Landroid/widget/TextView;

    const-string v1, "\u6240\u6709\u7c7b\u522b"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 515
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgB:Ljava/util/List;

    invoke-static {v0}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/function/debug/-$$Lambda$IyS_Pd5lSGbduv2pRQVb-3Hc4Jw;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$IyS_Pd5lSGbduv2pRQVb-3Hc4Jw;

    .line 516
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    .line 517
    invoke-virtual {v0}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$XRxOjObOkPzsm9N4iz2hvaZ8EFI;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$XRxOjObOkPzsm9N4iz2hvaZ8EFI;

    .line 518
    invoke-virtual {v0, v1}, Lio/reactivex/Single;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Single;

    move-result-object v0

    .line 519
    invoke-virtual {v0}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 520
    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgy:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 523
    :goto_0
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axp()Ldef/bra;

    move-result-object v0

    const-class v1, Lcom/mimikko/servant/models/ServantActionEntity;

    const/4 v2, 0x0

    new-array v2, v2, [Lio/requery/meta/n;

    .line 524
    invoke-virtual {v0, v1, v2}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->SERVANT_ID:Lio/requery/meta/n;

    .line 525
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {v0, v1}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->LEVEL:Lio/requery/meta/n;

    .line 526
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {v0, v1}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/ay;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->LANGUAGE:Lio/requery/meta/n;

    .line 527
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {v0, v1}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/ay;

    .line 528
    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgB:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 529
    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgB:Ljava/util/List;

    invoke-static {v1}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object v1

    sget-object v2, Lcom/mimikko/servant/function/debug/-$$Lambda$p1Z0zFRhfZu7Pk2TauUIli1tSYI;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$p1Z0zFRhfZu7Pk2TauUIli1tSYI;

    .line 530
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v1

    invoke-virtual {v1}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object v1

    invoke-virtual {v1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 531
    sget-object v2, Lcom/mimikko/servant/models/ServantActionEntity;->CATEGORY_ID:Lio/requery/meta/n;

    invoke-interface {v2, v1}, Lio/requery/meta/n;->g(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {v0, v1}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    .line 533
    :cond_1
    invoke-interface {v0}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/brc;

    invoke-virtual {v0}, Ldef/brc;->aJl()Lio/reactivex/Observable;

    move-result-object v0

    .line 534
    invoke-virtual {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->agL()Ldef/bnu;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->compose(Lio/reactivex/ObservableTransformer;)Lio/reactivex/Observable;

    move-result-object v0

    .line 535
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 536
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 537
    invoke-virtual {v0}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$y5zCBFu3-CZn_xf50X3ISDGMpN0;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$y5zCBFu3-CZn_xf50X3ISDGMpN0;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)V

    sget-object v2, Lcom/mimikko/servant/function/debug/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;->INSTANCE:Lcom/mimikko/servant/function/debug/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;

    .line 538
    invoke-virtual {v0, v1, v2}, Lio/reactivex/Single;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    const-string v0, "refreshCategories"

    .line 545
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method

.method private axL()V
    .locals 3

    .line 578
    invoke-static {}, Ldef/ee;->ey()Ldef/ee;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/ee;->check(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 579
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v1, "\u63d0\u793a!"

    .line 580
    invoke-virtual {v0, v1}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const-string v1, "\u60a8\u7684\u624b\u673a\u6ca1\u6709\u6388\u4e88\u60ac\u6d6e\u7a97\u6743\u9650\uff0c\u8bf7\u5f00\u542f\u540e\u518d\u8bd5"

    .line 581
    invoke-virtual {v0, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const-string v1, "\u73b0\u5728\u53bb\u5f00\u542f"

    new-instance v2, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$2MRDh1_1EscDe4rFScifqmTX-C8;

    invoke-direct {v2, p0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$2MRDh1_1EscDe4rFScifqmTX-C8;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)V

    .line 582
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    const-string v1, "\u6682\u4e0d\u5f00\u542f"

    const/4 v2, 0x0

    .line 584
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void

    .line 587
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axM()V

    return-void
.end method

.method private axM()V
    .locals 4

    .line 591
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 592
    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgC:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 593
    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgD:Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;

    invoke-virtual {v1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;->getData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 594
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 595
    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 598
    :cond_0
    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgz:Landroid/widget/RadioGroup;

    invoke-virtual {v1}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v1

    sget v3, Lcom/mimikko/servant/b$i;->rb1:I

    if-ne v1, v3, :cond_2

    .line 599
    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgC:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/models/ServantAction;

    .line 600
    iget-object v2, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgD:Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;

    invoke-virtual {v2}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;->getData()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    if-gtz v1, :cond_1

    const/4 v1, 0x1

    .line 604
    :cond_1
    iget-object v2, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgD:Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;

    invoke-virtual {v2}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;->getData()Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgD:Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;

    invoke-virtual {v3}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;->getData()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v2, v1, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 606
    :cond_2
    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgC:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 609
    :cond_3
    :goto_0
    invoke-static {}, Lcom/mimikko/servant/function/debug/b;->axO()Lcom/mimikko/servant/function/debug/b;

    move-result-object v1

    .line 610
    invoke-virtual {v1, p0}, Lcom/mimikko/servant/function/debug/b;->gX(Landroid/content/Context;)V

    .line 611
    invoke-static {}, Lcom/mimikko/servant/function/debug/b;->axO()Lcom/mimikko/servant/function/debug/b;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgB:Ljava/util/List;

    invoke-virtual {v1, v0, v2}, Lcom/mimikko/servant/function/debug/b;->e(Ljava/util/List;Ljava/util/List;)V

    .line 612
    invoke-static {p0}, Lcom/mimikko/common/utils/b;->cq(Landroid/content/Context;)V

    .line 613
    invoke-virtual {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->finish()V

    return-void
.end method

.method private axN()V
    .locals 1

    .line 617
    invoke-static {}, Lcom/mimikko/servant/function/debug/b;->axO()Lcom/mimikko/servant/function/debug/b;

    move-result-object v0

    .line 618
    invoke-virtual {v0, p0}, Lcom/mimikko/servant/function/debug/b;->gY(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)Ldef/bky;
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dfV:Ldef/bky;

    return-object p0
.end method

.method private static synthetic b(Lio/requery/query/au;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 433
    invoke-interface {p0, v0}, Lio/requery/query/au;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private static synthetic b(Ldef/bgh;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 236
    iput p2, p0, Ldef/bgh;->value:I

    return-void
.end method

.method private synthetic b(Ldef/bgh;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 213
    iget p3, p1, Ldef/bgh;->value:I

    if-ltz p3, :cond_0

    .line 214
    iget p1, p1, Ldef/bgh;->value:I

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-static {p0, p1}, Lcom/mimikko/servant/function/debug/a;->e(Landroid/content/Context;Ljava/io/File;)V

    :cond_0
    return-void
.end method

.method private synthetic bn(Landroid/view/View;)V
    .locals 0

    .line 136
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axH()V

    return-void
.end method

.method private synthetic bp(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 539
    new-instance v0, Lcom/mimikko/servant/models/ServantActionEntity;

    invoke-direct {v0}, Lcom/mimikko/servant/models/ServantActionEntity;-><init>()V

    .line 540
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6240\u6709(\u5171"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\u6761)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/models/ServantActionEntity;->setDoc(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 541
    invoke-interface {p1, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 542
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgD:Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;

    invoke-virtual {v0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;->clearAll()V

    .line 543
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgD:Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;->addAll(Ljava/util/Collection;)V

    return-void
.end method

.method private static synthetic bq(Ljava/util/List;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, ","

    .line 518
    invoke-static {v0, p0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic c(Lio/requery/query/au;)Ljava/lang/Integer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 336
    invoke-interface {p0, v0}, Lio/requery/query/au;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    return-object p0
.end method

.method private synthetic c(ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 379
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->oI(I)V

    return-void
.end method

.method private static synthetic c(Ldef/bgh;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 211
    iput p2, p0, Ldef/bgh;->value:I

    return-void
.end method

.method private synthetic cs(Landroid/view/View;)V
    .locals 0

    .line 142
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axN()V

    return-void
.end method

.method private synthetic ct(Landroid/view/View;)V
    .locals 0

    .line 141
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axL()V

    return-void
.end method

.method private synthetic cu(Landroid/view/View;)V
    .locals 0

    .line 138
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axJ()V

    return-void
.end method

.method private synthetic cv(Landroid/view/View;)V
    .locals 0

    .line 137
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axI()V

    return-void
.end method

.method private synthetic cw(Landroid/view/View;)V
    .locals 0

    .line 135
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axG()V

    return-void
.end method

.method private jq(Ljava/lang/String;)V
    .locals 1

    .line 318
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azs()V

    .line 321
    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->kj(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantLocalInfo;

    move-result-object v0

    .line 320
    invoke-static {p0, p1, v0}, Lcom/mimikko/servant/utils/g;->a(Landroid/content/Context;Ljava/lang/String;Lcom/mimikko/servant/beans/ServantLocalInfo;)Z

    .line 322
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->aoW()V

    return-void
.end method

.method public static synthetic lambda$1c3EBqnF20waeBJdQRP10ik1u4A(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->a(Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$2MRDh1_1EscDe4rFScifqmTX-C8(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->n(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$5N_v5CYKvjkuTLBVO9TCl03_FcE(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->cw(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$5bTElu-mAcoOFW5TOuzLfQY4LGE(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->bn(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$60GsIugpFCreQUFR8wkPAMuIm2U(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->ct(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$Ei3n5tQic2QD2a1oLutQ3WORgIo(Lcom/mimikko/servant/function/debug/ServantDebugActivity;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->c(ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$F1Ou7phc6brvpyAwSC_sHSE8erA(Ldef/bgh;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->b(Ldef/bgh;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$HZx1Y0MNpJEVKbWU2WcfJW1ue70(Lio/requery/query/au;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->b(Lio/requery/query/au;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$K-ez_BIPXzbpbKSaR2RDxbQdtv4(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->aO(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$N4yBTmZbAZf_sZtfIdEFV2exckU(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->aN(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$P7pK12B_xXW0XsFwbnkUDCIRLUQ(Ldef/bgh;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->a(Ldef/bgh;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$R1qpkViUih0fIFWTN72pnq2L-uQ(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->cs(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$VzW5yriUTkOKIWeF_kINQY43BFw(Ldef/bgh;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->c(Ldef/bgh;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$W6tgLr2QzDI_nB4roSehWbyzmCU(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->aP(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$WIc2H1Fgn6BFySNzphaDxLi4MXw([ZLandroid/content/DialogInterface;IZ)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->a([ZLandroid/content/DialogInterface;IZ)V

    return-void
.end method

.method public static synthetic lambda$XRxOjObOkPzsm9N4iz2hvaZ8EFI(Ljava/util/List;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->bq(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$_kE4CYlBCPN4i1j06oulLv0OxfE(Lcom/mimikko/servant/function/debug/ServantDebugActivity;[ZLjava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->a([ZLjava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$fCt3W7LQy1UGSO10bgqdU2KsQCI(Lcom/mimikko/servant/models/ServantEntity;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->a(Lcom/mimikko/servant/models/ServantEntity;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$fj605T4FtWBDoSCuvLysbkHEnBo(Lio/requery/query/au;)Ljava/lang/Integer;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->c(Lio/requery/query/au;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$gIY9Z3sfDHcIS-urZCuxTgh9s4w(Lcom/mimikko/servant/function/debug/ServantDebugActivity;ILdef/bgh;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->a(ILdef/bgh;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$hvfdFUwYiWL_q8aAwnpAD7Ir_Sk(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Ljava/util/List;ILjava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->a(Ljava/util/List;ILjava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$i3szHX3bSDOh0EWV7PKwnnNlC0k(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->cv(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$jeeHrJ0L2AsfTlEgJcprKLnaQK8(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->aK(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$l6ET8267CpVBiFkJDFRgujYhU6U(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Ldef/bgh;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->b(Ldef/bgh;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$mN-xsVawBzV_3U2V5N25VCxIeB8(Ljava/util/List;Ljava/lang/Integer;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->a(Ljava/util/List;Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$neO5kIuPpNSRdXD2pzmvz7-vxAo(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Ldef/bgh;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->a(Ldef/bgh;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$oz3FTsOJ2vov0Fe5fFqVfrzUiog(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Ljava/util/List;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->a(Ljava/util/List;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$xqLSsuBpTTfL1dS27b5RzGOso7E(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->cu(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$y5zCBFu3-CZn_xf50X3ISDGMpN0(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->bp(Ljava/util/List;)V

    return-void
.end method

.method private synthetic n(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 583
    invoke-static {}, Ldef/ee;->ey()Ldef/ee;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/ee;->v(Landroid/content/Context;)Z

    return-void
.end method

.method private oH(I)V
    .locals 3

    .line 375
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v1, "\u4e0b\u8f7d\u63d0\u793a"

    .line 376
    invoke-virtual {v0, v1}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9700\u8981\u4e0b\u8f7dlevel"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\u7684\u8bed\u97f3"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 377
    invoke-virtual {v0, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$Ei3n5tQic2QD2a1oLutQ3WORgIo;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$Ei3n5tQic2QD2a1oLutQ3WORgIo;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;I)V

    const p1, 0x104000a

    .line 378
    invoke-virtual {v0, p1, v1}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    .line 381
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 382
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method private oI(I)V
    .locals 5

    .line 386
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 387
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v1

    .line 388
    invoke-virtual {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->acz()V

    .line 389
    iget-object v2, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dfV:Ldef/bky;

    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-interface {v2, v3, p1, v1, v4}, Ldef/bky;->a(Ljava/lang/String;ILjava/lang/String;I)Lio/reactivex/Observable;

    move-result-object v2

    new-instance v3, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;

    invoke-direct {v3, p0, p1, v1, v0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$2;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;ILjava/lang/String;Ljava/lang/String;)V

    .line 422
    invoke-virtual {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->agL()Ldef/bnu;

    move-result-object p1

    .line 389
    invoke-static {v2, v3, p1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method


# virtual methods
.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public acf()V
    .locals 2

    .line 166
    sget v0, Lcom/mimikko/servant/b$i;->btn_change_skin:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$W6tgLr2QzDI_nB4roSehWbyzmCU;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$W6tgLr2QzDI_nB4roSehWbyzmCU;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)V

    .line 167
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 169
    sget v0, Lcom/mimikko/servant/b$i;->btn_load_skin:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$K-ez_BIPXzbpbKSaR2RDxbQdtv4;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$K-ez_BIPXzbpbKSaR2RDxbQdtv4;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 171
    sget v0, Lcom/mimikko/servant/b$i;->btn_load_servant:I

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$N4yBTmZbAZf_sZtfIdEFV2exckU;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$N4yBTmZbAZf_sZtfIdEFV2exckU;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method acz()V
    .locals 1

    .line 450
    invoke-static {p0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method dismissDialog()V
    .locals 1

    .line 454
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 455
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 457
    iput-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 104
    sget v0, Lcom/mimikko/servant/b$l;->activity_servant_debug:I

    return v0
.end method

.method public jp(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30024
    .end annotation

    .line 263
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5bfc\u5165"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->hR(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u6570\u636e\u5305\u6210\u529f"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected o(Landroid/os/Bundle;)V
    .locals 1

    .line 126
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    .line 127
    sget p1, Lcom/mimikko/servant/b$i;->image:I

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->Ua:Landroid/widget/ImageView;

    .line 128
    sget p1, Lcom/mimikko/servant/b$i;->btn_name:I

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgv:Landroid/widget/TextView;

    .line 129
    sget p1, Lcom/mimikko/servant/b$i;->btn_level:I

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgw:Landroid/widget/TextView;

    .line 130
    sget p1, Lcom/mimikko/servant/b$i;->btn_lan:I

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgx:Landroid/widget/TextView;

    .line 131
    sget p1, Lcom/mimikko/servant/b$i;->selected_categories:I

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgy:Landroid/widget/TextView;

    .line 132
    sget p1, Lcom/mimikko/servant/b$i;->rg:I

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioGroup;

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgz:Landroid/widget/RadioGroup;

    .line 133
    sget p1, Lcom/mimikko/servant/b$i;->btn_settings:I

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$jeeHrJ0L2AsfTlEgJcprKLnaQK8;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$jeeHrJ0L2AsfTlEgJcprKLnaQK8;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 135
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgv:Landroid/widget/TextView;

    new-instance v0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$5N_v5CYKvjkuTLBVO9TCl03_FcE;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$5N_v5CYKvjkuTLBVO9TCl03_FcE;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 136
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgw:Landroid/widget/TextView;

    new-instance v0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$5bTElu-mAcoOFW5TOuzLfQY4LGE;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$5bTElu-mAcoOFW5TOuzLfQY4LGE;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgx:Landroid/widget/TextView;

    new-instance v0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$i3szHX3bSDOh0EWV7PKwnnNlC0k;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$i3szHX3bSDOh0EWV7PKwnnNlC0k;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 138
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgy:Landroid/widget/TextView;

    new-instance v0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$xqLSsuBpTTfL1dS27b5RzGOso7E;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$xqLSsuBpTTfL1dS27b5RzGOso7E;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgz:Landroid/widget/RadioGroup;

    invoke-virtual {p1, p0}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 140
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgz:Landroid/widget/RadioGroup;

    sget v0, Lcom/mimikko/servant/b$i;->rb1:I

    invoke-virtual {p1, v0}, Landroid/widget/RadioGroup;->check(I)V

    .line 141
    sget p1, Lcom/mimikko/servant/b$i;->btn_start:I

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$60GsIugpFCreQUFR8wkPAMuIm2U;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$60GsIugpFCreQUFR8wkPAMuIm2U;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 142
    sget p1, Lcom/mimikko/servant/b$i;->btn_remove:I

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$R1qpkViUih0fIFWTN72pnq2L-uQ;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/debug/-$$Lambda$ServantDebugActivity$R1qpkViUih0fIFWTN72pnq2L-uQ;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgB:Ljava/util/List;

    invoke-static {}, Lcom/mimikko/servant/function/debug/b;->axO()Lcom/mimikko/servant/function/debug/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/servant/function/debug/b;->axQ()Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 144
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgC:Ljava/util/List;

    invoke-static {}, Lcom/mimikko/servant/function/debug/b;->axO()Lcom/mimikko/servant/function/debug/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/servant/function/debug/b;->axP()Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 147
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->aoW()V

    .line 149
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class v0, Ldef/bky;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bky;

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dfV:Ldef/bky;

    .line 150
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axE()V

    .line 152
    sget p1, Lcom/mimikko/servant/b$i;->recycler_view:I

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/RecyclerView;

    .line 153
    new-instance v0, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {v0, p0}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 154
    new-instance v0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;-><init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)V

    iput-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgD:Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;

    .line 155
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgD:Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 156
    iget-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgD:Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;

    invoke-virtual {p1, p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 158
    invoke-direct {p0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axK()V

    const-string p1, "android.permission.READ_EXTERNAL_STORAGE"

    .line 160
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x64

    invoke-static {p0, v0, p1}, Ldef/bhf;->a(Landroid/app/Activity;I[Ljava/lang/String;)Z

    return-void
.end method

.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 0

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 114
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onCreate(Landroid/os/Bundle;)V

    .line 115
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 120
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    .line 121
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    return-void
.end method

.method public onItemClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 3

    if-nez p3, :cond_0

    .line 556
    iget-object p2, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgC:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_3

    .line 557
    iget-object p2, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgC:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 558
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->notifyDataSetChanged()V

    goto :goto_1

    .line 561
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgC:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 562
    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->notifyItemChanged(I)V

    :cond_1
    const v0, 0x1020014

    .line 564
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckedTextView;

    .line 565
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgD:Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;

    invoke-virtual {v0, p3}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$a;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/models/ServantAction;

    .line 566
    iget-object v2, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgC:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 567
    iget-object v2, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgC:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 568
    invoke-virtual {p2, v1}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    goto :goto_0

    .line 570
    :cond_2
    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->dgC:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    .line 571
    invoke-virtual {p2, v0}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    .line 573
    :goto_0
    invoke-virtual {p1, p3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->notifyItemChanged(I)V

    :cond_3
    :goto_1
    return-void
.end method
