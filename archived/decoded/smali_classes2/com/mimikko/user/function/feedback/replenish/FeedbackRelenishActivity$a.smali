.class Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity$a;
.super Ljava/lang/Object;
.source "FeedbackRelenishActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private dol:Landroid/widget/TextView;

.field final synthetic dpj:Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;Landroid/widget/TextView;)V
    .locals 0

    .line 241
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity$a;->dpj:Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 242
    iput-object p2, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity$a;->dol:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 2

    .line 256
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v0

    const/16 v1, 0x1f4

    if-le v0, v1, :cond_0

    .line 257
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-interface {p1, v1, v0}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    .line 259
    :cond_0
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    sub-int/2addr v1, p1

    .line 260
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity$a;->dol:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    .line 261
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/replenish/FeedbackRelenishActivity$a;->dol:Landroid/widget/TextView;

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
