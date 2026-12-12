.class Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$3;
.super Landroid/os/CountDownTimer;
.source "UnbindByPhoneActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->countDown()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;JJ)V
    .locals 0

    .line 232
    iput-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$3;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 3

    .line 240
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$3;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->b(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Landroid/widget/Button;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$3;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    sget v2, Lcom/mimikko/user/b$q;->get_verify_code:I

    invoke-virtual {v1, v2}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 241
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$3;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->b(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method public onTick(J)V
    .locals 6

    .line 235
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$3;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->b(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Landroid/widget/Button;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$3;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-virtual {v1}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$q;->left_verify_seconds:I

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const-wide/16 v4, 0x3e8

    div-long/2addr p1, v4

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v3, p2

    invoke-virtual {v1, v2, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
