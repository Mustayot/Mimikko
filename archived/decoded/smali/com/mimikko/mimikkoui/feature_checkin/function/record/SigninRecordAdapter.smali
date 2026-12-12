.class public Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "SigninRecordAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SigninRecordAdapter"


# instance fields
.field private bWm:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    sget v0, Ldef/auu$l;->item_signin_record:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;)V
    .locals 4

    .line 43
    sget v0, Ldef/auu$i;->tv_sign_record_date:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 44
    sget v1, Ldef/auu$i;->tv_sign_record_time:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 45
    sget v2, Ldef/auu$i;->tv_sign_record_status:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 46
    sget v3, Ldef/auu$i;->iv_sign_record_status:I

    invoke-virtual {p1, v3}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/AppCompatImageView;

    .line 48
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->isSignInSuccess()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 49
    sget v3, Ldef/auu$h;->ic_sign_success:I

    invoke-virtual {p1, v3}, Landroid/support/v7/widget/AppCompatImageView;->setBackgroundResource(I)V

    .line 50
    sget p1, Ldef/auu$m;->signin_record_status_success:I

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 51
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->isSignInFail()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 52
    sget v3, Ldef/auu$h;->ic_sign_fail:I

    invoke-virtual {p1, v3}, Landroid/support/v7/widget/AppCompatImageView;->setBackgroundResource(I)V

    .line 53
    sget p1, Ldef/auu$m;->signin_record_status_fail:I

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 55
    :cond_1
    sget v3, Ldef/auu$h;->ic_sign_not_sign:I

    invoke-virtual {p1, v3}, Landroid/support/v7/widget/AppCompatImageView;->setBackgroundResource(I)V

    .line 56
    sget p1, Ldef/auu$m;->signin_record_status_not_sign:I

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(I)V

    .line 58
    :goto_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->getSignDate()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->getSignTime()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p1, "SigninRecordAdapter"

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "convert date = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->getSignDate()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " time = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->getSignTime()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 17
    check-cast p2, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;)V

    return-void
.end method

.method protected onCreateDefViewHolder(Landroid/view/ViewGroup;I)Lcom/chad/library/adapter/base/BaseViewHolder;
    .locals 3

    .line 28
    invoke-super {p0, p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->onCreateDefViewHolder(Landroid/view/ViewGroup;I)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    .line 29
    sget p2, Ldef/auu$i;->tv_sign_record_status:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    if-eqz p2, :cond_1

    .line 31
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;->bWm:I

    if-gtz v0, :cond_0

    .line 32
    invoke-virtual {p2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {p2}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/auu$m;->signin_record_status_fail:I

    .line 33
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 32
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;->bWm:I

    .line 35
    :cond_0
    invoke-virtual {p2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 36
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;->bWm:I

    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_1
    return-object p1
.end method
