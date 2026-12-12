.class Lcom/mimikko/user/function/main/c$1;
.super Lcom/mimikko/common/network/c;
.source "VipPageFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/main/c;->aBn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Ldef/bll;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic drx:Lcom/mimikko/user/function/main/c;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/main/c;)V
    .locals 0

    .line 285
    iput-object p1, p0, Lcom/mimikko/user/function/main/c$1;->drx:Lcom/mimikko/user/function/main/c;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Ldef/bll;",
            ">;)V"
        }
    .end annotation

    const-string v0, "VipPageFragment"

    .line 288
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rollReward onSuccess: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    iget-object v0, p0, Lcom/mimikko/user/function/main/c$1;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {v0}, Lcom/mimikko/user/function/main/c;->a(Lcom/mimikko/user/function/main/c;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 293
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bll;

    .line 294
    iget-boolean v0, p1, Ldef/bll;->success:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 295
    iget-object v0, p0, Lcom/mimikko/user/function/main/c$1;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {v0}, Lcom/mimikko/user/function/main/c;->b(Lcom/mimikko/user/function/main/c;)Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object v0

    iget v2, v0, Lcom/mimikko/user/beans/UserVipInfo;->rollNum:I

    sub-int/2addr v2, v1

    iput v2, v0, Lcom/mimikko/user/beans/UserVipInfo;->rollNum:I

    .line 296
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    iget-object v2, p0, Lcom/mimikko/user/function/main/c$1;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {v2}, Lcom/mimikko/user/function/main/c;->b(Lcom/mimikko/user/function/main/c;)Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldef/bma;->a(Lcom/mimikko/user/beans/UserVipInfo;)Z

    .line 297
    iget-object v0, p0, Lcom/mimikko/user/function/main/c$1;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {v0}, Lcom/mimikko/user/function/main/c;->c(Lcom/mimikko/user/function/main/c;)V

    .line 298
    new-instance v0, Ldef/bfz$a;

    iget-object v2, p0, Lcom/mimikko/user/function/main/c$1;->drx:Lcom/mimikko/user/function/main/c;

    invoke-virtual {v2}, Lcom/mimikko/user/function/main/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v0, v2}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v2, Lcom/mimikko/user/b$h;->ic_prompt_success_100dp:I

    .line 299
    invoke-virtual {v0, v2}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    const/4 v2, 0x0

    .line 300
    invoke-virtual {v0, v2}, Ldef/bfz$a;->eJ(Z)Ldef/bfz$a;

    move-result-object v0

    iget-object v3, p0, Lcom/mimikko/user/function/main/c$1;->drx:Lcom/mimikko/user/function/main/c;

    sget v4, Lcom/mimikko/user/b$q;->vip_lotter_success_tip_msg:I

    new-array v5, v1, [Ljava/lang/Object;

    iget-object v6, p1, Ldef/bll;->description:Ljava/lang/String;

    aput-object v6, v5, v2

    .line 301
    invoke-virtual {v3, v4, v5}, Lcom/mimikko/user/function/main/c;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    sget v2, Lcom/mimikko/user/b$q;->confirm:I

    const/4 v3, 0x0

    .line 302
    invoke-virtual {v0, v2, v3}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 303
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    .line 304
    invoke-virtual {v0}, Ldef/bfz;->show()V

    .line 305
    iget-object v2, p0, Lcom/mimikko/user/function/main/c$1;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {v2, v0}, Lcom/mimikko/user/function/main/c;->a(Lcom/mimikko/user/function/main/c;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 306
    iget-object v2, p1, Ldef/bll;->cover:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 307
    iget-object v2, p0, Lcom/mimikko/user/function/main/c$1;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {v2}, Lcom/mimikko/user/function/main/c;->d(Lcom/mimikko/user/function/main/c;)Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x42c80000    # 100.0f

    invoke-static {v2, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v9

    .line 308
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v4

    iget-object v2, p0, Lcom/mimikko/user/function/main/c$1;->drx:Lcom/mimikko/user/function/main/c;

    .line 309
    invoke-static {v2}, Lcom/mimikko/user/function/main/c;->e(Lcom/mimikko/user/function/main/c;)Landroid/content/Context;

    move-result-object v5

    iget-object v6, p1, Ldef/bll;->cover:Ljava/lang/String;

    invoke-virtual {v0}, Ldef/bfz;->atK()Landroid/widget/ImageView;

    move-result-object v7

    move v8, v9

    invoke-virtual/range {v4 .. v9}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;II)V

    .line 311
    :cond_1
    iget-object p1, p0, Lcom/mimikko/user/function/main/c$1;->drx:Lcom/mimikko/user/function/main/c;

    iget-object p1, p1, Lcom/mimikko/user/function/main/c;->dqQ:Lcom/mimikko/user/function/main/b$a;

    invoke-interface {p1, v1}, Lcom/mimikko/user/function/main/b$a;->fy(Z)V

    goto :goto_0

    .line 313
    :cond_2
    iget-object p1, p0, Lcom/mimikko/user/function/main/c$1;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {p1, v1}, Lcom/mimikko/user/function/main/c;->a(Lcom/mimikko/user/function/main/c;I)V

    :goto_0
    return-void
.end method

.method public cE(Z)V
    .locals 0

    .line 319
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    if-nez p1, :cond_0

    .line 321
    iget-object p1, p0, Lcom/mimikko/user/function/main/c$1;->drx:Lcom/mimikko/user/function/main/c;

    invoke-static {p1}, Lcom/mimikko/user/function/main/c;->f(Lcom/mimikko/user/function/main/c;)V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 285
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/main/c$1;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
