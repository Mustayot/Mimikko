.class public Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "FeedbackActivity.java"

# interfaces
.implements Lcom/mimikko/user/function/feedback/edit/a$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/user/function/feedback/edit/FeedbackActivity$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/user/function/feedback/edit/a$a;",
        ">;",
        "Lcom/mimikko/user/function/feedback/edit/a$b;"
    }
.end annotation

.annotation build Ldef/ff;
    eV = 0x1
    path = "/user/feedback"
.end annotation


# static fields
.field private static final aKa:I = 0x1f4


# instance fields
.field private bXI:Landroid/app/Dialog;

.field private dnP:Landroid/widget/RadioGroup;

.field private dnQ:Landroid/widget/RadioButton;

.field private dnR:Landroid/widget/RadioButton;

.field private dnS:Landroid/widget/RadioButton;

.field private dnT:Landroid/widget/TextView;

.field private dnU:Landroid/widget/TextView;

.field private dnV:Landroid/widget/TextView;

.field private dnW:Landroid/widget/TextView;

.field private dnX:Landroid/widget/TextView;

.field private dnY:Landroid/widget/TextView;

.field private dnZ:Landroid/widget/EditText;

.field private doa:Landroid/widget/EditText;

.field private dob:Landroid/widget/EditText;

.field private dod:Landroid/widget/EditText;

.field private doe:Landroid/widget/EditText;

.field private dof:Landroid/support/v7/widget/RecyclerView;

.field private dog:Landroid/widget/LinearLayout;

.field private doh:Landroid/widget/Button;

.field private doi:Landroid/app/Dialog;

.field private doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

.field private dok:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    return-void
.end method

.method private a(Landroid/widget/RadioButton;I)V
    .locals 4

    .line 75
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$h;->ic_title_not_choice:I

    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/support/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/support/graphics/drawable/VectorDrawableCompat;

    move-result-object v0

    .line 76
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$h;->ic_title_choice:I

    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/support/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/support/graphics/drawable/VectorDrawableCompat;

    move-result-object v1

    .line 77
    invoke-virtual {v1, p2}, Landroid/support/graphics/drawable/VectorDrawableCompat;->setTint(I)V

    .line 78
    invoke-static {v0, v1}, Ldef/bgu;->a(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p2

    .line 79
    invoke-virtual {p1, p2}, Landroid/widget/RadioButton;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private a(Landroid/widget/EditText;)Z
    .locals 4

    .line 346
    invoke-virtual {p1}, Landroid/widget/EditText;->getScrollY()I

    move-result v0

    .line 348
    invoke-virtual {p1}, Landroid/widget/EditText;->getLayout()Landroid/text/Layout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/text/Layout;->getHeight()I

    move-result v1

    .line 350
    invoke-virtual {p1}, Landroid/widget/EditText;->getHeight()I

    move-result v2

    invoke-virtual {p1}, Landroid/widget/EditText;->getCompoundPaddingTop()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p1}, Landroid/widget/EditText;->getCompoundPaddingBottom()I

    move-result p1

    sub-int/2addr v2, p1

    sub-int/2addr v1, v2

    const/4 p1, 0x0

    if-nez v1, :cond_0

    return p1

    :cond_0
    const/4 v2, 0x1

    if-gtz v0, :cond_1

    sub-int/2addr v1, v2

    if-ge v0, v1, :cond_2

    :cond_1
    const/4 p1, 0x1

    :cond_2
    return p1
.end method

.method private synthetic aL(Landroid/view/View;)V
    .locals 1

    .line 141
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/feedback_list"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private azS()V
    .locals 9

    .line 298
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnZ:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->b(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v3

    .line 299
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doa:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->b(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v4

    .line 300
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dob:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->b(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v5

    .line 301
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dod:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->b(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v6

    .line 302
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doe:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->b(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v7

    .line 303
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnY:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 304
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->cYO:Ldef/bih;

    move-object v1, v0

    check-cast v1, Lcom/mimikko/user/function/feedback/edit/a$a;

    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->getType()I

    move-result v2

    invoke-interface/range {v1 .. v8}, Lcom/mimikko/user/function/feedback/edit/a$a;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private azT()V
    .locals 9

    const-string v0, ""

    .line 321
    iget-object v1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnQ:Landroid/widget/RadioButton;

    invoke-virtual {v1}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 322
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnQ:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :cond_0
    :goto_0
    move-object v2, v0

    goto :goto_1

    .line 323
    :cond_1
    iget-object v1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnR:Landroid/widget/RadioButton;

    invoke-virtual {v1}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 324
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnR:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 325
    :cond_2
    iget-object v1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnS:Landroid/widget/RadioButton;

    invoke-virtual {v1}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 326
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnS:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 329
    :goto_1
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnZ:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->b(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v3

    .line 330
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doa:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->b(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v4

    .line 331
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dob:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->b(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v5

    .line 332
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dod:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->b(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v6

    .line 333
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doe:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->b(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v7

    .line 334
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnY:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 336
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->cYO:Ldef/bih;

    move-object v1, v0

    check-cast v1, Lcom/mimikko/user/function/feedback/edit/a$a;

    invoke-interface/range {v1 .. v8}, Lcom/mimikko/user/function/feedback/edit/a$a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private b(Landroid/widget/EditText;)Ljava/lang/String;
    .locals 0

    .line 369
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private synthetic b(ZLandroid/content/DialogInterface;I)V
    .locals 0

    if-eqz p1, :cond_0

    .line 239
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->finish()V

    goto :goto_0

    .line 241
    :cond_0
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    :goto_0
    return-void
.end method

.method private synthetic b(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 151
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnZ:Landroid/widget/EditText;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnZ:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->a(Landroid/widget/EditText;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 152
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 153
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    if-ne p2, v2, :cond_0

    .line 154
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_0
    return v1
.end method

.method private synthetic bg(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 147
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->azT()V

    return-void
.end method

.method private synthetic bh(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 144
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/a$a;

    invoke-interface {p1}, Lcom/mimikko/user/function/feedback/edit/a$a;->azU()V

    return-void
.end method

.method private synthetic c(Landroid/widget/RadioGroup;I)V
    .locals 1

    .line 131
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dog:Landroid/widget/LinearLayout;

    sget v0, Lcom/mimikko/user/b$i;->rbtn_feedback_thought:I

    if-ne p2, v0, :cond_0

    const/16 p2, 0x8

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private synthetic c(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-gez p3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 258
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt p3, p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    or-int p1, v2, v0

    if-eqz p1, :cond_2

    .line 259
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void

    .line 262
    :cond_2
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/a$a;

    invoke-interface {p1, p3}, Lcom/mimikko/user/function/feedback/edit/a$a;->oW(I)V

    .line 263
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private d(Landroid/app/Dialog;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 363
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method private synthetic f(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 167
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/user/function/feedback/edit/a$a;

    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p2, p1, p3}, Lcom/mimikko/user/function/feedback/edit/a$a;->r(Ljava/util/List;I)V

    return-void
.end method

.method private getType()I
    .locals 2

    .line 308
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnQ:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 310
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnR:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    .line 312
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnS:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x2

    return v0

    :cond_2
    return v1
.end method

.method public static synthetic lambda$-Yof4YxkoHZFc-RSekhdPv3Ixwg(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;Landroid/widget/RadioGroup;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->c(Landroid/widget/RadioGroup;I)V

    return-void
.end method

.method public static synthetic lambda$7mVJjVnHaMSerLaB8NAQdOqkGdw(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->aL(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$Ai3MoFXep-hL36WKnP_xZaGlP3g(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->n(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$Jvo65cemhm1v5A0QwHylAmoQppA(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->m(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$LSKlw-tVisuKb_gTFkqByGy5ahM(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->bg(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$SlIG9yBPMEl1-6KGUGFQE1uuZ3s(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->b(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$_703TbwzQz0MPqHZxinQBL_55uM(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->c(Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$mJFo_uwXoxTaoHQvW6hPz9v6DG0(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->f(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$sSLh3EPTwjI92Hs1UjpvMgc2PI4(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;ZLandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->b(ZLandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$yfie1VWVJYDsuAfaWAn-OXNPFAE(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->bh(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic m(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)Z
    .locals 0

    .line 164
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/user/function/feedback/edit/a$a;

    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p2, p1, p3}, Lcom/mimikko/user/function/feedback/edit/a$a;->q(Ljava/util/List;I)Z

    move-result p1

    return p1
.end method

.method private synthetic n(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 161
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->cYO:Ldef/bih;

    check-cast p2, Lcom/mimikko/user/function/feedback/edit/a$a;

    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p2, p1, p3}, Lcom/mimikko/user/function/feedback/edit/a$a;->p(Ljava/util/List;I)V

    return-void
.end method


# virtual methods
.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abY()V
    .locals 1

    .line 94
    sget v0, Lcom/mimikko/user/b$i;->rg_feedback_group:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnP:Landroid/widget/RadioGroup;

    .line 95
    sget v0, Lcom/mimikko/user/b$i;->rbtn_feedback_bugs:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnQ:Landroid/widget/RadioButton;

    .line 96
    sget v0, Lcom/mimikko/user/b$i;->rbtn_feedback_suggest:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnR:Landroid/widget/RadioButton;

    .line 97
    sget v0, Lcom/mimikko/user/b$i;->rbtn_feedback_thought:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnS:Landroid/widget/RadioButton;

    .line 99
    sget v0, Lcom/mimikko/user/b$i;->tv_feedback_title_feedback:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnT:Landroid/widget/TextView;

    .line 100
    sget v0, Lcom/mimikko/user/b$i;->tv_feedback_title_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnU:Landroid/widget/TextView;

    .line 101
    sget v0, Lcom/mimikko/user/b$i;->tv_feedback_title_annex:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnV:Landroid/widget/TextView;

    .line 102
    sget v0, Lcom/mimikko/user/b$i;->tv_feedback_title_contract:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnW:Landroid/widget/TextView;

    .line 103
    sget v0, Lcom/mimikko/user/b$i;->tv_feedback_title_more:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnX:Landroid/widget/TextView;

    .line 104
    sget v0, Lcom/mimikko/user/b$i;->tv_feedback_more_select_module:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnY:Landroid/widget/TextView;

    .line 106
    sget v0, Lcom/mimikko/user/b$i;->et_feedback_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnZ:Landroid/widget/EditText;

    .line 107
    sget v0, Lcom/mimikko/user/b$i;->et_feedback_contract_qq:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doa:Landroid/widget/EditText;

    .line 108
    sget v0, Lcom/mimikko/user/b$i;->et_feedback_contract_phone:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dob:Landroid/widget/EditText;

    .line 109
    sget v0, Lcom/mimikko/user/b$i;->et_feedback_contract_email:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dod:Landroid/widget/EditText;

    .line 110
    sget v0, Lcom/mimikko/user/b$i;->et_feedback_more_phone_model:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doe:Landroid/widget/EditText;

    .line 112
    sget v0, Lcom/mimikko/user/b$i;->rlv_feedback_annexs:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dof:Landroid/support/v7/widget/RecyclerView;

    .line 113
    sget v0, Lcom/mimikko/user/b$i;->layout_feedback_more_container:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dog:Landroid/widget/LinearLayout;

    .line 114
    sget v0, Lcom/mimikko/user/b$i;->btn_feedback_request:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doh:Landroid/widget/Button;

    .line 116
    sget v0, Lcom/mimikko/user/b$i;->tv_feedback_tip_length:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dok:Landroid/widget/TextView;

    const/4 v0, 0x1

    .line 117
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->eP(Z)V

    return-void
.end method

.method public aca()V
    .locals 3

    .line 122
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnQ:Landroid/widget/RadioButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 123
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doe:Landroid/widget/EditText;

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 125
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dof:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 126
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dof:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/DefaultItemAnimator;

    invoke-direct {v1}, Landroid/support/v7/widget/DefaultItemAnimator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setItemAnimator(Landroid/support/v7/widget/RecyclerView$ItemAnimator;)V

    .line 128
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnZ:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity$a;

    iget-object v2, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dok:Landroid/widget/TextView;

    invoke-direct {v1, p0, v2}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity$a;-><init>(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 130
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnP:Landroid/widget/RadioGroup;

    new-instance v1, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$-Yof4YxkoHZFc-RSekhdPv3Ixwg;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$-Yof4YxkoHZFc-RSekhdPv3Ixwg;-><init>(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 135
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/feedback/edit/a$a;->ZQ()V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 140
    sget v0, Lcom/mimikko/user/b$q;->feedback_edit_menu:I

    new-instance v1, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$7mVJjVnHaMSerLaB8NAQdOqkGdw;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$7mVJjVnHaMSerLaB8NAQdOqkGdw;-><init>(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->b(ILandroid/view/View$OnClickListener;)V

    .line 143
    sget v0, Lcom/mimikko/user/b$i;->layout_feedback_more_select_modules:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$yfie1VWVJYDsuAfaWAn-OXNPFAE;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$yfie1VWVJYDsuAfaWAn-OXNPFAE;-><init>(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;)V

    .line 144
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 146
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doh:Landroid/widget/Button;

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$LSKlw-tVisuKb_gTFkqByGy5ahM;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$LSKlw-tVisuKb_gTFkqByGy5ahM;-><init>(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;)V

    .line 147
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 149
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnZ:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$SlIG9yBPMEl1-6KGUGFQE1uuZ3s;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$SlIG9yBPMEl1-6KGUGFQE1uuZ3s;-><init>(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 160
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    new-instance v1, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$Ai3MoFXep-hL36WKnP_xZaGlP3g;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$Ai3MoFXep-hL36WKnP_xZaGlP3g;-><init>(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 163
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    new-instance v1, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$Jvo65cemhm1v5A0QwHylAmoQppA;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$Jvo65cemhm1v5A0QwHylAmoQppA;-><init>(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->setOnItemLongClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemLongClickListener;)V

    .line 166
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    new-instance v1, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$mJFo_uwXoxTaoHQvW6hPz9v6DG0;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$mJFo_uwXoxTaoHQvW6hPz9v6DG0;-><init>(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->a(Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter$a;)V

    return-void
.end method

.method public ach()V
    .locals 1

    .line 272
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->bXI:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 275
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->bXI:Landroid/app/Dialog;

    if-nez v0, :cond_1

    .line 276
    invoke-static {p0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->bXI:Landroid/app/Dialog;

    .line 278
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 38
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->azR()Lcom/mimikko/user/function/feedback/edit/a$a;

    move-result-object v0

    return-object v0
.end method

.method public axt()V
    .locals 1

    .line 283
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->bXI:Landroid/app/Dialog;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 286
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->bXI:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method protected azR()Lcom/mimikko/user/function/feedback/edit/a$a;
    .locals 1

    .line 84
    new-instance v0, Lcom/mimikko/user/function/feedback/edit/d;

    invoke-direct {v0}, Lcom/mimikko/user/function/feedback/edit/d;-><init>()V

    return-object v0
.end method

.method public bD(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/feedback/edit/c;",
            ">;)V"
        }
    .end annotation

    .line 213
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    if-nez v0, :cond_0

    .line 214
    new-instance v0, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    invoke-direct {v0, p1}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;-><init>(Ljava/util/List;)V

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    .line 215
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dof:Landroid/support/v7/widget/RecyclerView;

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 217
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public fn(Z)V
    .locals 3

    .line 229
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 233
    :cond_0
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    if-eqz p1, :cond_1

    sget v1, Lcom/mimikko/user/b$h;->ic_prompt_success_100dp:I

    goto :goto_0

    :cond_1
    sget v1, Lcom/mimikko/user/b$h;->ic_prompt_failed_100dp:I

    .line 234
    :goto_0
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    if-eqz p1, :cond_2

    sget v1, Lcom/mimikko/user/b$q;->msg_feedback_request_success:I

    goto :goto_1

    :cond_2
    sget v1, Lcom/mimikko/user/b$q;->msg_feedback_request_fail:I

    .line 235
    :goto_1
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object v0

    xor-int/lit8 v1, p1, 0x1

    .line 236
    invoke-virtual {v0, v1}, Ldef/bfz$a;->eJ(Z)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->ok:I

    new-instance v2, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$sSLh3EPTwjI92Hs1UjpvMgc2PI4;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$sSLh3EPTwjI92Hs1UjpvMgc2PI4;-><init>(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;Z)V

    .line 237
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 244
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 89
    sget v0, Lcom/mimikko/user/b$l;->activity_feedback:I

    return v0
.end method

.method public ks(Ljava/lang/String;)V
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnZ:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public kt(Ljava/lang/String;)V
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doa:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public ku(Ljava/lang/String;)V
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dob:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public kv(Ljava/lang/String;)V
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dod:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public kw(Ljava/lang/String;)V
    .locals 1

    .line 208
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnY:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected o(IIII)V
    .locals 0

    .line 61
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnT:Landroid/widget/TextView;

    invoke-static {p2, p1}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 62
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnU:Landroid/widget/TextView;

    invoke-static {p2, p1}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 63
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnV:Landroid/widget/TextView;

    invoke-static {p2, p1}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 64
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnW:Landroid/widget/TextView;

    invoke-static {p2, p1}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 65
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnX:Landroid/widget/TextView;

    invoke-static {p2, p1}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 66
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doh:Landroid/widget/Button;

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 68
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnQ:Landroid/widget/RadioButton;

    invoke-direct {p0, p2, p1}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->a(Landroid/widget/RadioButton;I)V

    .line 69
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnR:Landroid/widget/RadioButton;

    invoke-direct {p0, p2, p1}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->a(Landroid/widget/RadioButton;I)V

    .line 70
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnS:Landroid/widget/RadioButton;

    invoke-direct {p0, p2, p1}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->a(Landroid/widget/RadioButton;I)V

    return-void
.end method

.method public o(Ljava/util/List;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 249
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doi:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doi:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 252
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doi:Landroid/app/Dialog;

    if-nez v0, :cond_1

    .line 253
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v1, "\u9009\u62e9\u6a21\u5757"

    .line 254
    invoke-virtual {v0, v1}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    .line 255
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x43a00000    # 320.0f

    invoke-static {v1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/bfz$a;->nQ(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->cancel:I

    const/4 v2, 0x0

    .line 256
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$_703TbwzQz0MPqHZxinQBL_55uM;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackActivity$_703TbwzQz0MPqHZxinQBL_55uM;-><init>(Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;Ljava/util/List;)V

    .line 257
    invoke-virtual {v0, p1, p2, v1}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 265
    invoke-virtual {p1}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doi:Landroid/app/Dialog;

    .line 267
    :cond_1
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doi:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public oU(I)V
    .locals 2

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 177
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnQ:Landroid/widget/RadioButton;

    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 179
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnR:Landroid/widget/RadioButton;

    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 181
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->dnS:Landroid/widget/RadioButton;

    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public oV(I)V
    .locals 1

    .line 222
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    if-eqz v0, :cond_0

    .line 223
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doj:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->notifyItemChanged(I)V

    :cond_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 291
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->azS()V

    .line 292
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    .line 293
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->bXI:Landroid/app/Dialog;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->d(Landroid/app/Dialog;)V

    .line 294
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->doi:Landroid/app/Dialog;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/FeedbackActivity;->d(Landroid/app/Dialog;)V

    return-void
.end method
