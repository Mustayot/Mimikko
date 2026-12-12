.class public Ldef/axe;
.super Ldef/bis;
.source "DevelopFragment.java"


# static fields
.field private static final START_TAG:I = 0x1

.field private static final TAG:Ljava/lang/String; = "DevelopFragment"

.field private static final ccI:I = 0x0

.field private static final ccJ:I = 0x3e8

.field private static final ccK:I = 0x1

.field private static final ccL:I = 0x2

.field private static final ccM:I = 0x5

.field private static final ccN:I = 0x6

.field private static final ccO:I = 0x7

.field private static final ccP:I = 0x8

.field private static final ccQ:I = 0x9

.field private static final ccR:I = 0xa

.field private static final ccS:I = 0xb

.field private static final ccT:I = 0xc

.field private static final ccU:I = 0xd

.field private static final ccV:I = 0xe

.field private static final ccW:Ljava/lang/String; = "c5c7026d-fc46-4972-81f6-ceb4978b691d"


# instance fields
.field private ccX:Landroid/app/Dialog;

.field private ccY:Landroid/app/Dialog;

.field private ccZ:Ljava/util/List;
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
    .locals 1

    .line 41
    invoke-direct {p0}, Ldef/bis;-><init>()V

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/axe;->ccZ:Ljava/util/List;

    return-void
.end method

.method private a(ILjava/lang/String;Ldef/bit;)V
    .locals 4
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 227
    invoke-virtual {p0}, Ldef/axe;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->dialog_develop_inputurl:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 228
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->et_url:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 230
    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_random_probability:I

    if-ne p1, v3, :cond_0

    const/16 v3, 0x2002

    .line 231
    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setInputType(I)V

    goto :goto_0

    .line 232
    :cond_0
    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_min_trigger_millis:I

    if-ne p1, v3, :cond_1

    const/4 v3, 0x2

    .line 233
    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 235
    :cond_1
    :goto_0
    invoke-virtual {v1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 236
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->length()I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/widget/EditText;->setSelection(I)V

    .line 237
    new-instance p2, Ldef/bfz$a;

    invoke-virtual {p0}, Ldef/axe;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {p2, v3}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 238
    invoke-virtual {p2, p1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object p2

    .line 239
    invoke-virtual {p2, v0}, Ldef/bfz$a;->bW(Landroid/view/View;)Ldef/bfz$a;

    move-result-object p2

    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->ok:I

    new-instance v3, Ldef/-$$Lambda$axe$FelfhCqf2Zee5q3HLfAWTT6PSss;

    invoke-direct {v3, p0, v1, p1, p3}, Ldef/-$$Lambda$axe$FelfhCqf2Zee5q3HLfAWTT6PSss;-><init>(Ldef/axe;Landroid/widget/EditText;ILdef/bit;)V

    .line 240
    invoke-virtual {p2, v0, v3}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    sget p2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->cancel:I

    .line 248
    invoke-virtual {p1, p2, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 249
    invoke-virtual {p1}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object p1

    .line 250
    invoke-virtual {p1}, Ldef/bfz;->show()V

    return-void
.end method

.method private synthetic a(IZLandroid/content/DialogInterface;I)V
    .locals 0

    if-gez p4, :cond_0

    return-void

    .line 215
    :cond_0
    invoke-direct {p0, p4}, Ldef/axe;->kA(I)Z

    move-result p4

    invoke-direct {p0, p1, p4}, Ldef/axe;->l(IZ)V

    .line 216
    invoke-interface {p3}, Landroid/content/DialogInterface;->dismiss()V

    if-eqz p2, :cond_1

    .line 218
    invoke-direct {p0}, Ldef/axe;->afg()V

    :cond_1
    return-void
.end method

.method private synthetic a(Landroid/widget/EditText;ILdef/bit;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 241
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 242
    invoke-direct {p0, p2, p1}, Ldef/axe;->v(ILjava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 243
    invoke-virtual {p3, p1}, Ldef/bit;->setSummary(Ljava/lang/String;)V

    .line 244
    invoke-virtual {p0, p3}, Ldef/axe;->c(Ldef/bit;)V

    .line 246
    :cond_0
    invoke-interface {p4}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private synthetic a(Landroid/widget/EditText;IZLandroid/content/DialogInterface;I)V
    .locals 0

    .line 279
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 280
    invoke-direct {p0, p2, p1}, Ldef/axe;->w(ILjava/lang/String;)V

    .line 281
    invoke-interface {p4}, Landroid/content/DialogInterface;->dismiss()V

    if-eqz p3, :cond_0

    .line 283
    invoke-direct {p0}, Ldef/axe;->afg()V

    :cond_0
    return-void
.end method

.method private afg()V
    .locals 3

    .line 442
    iget-object v0, p0, Ldef/axe;->ccX:Landroid/app/Dialog;

    if-nez v0, :cond_0

    .line 443
    new-instance v0, Ldef/bfz$a;

    invoke-virtual {p0}, Ldef/axe;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v1, "\u63d0\u793a"

    .line 444
    invoke-virtual {v0, v1}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const-string v1, "\u662f\u5426\u91cd\u542f\u5e94\u7528?"

    .line 445
    invoke-virtual {v0, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->ok:I

    new-instance v2, Ldef/-$$Lambda$axe$olvfbWDCFb_DxfYAA9yKXSrNLF8;

    invoke-direct {v2, p0}, Ldef/-$$Lambda$axe$olvfbWDCFb_DxfYAA9yKXSrNLF8;-><init>(Ldef/axe;)V

    .line 446
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->cancel:I

    const/4 v2, 0x0

    .line 450
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 451
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Ldef/axe;->ccX:Landroid/app/Dialog;

    .line 453
    :cond_0
    iget-object v0, p0, Ldef/axe;->ccX:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private afh()V
    .locals 3

    .line 457
    iget-object v0, p0, Ldef/axe;->ccY:Landroid/app/Dialog;

    if-nez v0, :cond_0

    .line 458
    new-instance v0, Ldef/bfz$a;

    invoke-virtual {p0}, Ldef/axe;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v1, "\u63d0\u793a"

    .line 459
    invoke-virtual {v0, v1}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const-string v1, "\u662f\u5426\u5220\u9664\u52a9\u624b\u6570\u636e\u6587\u4ef6?"

    .line 460
    invoke-virtual {v0, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->ok:I

    new-instance v2, Ldef/-$$Lambda$axe$ZcZSTW5L8yjTM_aa5F9cN3N-pOg;

    invoke-direct {v2, p0}, Ldef/-$$Lambda$axe$ZcZSTW5L8yjTM_aa5F9cN3N-pOg;-><init>(Ldef/axe;)V

    .line 461
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->cancel:I

    const/4 v2, 0x0

    .line 465
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 466
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Ldef/axe;->ccY:Landroid/app/Dialog;

    .line 468
    :cond_0
    iget-object v0, p0, Ldef/axe;->ccY:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private afi()V
    .locals 7

    .line 491
    iget-object v0, p0, Ldef/axe;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "acfc5434-a131-4cb9-855f-88d6ac07fe3a"

    .line 492
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 493
    iget-object v1, p0, Ldef/axe;->mContext:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5220\u9664\u5931\u8d25,\u5f53\u524d\u52a9\u624b\u662f"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ldef/axe;->mContext:Landroid/content/Context;

    invoke-static {v3, v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->P(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void

    .line 496
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ldef/axe;->mContext:Landroid/content/Context;

    invoke-static {v1}, Ldef/bgw;->ga(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "servants"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 497
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    const-string v4, "DevelopFragment"

    .line 498
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "doDelServantFile: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 499
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "acfc5434-a131-4cb9-855f-88d6ac07fe3a"

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 500
    invoke-static {v3}, Ldef/bgw;->deleteFile(Ljava/io/File;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 503
    :cond_2
    iget-object v0, p0, Ldef/axe;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "key_servant_local_infos"

    .line 504
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 505
    iget-object v0, p0, Ldef/axe;->mContext:Landroid/content/Context;

    const-string v1, "\u5220\u9664\u5b8c\u6210"

    invoke-static {v0, v1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void
.end method

.method private afj()V
    .locals 3

    .line 509
    new-instance v0, Ldef/bfz$a;

    invoke-virtual {p0}, Ldef/axe;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v1, "\u63d0\u793a"

    .line 510
    invoke-virtual {v0, v1}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const-string v1, "\u662f\u5426\u5220\u9664\u6240\u6709\u6587\u4ef6?"

    .line 511
    invoke-virtual {v0, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->ok:I

    new-instance v2, Ldef/-$$Lambda$axe$wjtCVXwhsQrDtT89d2PbGmxcNN4;

    invoke-direct {v2, p0}, Ldef/-$$Lambda$axe$wjtCVXwhsQrDtT89d2PbGmxcNN4;-><init>(Ldef/axe;)V

    .line 512
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->cancel:I

    const/4 v2, 0x0

    .line 515
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 516
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method private afk()V
    .locals 13

    .line 522
    sget-object v0, Ldef/bep;->cNm:Ljava/util/List;

    .line 524
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ldef/axe;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Ldef/bgw;->ga(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/servants"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 525
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 526
    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_4

    aget-object v5, v1, v4

    .line 527
    invoke-static {v5}, Ldef/bgw;->W(Ljava/io/File;)Z

    move-result v6

    if-nez v6, :cond_0

    goto :goto_3

    .line 530
    :cond_0
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_3

    .line 533
    :cond_1
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v6

    .line 534
    new-instance v7, Ljava/io/File;

    const-string v8, "skins"

    invoke-direct {v7, v5, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    .line 535
    array-length v7, v5

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v7, :cond_3

    aget-object v9, v5, v8

    .line 536
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->getServantDefAppearanceId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 537
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_2

    const-string v9, "DevelopFragment"

    const-string v10, "this default"

    .line 538
    invoke-static {v9, v10}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    const-string v10, "DevelopFragment"

    .line 540
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "doDelAppearanceFile delete skin "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 541
    invoke-static {v9}, Ldef/bgw;->deleteFile(Ljava/io/File;)Z

    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_3
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 545
    :cond_4
    invoke-virtual {p0}, Ldef/axe;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u5220\u9664\u6587\u4ef6\u5b8c\u6bd5"

    invoke-static {v0, v1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void
.end method

.method private synthetic d(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 513
    invoke-direct {p0}, Ldef/axe;->afk()V

    return-void
.end method

.method private dK(Landroid/content/Context;)V
    .locals 5

    .line 472
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 473
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    const-string v2, "activity"

    .line 474
    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    .line 476
    :try_start_0
    invoke-virtual {p1}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 477
    iget v3, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    .line 478
    iget-object v4, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    if-eqz v4, :cond_0

    iget-object v2, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    if-eq v3, v1, :cond_0

    .line 480
    invoke-static {v3}, Landroid/os/Process;->killProcess(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "DevelopFragment"

    .line 484
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "killAppAllProcess "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 486
    :cond_1
    invoke-static {v1}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method private dg(Z)I
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private synthetic e(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 462
    invoke-direct {p0}, Ldef/axe;->afi()V

    .line 463
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private synthetic f(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 447
    invoke-virtual {p0}, Ldef/axe;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-direct {p0, p2}, Ldef/axe;->dK(Landroid/content/Context;)V

    .line 448
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private j(IZ)V
    .locals 4

    .line 209
    new-instance v0, Ldef/bfz$a;

    invoke-virtual {p0}, Ldef/axe;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 210
    invoke-direct {p0, p1}, Ldef/axe;->kx(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    iget-object v1, p0, Ldef/axe;->ccZ:Ljava/util/List;

    .line 211
    invoke-direct {p0, p1}, Ldef/axe;->kz(I)Z

    move-result v2

    invoke-direct {p0, v2}, Ldef/axe;->dg(Z)I

    move-result v2

    new-instance v3, Ldef/-$$Lambda$axe$5XQKKrl3BTX2iYk1e8ieJ_WWiCA;

    invoke-direct {v3, p0, p1, p2}, Ldef/-$$Lambda$axe$5XQKKrl3BTX2iYk1e8ieJ_WWiCA;-><init>(Ldef/axe;IZ)V

    invoke-virtual {v0, v1, v2, v3}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    sget p2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->cancel:I

    const/4 v0, 0x0

    .line 221
    invoke-virtual {p1, p2, v0}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 222
    invoke-virtual {p1}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object p1

    .line 223
    invoke-virtual {p1}, Ldef/bfz;->show()V

    return-void
.end method

.method private k(IZ)V
    .locals 5

    .line 269
    invoke-virtual {p0}, Ldef/axe;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->dialog_develop_inputurl:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 270
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->et_url:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 272
    invoke-direct {p0, p1}, Ldef/axe;->ky(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 273
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-interface {v3}, Landroid/text/Editable;->length()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setSelection(I)V

    .line 275
    new-instance v3, Ldef/bfz$a;

    invoke-virtual {p0}, Ldef/axe;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 276
    invoke-direct {p0, p1}, Ldef/axe;->kx(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v3

    .line 277
    invoke-virtual {v3, v0}, Ldef/bfz$a;->bW(Landroid/view/View;)Ldef/bfz$a;

    move-result-object v0

    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->ok:I

    new-instance v4, Ldef/-$$Lambda$axe$xf6JjLfiIrSC3-SIGvHW-e3DVmQ;

    invoke-direct {v4, p0, v1, p1, p2}, Ldef/-$$Lambda$axe$xf6JjLfiIrSC3-SIGvHW-e3DVmQ;-><init>(Ldef/axe;Landroid/widget/EditText;IZ)V

    .line 278
    invoke-virtual {v0, v3, v4}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    sget p2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->cancel:I

    .line 286
    invoke-virtual {p1, p2, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 287
    invoke-virtual {p1}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object p1

    .line 288
    invoke-virtual {p1}, Ldef/bfz;->show()V

    return-void
.end method

.method private kA(I)Z
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private kx(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1

    const/4 v0, 0x7

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    goto :goto_0

    .line 295
    :pswitch_0
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_web_store_url:I

    invoke-virtual {p0, p1}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 317
    :pswitch_1
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_switch_note_html:I

    invoke-virtual {p0, p1}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 314
    :pswitch_2
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_dev_open_game:I

    invoke-virtual {p0, p1}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 305
    :pswitch_3
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_web_game_url:I

    invoke-virtual {p0, p1}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 311
    :pswitch_4
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_dev_left_drawer_switch:I

    invoke-virtual {p0, p1}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 308
    :pswitch_5
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_service_settings:I

    invoke-virtual {p0, p1}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 302
    :cond_0
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_web_anli_detail_url:I

    invoke-virtual {p0, p1}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 298
    :cond_1
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_web_store_detail_url:I

    invoke-virtual {p0, p1}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private ky(I)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    const/16 v1, 0xb

    if-eq p1, v1, :cond_1

    const/16 v1, 0xe

    if-eq p1, v1, :cond_0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 336
    :pswitch_0
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->aga()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 333
    :pswitch_1
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afZ()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 330
    :pswitch_2
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afY()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 327
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afX()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 339
    :cond_1
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->agb()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private kz(I)Z
    .locals 0

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 364
    :pswitch_1
    sget-boolean p1, Ldef/ath;->bJw:Z

    goto :goto_1

    .line 361
    :pswitch_2
    sget-boolean p1, Ldef/ath;->bJu:Z

    goto :goto_1

    .line 358
    :pswitch_3
    sget-boolean p1, Ldef/ath;->bJv:Z

    goto :goto_1

    .line 355
    :pswitch_4
    sget-boolean p1, Ldef/ath;->bIT:Z

    goto :goto_1

    :goto_0
    :pswitch_5
    const/4 p1, 0x0

    :goto_1
    return p1

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private l(IZ)V
    .locals 1

    .line 371
    invoke-direct {p0, p1, p2}, Ldef/axe;->m(IZ)V

    const/16 v0, 0xd

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 376
    :pswitch_0
    sput-boolean p2, Ldef/ath;->bIT:Z

    goto :goto_0

    .line 379
    :cond_0
    sput-boolean p2, Ldef/ath;->bJw:Z

    :goto_0
    :pswitch_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static synthetic lambda$5XQKKrl3BTX2iYk1e8ieJ_WWiCA(Ldef/axe;IZLandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Ldef/axe;->a(IZLandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$FelfhCqf2Zee5q3HLfAWTT6PSss(Ldef/axe;Landroid/widget/EditText;ILdef/bit;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Ldef/axe;->a(Landroid/widget/EditText;ILdef/bit;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$ZcZSTW5L8yjTM_aa5F9cN3N-pOg(Ldef/axe;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/axe;->e(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$olvfbWDCFb_DxfYAA9yKXSrNLF8(Ldef/axe;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/axe;->f(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$wjtCVXwhsQrDtT89d2PbGmxcNN4(Ldef/axe;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/axe;->d(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$xf6JjLfiIrSC3-SIGvHW-e3DVmQ(Ldef/axe;Landroid/widget/EditText;IZLandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Ldef/axe;->a(Landroid/widget/EditText;IZLandroid/content/DialogInterface;I)V

    return-void
.end method

.method private m(IZ)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 436
    :pswitch_1
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->dl(Z)V

    goto :goto_0

    .line 431
    :pswitch_2
    invoke-virtual {p0}, Ldef/axe;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Ldef/bjo;->gM(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "settings_key_enable_game_btn"

    .line 432
    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 433
    sput-boolean p2, Ldef/ath;->bJu:Z

    goto :goto_0

    .line 426
    :pswitch_3
    invoke-virtual {p0}, Ldef/axe;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Ldef/bjo;->gM(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "settings_key_enable_left_drawer"

    .line 427
    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 428
    sput-boolean p2, Ldef/ath;->bJv:Z

    goto :goto_0

    .line 420
    :pswitch_4
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->dj(Z)V

    goto :goto_0

    .line 423
    :pswitch_5
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->dk(Z)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private v(ILjava/lang/String;)Z
    .locals 3
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 254
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_random_probability:I

    if-ne p1, v0, :cond_2

    .line 255
    invoke-static {p2}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const/4 p2, 0x0

    cmpg-float p2, p1, p2

    if-ltz p2, :cond_1

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p2, p1, p2

    if-lez p2, :cond_0

    goto :goto_0

    .line 260
    :cond_0
    invoke-virtual {p0}, Ldef/axe;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    const-string v0, "settings_key_random_probability"

    invoke-static {p2, v0, p1}, Lcom/mimikko/common/utils/h;->b(Landroid/content/Context;Ljava/lang/String;F)V

    goto :goto_1

    .line 257
    :cond_1
    :goto_0
    invoke-virtual {p0}, Ldef/axe;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    const-string p2, "\u968f\u673a\u4e8b\u4ef6\u6982\u7387\u5fc5\u9700\u57280\u548c1\u4e4b\u95f4"

    invoke-static {p1, p2}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    return p1

    .line 261
    :cond_2
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_min_trigger_millis:I

    if-ne p1, v0, :cond_3

    .line 262
    invoke-static {p2}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 263
    invoke-virtual {p0}, Ldef/axe;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    const-string v0, "settings_key_min_trigger_millis"

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float p1, p1, v1

    float-to-long v1, p1

    invoke-static {p2, v0, v1, v2}, Lcom/mimikko/common/utils/h;->c(Landroid/content/Context;Ljava/lang/String;J)V

    :cond_3
    :goto_1
    const/4 p1, 0x1

    return p1
.end method

.method private w(ILjava/lang/String;)V
    .locals 0

    .line 346
    invoke-direct {p0, p1, p2}, Ldef/axe;->x(ILjava/lang/String;)V

    return-void
.end method

.method private x(ILjava/lang/String;)V
    .locals 1

    const/16 v0, 0xb

    if-eq p1, v0, :cond_1

    const/16 v0, 0xe

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 409
    :pswitch_0
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->fM(Ljava/lang/String;)V

    goto :goto_0

    .line 406
    :pswitch_1
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->fL(Ljava/lang/String;)V

    goto :goto_0

    .line 403
    :pswitch_2
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->fK(Ljava/lang/String;)V

    goto :goto_0

    .line 400
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->fJ(Ljava/lang/String;)V

    goto :goto_0

    .line 412
    :cond_1
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->fN(Ljava/lang/String;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public a(Landroid/view/View;Ldef/bit;I)Z
    .locals 6
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bit;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 154
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_service_settings:I

    invoke-virtual {p0, v1}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/16 p1, 0x9

    .line 155
    invoke-direct {p0, p1, v1}, Ldef/axe;->j(IZ)V

    return v1

    .line 157
    :cond_0
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_web_store_url:I

    invoke-virtual {p0, v2}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 p1, 0xe

    .line 158
    invoke-direct {p0, p1, v1}, Ldef/axe;->k(IZ)V

    return v1

    .line 160
    :cond_1
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_web_store_detail_url:I

    invoke-virtual {p0, v2}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p1, 0x5

    .line 161
    invoke-direct {p0, p1, v1}, Ldef/axe;->k(IZ)V

    return v1

    .line 163
    :cond_2
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_web_news_detail_url:I

    invoke-virtual {p0, v2}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 p1, 0x6

    .line 164
    invoke-direct {p0, p1, v1}, Ldef/axe;->k(IZ)V

    return v1

    .line 166
    :cond_3
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_web_anli_detail_url:I

    invoke-virtual {p0, v2}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p1, 0x7

    .line 167
    invoke-direct {p0, p1, v1}, Ldef/axe;->k(IZ)V

    return v1

    .line 169
    :cond_4
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_web_game_url:I

    invoke-virtual {p0, v2}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/16 p1, 0xb

    .line 170
    invoke-direct {p0, p1, v1}, Ldef/axe;->k(IZ)V

    return v1

    .line 172
    :cond_5
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_del_servant_file:I

    invoke-virtual {p0, v2}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 173
    invoke-direct {p0}, Ldef/axe;->afh()V

    return v1

    .line 175
    :cond_6
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_restart:I

    invoke-virtual {p0, v2}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 176
    invoke-direct {p0}, Ldef/axe;->afg()V

    return v1

    .line 178
    :cond_7
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_random_probability:I

    invoke-virtual {p0, v2}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 179
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_random_probability:I

    invoke-virtual {p0}, Ldef/axe;->getContext()Landroid/content/Context;

    move-result-object p3

    const-string v0, "settings_key_random_probability"

    const/high16 v2, 0x3e800000    # 0.25f

    invoke-static {p3, v0, v2}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;F)F

    move-result p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p3, p2}, Ldef/axe;->a(ILjava/lang/String;Ldef/bit;)V

    return v1

    .line 182
    :cond_8
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_min_trigger_millis:I

    invoke-virtual {p0, v2}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 183
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_min_trigger_millis:I

    invoke-virtual {p0}, Ldef/axe;->getContext()Landroid/content/Context;

    move-result-object p3

    const-string v0, "settings_key_min_trigger_millis"

    const-wide/16 v2, 0x0

    invoke-static {p3, v0, v2, v3}, Lcom/mimikko/common/utils/h;->b(Landroid/content/Context;Ljava/lang/String;J)J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p3, p2}, Ldef/axe;->a(ILjava/lang/String;Ldef/bit;)V

    return v1

    .line 186
    :cond_9
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_dev_left_drawer_switch:I

    invoke-virtual {p0, v2}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/16 p1, 0xa

    .line 187
    invoke-direct {p0, p1, v1}, Ldef/axe;->j(IZ)V

    return v1

    .line 189
    :cond_a
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_clear_all_appearance_file:I

    invoke-virtual {p0, v2}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 190
    invoke-direct {p0}, Ldef/axe;->afj()V

    return v1

    .line 192
    :cond_b
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_dev_open_game:I

    invoke-virtual {p0, v2}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 p1, 0xc

    .line 193
    invoke-direct {p0, p1, v1}, Ldef/axe;->j(IZ)V

    return v1

    .line 195
    :cond_c
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_switch_note_html:I

    invoke-virtual {p0, v2}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/16 p1, 0xd

    .line 196
    invoke-direct {p0, p1, v1}, Ldef/axe;->j(IZ)V

    return v1

    .line 199
    :cond_d
    iget-object v0, p2, Ldef/bit;->cXe:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 200
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    iget-object p2, p2, Ldef/bit;->cXe:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p0}, Ldef/axe;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/att;->cn(Landroid/content/Context;)V

    return v1

    .line 204
    :cond_e
    invoke-super {p0, p1, p2, p3}, Ldef/bis;->a(Landroid/view/View;Ldef/bit;I)Z

    move-result p1

    return p1
.end method

.method protected abU()V
    .locals 6

    const-string v0, "\u52a9\u624b\u5f00\u53d1\u8c03\u8bd5"

    const-string v1, "/servant/debug"

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 82
    invoke-static {v3, v0, v2, v2, v1}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 89
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_web_store_service_setting:I

    invoke-virtual {p0, v0}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bit;->iz(Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 91
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_service_settings:I

    .line 92
    invoke-virtual {p0, v0}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 91
    invoke-static {v3, v0, v1}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 95
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_web_store_url:I

    .line 96
    invoke-virtual {p0, v0}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 95
    invoke-static {v3, v0, v1}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 99
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_web_store_detail_url:I

    .line 100
    invoke-virtual {p0, v0}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 99
    invoke-static {v3, v0, v1}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 102
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_web_news_detail_url:I

    .line 103
    invoke-virtual {p0, v0}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 102
    invoke-static {v3, v0, v1}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 105
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_web_anli_detail_url:I

    .line 106
    invoke-virtual {p0, v0}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 105
    invoke-static {v3, v0, v1}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 108
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_web_game_url:I

    .line 109
    invoke-virtual {p0, v0}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 108
    invoke-static {v3, v0, v1}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 111
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_del_servant_file:I

    .line 112
    invoke-virtual {p0, v0}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 111
    invoke-static {v3, v0, v1}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 114
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_restart:I

    .line 115
    invoke-virtual {p0, v0}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 114
    invoke-static {v3, v0, v1}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 117
    invoke-virtual {p0}, Ldef/axe;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "settings_key_random_probability"

    const/high16 v4, 0x3e800000    # 0.25f

    invoke-static {v0, v1, v4}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;F)F

    move-result v0

    .line 119
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_random_probability:I

    .line 120
    invoke-virtual {p0, v1}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    .line 119
    invoke-static {v3, v1, v0}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 122
    invoke-virtual {p0}, Ldef/axe;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "settings_key_min_trigger_millis"

    const-wide/16 v4, 0x0

    invoke-static {v0, v1, v4, v5}, Lcom/mimikko/common/utils/h;->b(Landroid/content/Context;Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/16 v4, 0x3e8

    div-long/2addr v0, v4

    .line 123
    sget v4, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_min_trigger_millis:I

    .line 124
    invoke-virtual {p0, v4}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    .line 123
    invoke-static {v3, v4, v0}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 126
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_dev_left_drawer_switch:I

    .line 127
    invoke-virtual {p0, v0}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 126
    invoke-static {v3, v0, v1}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 129
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_dev_open_game:I

    .line 130
    invoke-virtual {p0, v0}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 129
    invoke-static {v3, v0, v1}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 132
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_clear_all_appearance_file:I

    .line 133
    invoke-virtual {p0, v0}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 132
    invoke-static {v3, v0, v1}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 135
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_switch_note_html:I

    .line 136
    invoke-virtual {p0, v0}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 135
    invoke-static {v3, v0, v1}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    .line 139
    const-class v0, Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    invoke-static {v0}, Ldef/ec;->k(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    const-string v1, "DevelopFragment"

    .line 140
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updatePreferenceItems ballProvider="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_0

    .line 142
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_float_ball:I

    .line 143
    invoke-virtual {p0, v0}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_float_ball_desc:I

    .line 144
    invoke-virtual {p0, v1}, Ldef/axe;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "/launcher_settings/float_ball"

    .line 142
    invoke-static {v3, v0, v1, v2, v4}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/axe;->b(Ldef/bit;)V

    :cond_0
    return-void
.end method

.method protected afc()V
    .locals 2

    .line 75
    iget-object v0, p0, Ldef/axe;->ccZ:Ljava/util/List;

    const-string v1, "\u5426"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    iget-object v0, p0, Ldef/axe;->ccZ:Ljava/util/List;

    const-string v1, "\u662f"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onDestroy()V
    .locals 0

    .line 551
    invoke-super {p0}, Ldef/bis;->onDestroy()V

    return-void
.end method
