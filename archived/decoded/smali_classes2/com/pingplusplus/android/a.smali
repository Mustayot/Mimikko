.class public Lcom/pingplusplus/android/a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lcom/cmcc/wallet/openpay/MocamOpenPayListener;


# instance fields
.field private a:Lcom/pingplusplus/android/PaymentActivity;


# direct methods
.method constructor <init>(Lcom/pingplusplus/android/PaymentActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/pingplusplus/android/a;->a:Lcom/pingplusplus/android/PaymentActivity;

    return-void
.end method


# virtual methods
.method public onMocamPayResponse(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object p1, p0, Lcom/pingplusplus/android/a;->a:Lcom/pingplusplus/android/PaymentActivity;

    const-string p2, "success"

    invoke-virtual {p1, p2}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    goto :goto_1

    :pswitch_1
    iget-object p1, p0, Lcom/pingplusplus/android/a;->a:Lcom/pingplusplus/android/PaymentActivity;

    const-string p2, "cancel"

    const-string p3, "user_cancelled"

    invoke-virtual {p1, p2, p3}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :pswitch_2
    iget-object p1, p0, Lcom/pingplusplus/android/a;->a:Lcom/pingplusplus/android/PaymentActivity;

    const-string p2, "fail"

    const-string v0, "cmpay_app_not_installed"

    goto :goto_0

    :pswitch_3
    iget-object p1, p0, Lcom/pingplusplus/android/a;->a:Lcom/pingplusplus/android/PaymentActivity;

    const-string p2, "fail"

    const-string v0, "cmpay_app_need_upgrade"

    :goto_0
    invoke-virtual {p1, p2, v0, p3}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch -0x3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
