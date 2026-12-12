.class public Lcom/pingplusplus/android/g$d;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pingplusplus/android/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field final synthetic a:Lcom/pingplusplus/android/g;


# direct methods
.method public constructor <init>(Lcom/pingplusplus/android/g;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/pingplusplus/android/g$d;->a:Lcom/pingplusplus/android/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public paymentResult(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/pingplusplus/android/g$d;->a:Lcom/pingplusplus/android/g;

    iget-object p1, p1, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "fail"

    const-string v1, "unknown_error"

    invoke-virtual {p1, v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "success"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/pingplusplus/android/g$d;->a:Lcom/pingplusplus/android/g;

    iget-object p1, p1, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "success"

    invoke-virtual {p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/pingplusplus/android/g$d;->a:Lcom/pingplusplus/android/g;

    iget-object p1, p1, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "fail"

    const-string v1, "unknown_error"

    invoke-virtual {p1, v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setResult(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/pingplusplus/android/g$d;->a:Lcom/pingplusplus/android/g;

    iget-object p1, p1, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "fail"

    const-string v1, "unknown_error"

    invoke-virtual {p1, v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "success"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/pingplusplus/android/g$d;->a:Lcom/pingplusplus/android/g;

    iget-object p1, p1, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "success"

    invoke-virtual {p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/pingplusplus/android/g$d;->a:Lcom/pingplusplus/android/g;

    iget-object p1, p1, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "fail"

    const-string v1, "unknown_error"

    invoke-virtual {p1, v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public testmodeResult(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/pingplusplus/android/g$d;->a:Lcom/pingplusplus/android/g;

    iget-object p1, p1, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "fail"

    const-string v1, "unknown_error"

    invoke-virtual {p1, v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, -0x1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x6f4abffd

    if-eq v1, v2, :cond_4

    const v2, -0x5185d186

    if-eq v1, v2, :cond_3

    const v2, 0x2fd71e

    if-eq v1, v2, :cond_2

    const v2, 0x5c4d208

    if-eq v1, v2, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "error"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 v0, 0x3

    goto :goto_0

    :cond_2
    const-string v1, "fail"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 v0, 0x2

    goto :goto_0

    :cond_3
    const-string v1, "cancel"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 v0, 0x1

    goto :goto_0

    :cond_4
    const-string v1, "success"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 v0, 0x0

    :cond_5
    :goto_0
    packed-switch v0, :pswitch_data_0

    iget-object p1, p0, Lcom/pingplusplus/android/g$d;->a:Lcom/pingplusplus/android/g;

    iget-object p1, p1, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "fail"

    const-string v1, "unknown_error"

    :goto_1
    invoke-virtual {p1, v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :pswitch_0
    iget-object p1, p0, Lcom/pingplusplus/android/g$d;->a:Lcom/pingplusplus/android/g;

    iget-object p1, p1, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "fail"

    const-string v1, "testmode_notify_failed"

    goto :goto_1

    :pswitch_1
    iget-object p1, p0, Lcom/pingplusplus/android/g$d;->a:Lcom/pingplusplus/android/g;

    iget-object p1, p1, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "fail"

    const-string v1, "channel_returns_fail"

    goto :goto_1

    :pswitch_2
    iget-object p1, p0, Lcom/pingplusplus/android/g$d;->a:Lcom/pingplusplus/android/g;

    iget-object p1, p1, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "cancel"

    const-string v1, "user_cancelled"

    goto :goto_1

    :pswitch_3
    iget-object p1, p0, Lcom/pingplusplus/android/g$d;->a:Lcom/pingplusplus/android/g;

    iget-object p1, p1, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "success"

    invoke-virtual {p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
