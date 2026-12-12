.class public Lcom/pingplusplus/android/PaymentActivity;
.super Landroid/app/Activity;
.source ""

# interfaces
.implements Lcom/pingplusplus/android/b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/pingplusplus/android/PaymentActivity$e;
    }
.end annotation


# static fields
.field public static final EXTRA_CHARGE:Ljava/lang/String; = "com.pingplusplus.android.PaymentActivity.CHARGE"

.field private static final o:[Ljava/lang/String;


# instance fields
.field private a:Ljava/lang/String;

.field public b:I

.field public c:I

.field public d:I

.field public e:Ljava/lang/String;

.field private f:Lorg/json/JSONObject;

.field private g:Lcom/pingplusplus/android/j;

.field private h:Z

.field private i:Z

.field private j:Z

.field private k:Lcom/pingplusplus/android/d;

.field private l:Ljava/lang/String;

.field private m:Lcom/pingplusplus/android/g;

.field private n:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    const-string v0, "alipay"

    const-string v1, "wx"

    const-string v2, "upacp"

    const-string v3, "yeepay_wap"

    const-string v4, "jdpay_wap"

    const-string v5, "bfb_wap"

    const-string v6, "qpay"

    const-string v7, "cmb_wallet"

    const-string v8, "isv_wap"

    const-string v9, "isv_qr"

    const-string v10, "cb_alipay"

    const-string v11, "cb_wx"

    const-string v12, "ccb_pay"

    const-string v13, "cmpay"

    const-string v14, "cb_isv_alipay"

    const-string v15, "cb_isv_wx"

    filled-new-array/range {v0 .. v15}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/pingplusplus/android/PaymentActivity;->o:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    const/4 v1, 0x0

    iput v1, p0, Lcom/pingplusplus/android/PaymentActivity;->b:I

    iput v1, p0, Lcom/pingplusplus/android/PaymentActivity;->c:I

    iput v1, p0, Lcom/pingplusplus/android/PaymentActivity;->d:I

    const-string v2, "cancel"

    iput-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    iput-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->g:Lcom/pingplusplus/android/j;

    iput-boolean v1, p0, Lcom/pingplusplus/android/PaymentActivity;->h:Z

    iput-boolean v1, p0, Lcom/pingplusplus/android/PaymentActivity;->i:Z

    iput-boolean v1, p0, Lcom/pingplusplus/android/PaymentActivity;->j:Z

    new-instance v0, Lcom/pingplusplus/android/PaymentActivity$e;

    invoke-direct {v0, p0}, Lcom/pingplusplus/android/PaymentActivity$e;-><init>(Lcom/pingplusplus/android/PaymentActivity;)V

    iput-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->n:Landroid/os/Handler;

    return-void
.end method

.method static synthetic a(Lcom/pingplusplus/android/PaymentActivity;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    return-object p0
.end method

.method private a(Lorg/json/JSONObject;)V
    .locals 3

    const-string v0, "upacp"

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->k(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_2

    :cond_0
    const-string v0, "wx"

    :try_start_1
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v0, :cond_d

    const-string v0, "cb_wx"

    :try_start_2
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    if-nez v0, :cond_d

    const-string v0, "cb_isv_wx"

    :try_start_3
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    if-eqz v0, :cond_1

    goto/16 :goto_1

    :cond_1
    const-string v0, "alipay"

    :try_start_4
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_0

    if-nez v0, :cond_c

    const-string v0, "cb_alipay"

    :try_start_5
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_0

    if-nez v0, :cond_c

    const-string v0, "cb_isv_alipay"

    :try_start_6
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_0

    if-eqz v0, :cond_2

    goto/16 :goto_0

    :cond_2
    const-string v0, "bfb_wap"

    :try_start_7
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->c(Lorg/json/JSONObject;)V
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_0

    goto/16 :goto_2

    :cond_3
    const-string v0, "yeepay_wap"

    :try_start_8
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->m(Lorg/json/JSONObject;)V
    :try_end_8
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_8} :catch_0

    goto/16 :goto_2

    :cond_4
    const-string v0, "jdpay_wap"

    :try_start_9
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-direct {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->i(Lorg/json/JSONObject;)V
    :try_end_9
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_9} :catch_0

    goto/16 :goto_2

    :cond_5
    const-string v0, "qpay"

    :try_start_a
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-direct {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->j(Lorg/json/JSONObject;)V
    :try_end_a
    .catch Lorg/json/JSONException; {:try_start_a .. :try_end_a} :catch_0

    goto/16 :goto_2

    :cond_6
    const-string v0, "cmb_wallet"

    :try_start_b
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-direct {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->e(Lorg/json/JSONObject;)V
    :try_end_b
    .catch Lorg/json/JSONException; {:try_start_b .. :try_end_b} :catch_0

    goto :goto_2

    :cond_7
    const-string v0, "isv_wap"

    :try_start_c
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-direct {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->h(Lorg/json/JSONObject;)V
    :try_end_c
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_c} :catch_0

    goto :goto_2

    :cond_8
    const-string v0, "isv_qr"

    :try_start_d
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-direct {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->g(Lorg/json/JSONObject;)V
    :try_end_d
    .catch Lorg/json/JSONException; {:try_start_d .. :try_end_d} :catch_0

    goto :goto_2

    :cond_9
    const-string v0, "ccb_pay"

    :try_start_e
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-direct {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->d(Lorg/json/JSONObject;)V
    :try_end_e
    .catch Lorg/json/JSONException; {:try_start_e .. :try_end_e} :catch_0

    goto :goto_2

    :cond_a
    const-string v0, "cmpay"

    :try_start_f
    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-direct {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->f(Lorg/json/JSONObject;)V

    goto :goto_2

    :cond_b
    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object p1

    iput-object v1, p1, Lcom/pingplusplus/android/PingppObject;->currentChannel:Ljava/lang/String;

    const-string p1, "fail"

    const-string v0, "invalid_credential"

    invoke-virtual {p0, p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_c
    :goto_0
    invoke-direct {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->b(Lorg/json/JSONObject;)V

    goto :goto_2

    :cond_d
    :goto_1
    invoke-direct {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->l(Lorg/json/JSONObject;)V
    :try_end_f
    .catch Lorg/json/JSONException; {:try_start_f .. :try_end_f} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object p1

    iput-object v1, p1, Lcom/pingplusplus/android/PingppObject;->currentChannel:Ljava/lang/String;

    const-string p1, "fail"

    const-string v0, "invalid_credential"

    invoke-virtual {p0, p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method private a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    if-eqz p3, :cond_0

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    :cond_0
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v0, "[]"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_1

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "{}"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method static synthetic b(Lcom/pingplusplus/android/PaymentActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/PaymentActivity;->n:Landroid/os/Handler;

    return-object p0
.end method

.method private b(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    new-instance p1, Lcom/pingplusplus/android/g;

    iget-object p2, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    invoke-direct {p1, p0, p2}, Lcom/pingplusplus/android/g;-><init>(Landroid/app/Activity;Lorg/json/JSONObject;)V

    iput-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->m:Lcom/pingplusplus/android/g;

    return-void
.end method

.method private b(Lorg/json/JSONObject;)V
    .locals 3

    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PaymentActivity start alipay credential : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    const-string p1, "orderInfo"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/16 v1, 0x8

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "https://"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "com.eg.android.AlipayGphone"

    invoke-static {p0, v0}, Lcom/pingplusplus/android/f;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "fail"

    const-string v0, "alipay_app_not_installed"

    :goto_0
    invoke-virtual {p0, p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "alipays://platformapi/startapp?appId=20000067&url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :try_start_0
    const-string v2, "UTF-8"

    invoke-static {p1, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Opening URL: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/4 p1, 0x1

    iput p1, p0, Lcom/pingplusplus/android/PaymentActivity;->d:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    const-string p1, "fail"

    const-string v0, "URL_encode_failed"

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/pingplusplus/android/PaymentActivity$b;

    invoke-direct {v0, p0, p1}, Lcom/pingplusplus/android/PaymentActivity$b;-><init>(Lcom/pingplusplus/android/PaymentActivity;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :goto_1
    return-void
.end method

.method private c()V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/pingplusplus/android/PaymentActivity$a;

    invoke-direct {v1, p0}, Lcom/pingplusplus/android/PaymentActivity$a;-><init>(Lcom/pingplusplus/android/PaymentActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private c(Lorg/json/JSONObject;)V
    .locals 1

    new-instance p1, Lcom/pingplusplus/android/k/a;

    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    invoke-direct {p1, p0, v0}, Lcom/pingplusplus/android/k/a;-><init>(Landroid/app/Activity;Lorg/json/JSONObject;)V

    iput-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->m:Lcom/pingplusplus/android/g;

    return-void
.end method

.method private d(Lorg/json/JSONObject;)V
    .locals 2

    const-string v0, "ccb_pay"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "orderinfo"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/ccb/ccbnetpay/platform/CcbPayPlatform$Builder;

    invoke-direct {v0}, Lcom/ccb/ccbnetpay/platform/CcbPayPlatform$Builder;-><init>()V

    invoke-virtual {v0, p0}, Lcom/ccb/ccbnetpay/platform/CcbPayPlatform$Builder;->setActivity(Landroid/app/Activity;)Lcom/ccb/ccbnetpay/platform/CcbPayPlatform$Builder;

    move-result-object v0

    new-instance v1, Lcom/pingplusplus/android/PaymentActivity$d;

    invoke-direct {v1, p0}, Lcom/pingplusplus/android/PaymentActivity$d;-><init>(Lcom/pingplusplus/android/PaymentActivity;)V

    invoke-virtual {v0, v1}, Lcom/ccb/ccbnetpay/platform/CcbPayPlatform$Builder;->setListener(Lcom/ccb/ccbnetpay/message/CcbPayResultListener;)Lcom/ccb/ccbnetpay/platform/CcbPayPlatform$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ccb/ccbnetpay/platform/CcbPayPlatform$Builder;->setParams(Ljava/lang/String;)Lcom/ccb/ccbnetpay/platform/CcbPayPlatform$Builder;

    move-result-object p1

    sget-object v0, Lcom/ccb/ccbnetpay/platform/Platform$PayStyle;->APP_OR_H5_PAY:Lcom/ccb/ccbnetpay/platform/Platform$PayStyle;

    invoke-virtual {p1, v0}, Lcom/ccb/ccbnetpay/platform/CcbPayPlatform$Builder;->setPayStyle(Lcom/ccb/ccbnetpay/platform/Platform$PayStyle;)Lcom/ccb/ccbnetpay/platform/CcbPayPlatform$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ccb/ccbnetpay/platform/CcbPayPlatform$Builder;->build()Lcom/ccb/ccbnetpay/platform/Platform;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ccb/ccbnetpay/platform/Platform;->pay()V

    return-void
.end method

.method private e(Lorg/json/JSONObject;)V
    .locals 1

    const-string v0, "cmb_wallet"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "cmbmobilebank://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const-string p1, "android.intent.action.VIEW"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/pingplusplus/android/PaymentActivity;->i:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "fail"

    const-string v0, "cmbwallet_app_not_installed"

    invoke-virtual {p0, p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/pingplusplus/android/k/b;

    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    invoke-direct {p1, p0, v0}, Lcom/pingplusplus/android/k/b;-><init>(Landroid/app/Activity;Lorg/json/JSONObject;)V

    iput-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->m:Lcom/pingplusplus/android/g;

    :goto_0
    return-void
.end method

.method private f(Lorg/json/JSONObject;)V
    .locals 3

    const-string v0, "cmpay"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v0, "SESSIONID"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "extra"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "user_token"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/cmcc/wallet/openpay/MocamOpenPayManager;->getInstance()Lcom/cmcc/wallet/openpay/MocamOpenPayManager;

    move-result-object v1

    new-instance v2, Lcom/pingplusplus/android/a;

    invoke-direct {v2, p0}, Lcom/pingplusplus/android/a;-><init>(Lcom/pingplusplus/android/PaymentActivity;)V

    invoke-virtual {v1, v2}, Lcom/cmcc/wallet/openpay/MocamOpenPayManager;->setMocamOpenPayListener(Lcom/cmcc/wallet/openpay/MocamOpenPayListener;)V

    invoke-static {}, Lcom/cmcc/wallet/openpay/MocamOpenPayManager;->getInstance()Lcom/cmcc/wallet/openpay/MocamOpenPayManager;

    move-result-object v1

    invoke-virtual {v1, p0, p1, v0}, Lcom/cmcc/wallet/openpay/MocamOpenPayManager;->pay(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private g(Lorg/json/JSONObject;)V
    .locals 2

    :try_start_0
    const-string v0, "isv_qr"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "alipays://platformapi/startApp?saId=10000007&qrcode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "android.intent.action.VIEW"

    :try_start_1
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "fail"

    const-string v0, "alipay_app_not_installed"

    invoke-virtual {p0, p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private h(Lorg/json/JSONObject;)V
    .locals 2

    :try_start_0
    const-string v0, "isv_wap"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "alipays://platformapi/startApp?appId=10000011&url="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "android.intent.action.VIEW"

    :try_start_1
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "fail"

    const-string v0, "alipay_app_not_installed"

    invoke-virtual {p0, p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private i(Lorg/json/JSONObject;)V
    .locals 1

    new-instance p1, Lcom/pingplusplus/android/k/c;

    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    invoke-direct {p1, p0, v0}, Lcom/pingplusplus/android/k/c;-><init>(Landroid/app/Activity;Lorg/json/JSONObject;)V

    iput-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->m:Lcom/pingplusplus/android/g;

    return-void
.end method

.method private j(Lorg/json/JSONObject;)V
    .locals 4

    :try_start_0
    const-string v0, "qpay"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PaymentActivity start qpay credential : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    const-string p1, "app_id"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v1

    iput-object p1, v1, Lcom/pingplusplus/android/PingppObject;->qqAppId:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    new-instance v1, Lcom/pingplusplus/android/d;

    invoke-direct {v1, p0, p1}, Lcom/pingplusplus/android/d;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/pingplusplus/android/PaymentActivity;->k:Lcom/pingplusplus/android/d;
    :try_end_1
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object p1

    iget-object v1, p0, Lcom/pingplusplus/android/PaymentActivity;->k:Lcom/pingplusplus/android/d;

    iput-object v1, p1, Lcom/pingplusplus/android/PingppObject;->pingppQPayHandler:Lcom/pingplusplus/android/d;

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->k:Lcom/pingplusplus/android/d;

    invoke-virtual {p1}, Lcom/pingplusplus/android/d;->b()Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "invalid"

    const-string v0, "qq_app_not_installed"

    invoke-virtual {p0, p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->k:Lcom/pingplusplus/android/d;

    invoke-virtual {p1}, Lcom/pingplusplus/android/d;->a()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    iput p1, p0, Lcom/pingplusplus/android/PaymentActivity;->c:I

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->k:Lcom/pingplusplus/android/d;

    invoke-virtual {p1, v0}, Lcom/pingplusplus/android/d;->a(Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_1
    const-string p1, "fail"

    const-string v0, "qq_app_not_support"

    invoke-virtual {p0, p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/NoClassDefFoundError;->printStackTrace()V

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object p1

    iget-object p1, p1, Lcom/pingplusplus/android/PingppObject;->currentChannel:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    const-string v0, "fail"

    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "channel_sdk_not_included:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u4e0d\u652f\u6301\u8be5\u6e20\u9053: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u3002\u7f3a\u5c11QQ\u94b1\u5305\u7684 SDK\u3002"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    return-void

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private k(Lorg/json/JSONObject;)V
    .locals 2

    const-class v0, Lcom/pingplusplus/android/PaymentActivity;

    const-string v1, "/assets/data.bin"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "PING++"

    const-string v0, "\u7f3a\u5c11 data.bin \u6587\u4ef6, \u5c06 SDK \u4e2d assets \u4e0b data.bin  \u6587\u4ef6\u62f7\u8d1d\u5230\u9879\u76ee\u4e2d"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, "fail"

    invoke-virtual {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->n(Lorg/json/JSONObject;)V

    return-void
.end method

.method private l(Lorg/json/JSONObject;)V
    .locals 3

    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PaymentActivity start wx credential : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    const-string p1, "appId"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v1

    iput-object p1, v1, Lcom/pingplusplus/android/PingppObject;->wxAppId:Ljava/lang/String;

    :try_start_0
    new-instance v1, Lcom/pingplusplus/android/i;

    invoke-direct {v1, p0, p1}, Lcom/pingplusplus/android/i;-><init>(Lcom/pingplusplus/android/PaymentActivity;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/pingplusplus/android/PaymentActivity;->g:Lcom/pingplusplus/android/j;
    :try_end_0
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object p1

    iget-object v1, p0, Lcom/pingplusplus/android/PaymentActivity;->g:Lcom/pingplusplus/android/j;

    iput-object v1, p1, Lcom/pingplusplus/android/PingppObject;->pingppWxHandler:Lcom/pingplusplus/android/j;

    invoke-interface {v1}, Lcom/pingplusplus/android/j;->b()Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "invalid"

    const-string v0, "wx_app_not_installed"

    invoke-virtual {p0, p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->g:Lcom/pingplusplus/android/j;

    invoke-interface {p1}, Lcom/pingplusplus/android/j;->a()I

    move-result p1

    const v1, 0x22000001

    const/4 v2, 0x1

    if-lt p1, v1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    iput v2, p0, Lcom/pingplusplus/android/PaymentActivity;->b:I

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->g:Lcom/pingplusplus/android/j;

    invoke-interface {p1, v0}, Lcom/pingplusplus/android/j;->a(Lorg/json/JSONObject;)V

    goto :goto_1

    :cond_2
    const-string p1, "fail"

    const-string v0, "wx_app_not_support"

    invoke-virtual {p0, p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/NoClassDefFoundError;->printStackTrace()V

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object p1

    iget-object p1, p1, Lcom/pingplusplus/android/PingppObject;->currentChannel:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "channel_sdk_not_included:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4e0d\u652f\u6301\u8be5\u6e20\u9053: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u3002\u7f3a\u5c11\u5fae\u4fe1\u7684 SDK\u3002"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "fail"

    invoke-virtual {p0, v1, v0, p1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private m(Lorg/json/JSONObject;)V
    .locals 1

    new-instance p1, Lcom/pingplusplus/android/k/d;

    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    invoke-direct {p1, p0, v0}, Lcom/pingplusplus/android/k/d;-><init>(Landroid/app/Activity;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iget-boolean v0, v0, Lcom/pingplusplus/android/PingppObject;->ignoreTitleBar:Z

    invoke-virtual {p1, v0}, Lcom/pingplusplus/android/g;->a(Z)Lcom/pingplusplus/android/g;

    move-result-object p1

    iput-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->m:Lcom/pingplusplus/android/g;

    return-void
.end method

.method private n(Lorg/json/JSONObject;)V
    .locals 3

    const-string v0, "upacp"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PaymentActivity start upacp credential: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", isPermissionSEPay: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean p1, Lcom/pingplusplus/android/Pingpp;->isPermissionSEPay:Z

    if-eqz p1, :cond_0

    const-string p1, "true"

    goto :goto_0

    :cond_0
    const-string p1, "false"

    :goto_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    const-string p1, "tn"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "mode"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :try_start_0
    new-instance v1, Lcom/pingplusplus/android/PaymentActivity$c;

    invoke-direct {v1, p0, p1, v0}, Lcom/pingplusplus/android/PaymentActivity$c;-><init>(Lcom/pingplusplus/android/PaymentActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v1}, Lcom/unionpay/UPPayAssistEx;->getSEPayInfo(Landroid/content/Context;Lcom/unionpay/UPQuerySEPayInfoCallback;)I
    :try_end_0
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/NoClassDefFoundError;->printStackTrace()V

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object p1

    iget-object p1, p1, Lcom/pingplusplus/android/PingppObject;->currentChannel:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "channel_sdk_not_included:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4e0d\u652f\u6301\u8be5\u6e20\u9053: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u3002\u7f3a\u5c11\u94f6\u8054\u7684 SDK\u3002"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "fail"

    invoke-virtual {p0, v1, v0, p1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iget v0, v0, Lcom/pingplusplus/android/PingppObject;->qpayErrCode:I

    if-nez v0, :cond_0

    const-string v0, "success"

    invoke-virtual {p0, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    const-string v0, "cancel"

    const-string v1, "user_cancelled"

    invoke-virtual {p0, v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "qpay_err_code:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "fail"

    const-string v2, "channel_returns_fail"

    invoke-virtual {p0, v1, v2, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    const/16 v1, -0xa

    iput v1, v0, Lcom/pingplusplus/android/PingppObject;->qpayErrCode:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 1

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, ""

    invoke-virtual {p0, p1, p2, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setResultAndFinish result="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " isWXPayEntryActivity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/pingplusplus/android/PaymentActivity;->h:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/pingplusplus/android/PingppLog;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/pingplusplus/android/PingppObject;->currentChannel:Ljava/lang/String;

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iput-object v1, v0, Lcom/pingplusplus/android/PingppObject;->pingppWxHandler:Lcom/pingplusplus/android/j;

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iput-object v1, v0, Lcom/pingplusplus/android/PingppObject;->pingppQPayHandler:Lcom/pingplusplus/android/d;

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iput-object v1, v0, Lcom/pingplusplus/android/PingppObject;->qpayScheme:Ljava/lang/String;

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iput-object v1, v0, Lcom/pingplusplus/android/PingppObject;->wxAppId:Ljava/lang/String;

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iput-object v1, v0, Lcom/pingplusplus/android/PingppObject;->qqAppId:Ljava/lang/String;

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "pay_result"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "error_msg"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "extra_msg"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, -0x1

    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public a(ZLjava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/pingplusplus/android/PaymentActivity;->c:I

    if-eqz p1, :cond_0

    const-string p1, "success"

    invoke-virtual {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const/4 p1, -0x1

    if-ne p3, p1, :cond_1

    const-string p1, "cancel"

    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const-string p1, "fail"

    goto :goto_0

    :goto_1
    return-void
.end method

.method protected a(Landroid/content/Intent;)Z
    .locals 2

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    const-string v1, "alipayagreementresult"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected a(Landroid/content/Intent;Z)Z
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p2, :cond_0

    iget p2, p0, Lcom/pingplusplus/android/PaymentActivity;->d:I

    if-ne p2, v1, :cond_0

    iput v0, p0, Lcom/pingplusplus/android/PaymentActivity;->d:I

    :goto_0
    const-string p1, "unknown"

    const-string p2, "please_check_result_from_server"

    invoke-virtual {p0, p1, p2}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p1

    const-string p2, "alipayagreementresult"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public b()V
    .locals 3

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iget v0, v0, Lcom/pingplusplus/android/PingppObject;->wxErrCode:I

    if-nez v0, :cond_0

    const-string v0, "success"

    invoke-virtual {p0, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 v1, -0x2

    if-ne v0, v1, :cond_1

    const-string v0, "cancel"

    const-string v1, "user_cancelled"

    invoke-virtual {p0, v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "wx_err_code:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "fail"

    const-string v2, "channel_returns_fail"

    invoke-virtual {p0, v1, v2, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    const/16 v1, -0xa

    iput v1, v0, Lcom/pingplusplus/android/PingppObject;->wxErrCode:I

    return-void
.end method

.method protected b(Landroid/content/Intent;)Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Landroid/content/Intent;Z)Z

    move-result p1

    return p1
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 5

    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->m:Lcom/pingplusplus/android/g;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, -0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v1, :cond_3

    iget-object v1, p0, Lcom/pingplusplus/android/PaymentActivity;->m:Lcom/pingplusplus/android/g;

    iget-object v1, v1, Lcom/pingplusplus/android/g;->l:Landroid/webkit/ValueCallback;

    if-nez v1, :cond_0

    return-void

    :cond_0
    if-eqz p3, :cond_2

    if-eq p2, v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    goto :goto_1

    :cond_2
    :goto_0
    move-object v0, v2

    :goto_1
    iget-object v1, p0, Lcom/pingplusplus/android/PaymentActivity;->m:Lcom/pingplusplus/android/g;

    iget-object v1, v1, Lcom/pingplusplus/android/g;->l:Landroid/webkit/ValueCallback;

    invoke-interface {v1, v0}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->m:Lcom/pingplusplus/android/g;

    iput-object v2, v0, Lcom/pingplusplus/android/g;->l:Landroid/webkit/ValueCallback;

    goto :goto_5

    :cond_3
    iget-object v3, p0, Lcom/pingplusplus/android/PaymentActivity;->m:Lcom/pingplusplus/android/g;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x2

    if-ne p1, v3, :cond_8

    iget-object v3, p0, Lcom/pingplusplus/android/PaymentActivity;->m:Lcom/pingplusplus/android/g;

    iget-object v3, v3, Lcom/pingplusplus/android/g;->m:Landroid/webkit/ValueCallback;

    if-nez v3, :cond_4

    return-void

    :cond_4
    if-eqz p3, :cond_6

    if-eq p2, v0, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    goto :goto_3

    :cond_6
    :goto_2
    move-object v0, v2

    :goto_3
    const/4 v3, 0x0

    if-eqz v0, :cond_7

    iget-object v4, p0, Lcom/pingplusplus/android/PaymentActivity;->m:Lcom/pingplusplus/android/g;

    iget-object v4, v4, Lcom/pingplusplus/android/g;->m:Landroid/webkit/ValueCallback;

    new-array v1, v1, [Landroid/net/Uri;

    aput-object v0, v1, v3

    invoke-interface {v4, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    goto :goto_4

    :cond_7
    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->m:Lcom/pingplusplus/android/g;

    iget-object v0, v0, Lcom/pingplusplus/android/g;->m:Landroid/webkit/ValueCallback;

    new-array v1, v3, [Landroid/net/Uri;

    invoke-interface {v0, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    :goto_4
    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->m:Lcom/pingplusplus/android/g;

    iput-object v2, v0, Lcom/pingplusplus/android/g;->m:Landroid/webkit/ValueCallback;

    :cond_8
    :goto_5
    const/16 v0, 0x10

    if-ne p1, v0, :cond_9

    const-string v0, "success"

    invoke-virtual {p0, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    :cond_9
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object p1

    iget-object p1, p1, Lcom/pingplusplus/android/PingppObject;->currentChannel:Ljava/lang/String;

    if-eqz p1, :cond_a

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object p1

    iget-object p1, p1, Lcom/pingplusplus/android/PingppObject;->currentChannel:Ljava/lang/String;

    const-string p2, "upacp"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_a

    return-void

    :cond_a
    if-nez p3, :cond_b

    const-string p1, "fail"

    const-string p2, ""

    invoke-virtual {p0, p1, p2}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_b
    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "pay_result"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_c

    const-string p1, "fail"

    :goto_6
    invoke-virtual {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    goto :goto_8

    :cond_c
    const-string p2, "success"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_d

    const-string p1, "success"

    goto :goto_6

    :cond_d
    const-string p2, "fail"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_e

    const-string p1, "fail"

    const-string p2, "channel_returns_fail"

    :goto_7
    invoke-virtual {p0, p1, p2}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    :cond_e
    const-string p2, "cancel"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_f

    const-string p1, "cancel"

    const-string p2, "user_cancelled"

    goto :goto_7

    :cond_f
    const-string p1, "fail"

    const-string p2, "unknown_error"

    goto :goto_7

    :goto_8
    return-void
.end method

.method public onBackPressed()V
    .locals 3

    const-string v0, "ACTIVITY_LIFE_CYCLE: onBackPressed"

    invoke-static {v0}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->m:Lcom/pingplusplus/android/g;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/pingplusplus/android/g;->b()V

    return-void

    :cond_0
    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/pingplusplus/android/PingppObject;->currentChannel:Ljava/lang/String;

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iget-object v1, p0, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    const-string v2, "pay_result"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, -0x1

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    const-string v0, "ACTIVITY_LIFE_CYCLE: onCreate"

    invoke-static {v0}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    if-eqz p1, :cond_0

    const-string p1, "unknown"

    invoke-virtual {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->b(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "com.pingplusplus.android.PaymentActivity.CHARGE"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PaymentActivity received charge: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string p1, "order"

    :try_start_1
    iget-object v1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v2, "object"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "livemode"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    iget-object v1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v2, "charge"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    iget-object v1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v2, "app"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->l:Ljava/lang/String;

    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v3, "charge_essentials"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "livemode"

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string p1, "app"

    invoke-virtual {v2, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    const-string p1, "order_id"

    :try_start_2
    iget-object v1, p0, Lcom/pingplusplus/android/PaymentActivity;->l:Ljava/lang/String;

    invoke-virtual {v2, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "charge"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "charge"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    if-eqz p1, :cond_2

    const-string p1, "null"

    :try_start_3
    iget-object v1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v3, "charge"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "charge"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    const-string p1, "id"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "id"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    if-eqz p1, :cond_3

    const-string p1, "null"

    :try_start_4
    const-string v1, "id"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "id"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "charges"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "charges"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "data"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const-string v1, "channel"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_5

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "channel"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "id"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    move-object p1, v0

    :goto_1
    if-nez p1, :cond_6

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->l:Ljava/lang/String;

    :cond_6
    const-string v1, "id"

    invoke-virtual {v2, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iput-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_2

    :cond_7
    const-string p1, "recharge"

    :try_start_5
    iget-object v1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v2, "object"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "charge"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    :cond_8
    :goto_2
    invoke-direct {p0}, Lcom/pingplusplus/android/PaymentActivity;->c()V

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "credential"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "channel"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "livemode"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "livemode"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_a

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "paid"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "id"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v1}, Lcom/pingplusplus/android/PaymentActivity;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_9
    const-string p1, "fail"

    const-string v1, "invalid_charge"

    invoke-virtual {p0, p1, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    return-void

    :cond_a
    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->f:Lorg/json/JSONObject;

    const-string v1, "credential"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_5

    :cond_b
    const-string p1, "fail"

    const-string v1, "invalid_charge_no_credential"

    invoke-virtual {p0, p1, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_4

    :catch_0
    const-string p1, "fail"

    const-string v1, "invalid_charge_json_decode_fail"

    invoke-virtual {p0, p1, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    :goto_4
    move-object p1, v0

    :goto_5
    if-eqz p1, :cond_e

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v1

    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    iput-object v2, v1, Lcom/pingplusplus/android/PingppObject;->currentChannel:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PaymentActivity received channel: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    sget-object v1, Lcom/pingplusplus/android/PaymentActivity;->o:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object p1

    iput-object v0, p1, Lcom/pingplusplus/android/PingppObject;->currentChannel:Ljava/lang/String;

    const-string p1, "fail"

    const-string v0, "invalid_charge_no_such_channel"

    invoke-virtual {p0, p1, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_d
    invoke-direct {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->a(Lorg/json/JSONObject;)V

    goto :goto_6

    :cond_e
    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object p1

    iget-object p1, p1, Lcom/pingplusplus/android/PingppObject;->wxAppId:Ljava/lang/String;

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iget-object v0, v0, Lcom/pingplusplus/android/PingppObject;->qqAppId:Ljava/lang/String;

    if-eqz p1, :cond_f

    const-string p1, "isWXPayEntryActivity"

    invoke-static {p1}, Lcom/pingplusplus/android/PingppLog;->a(Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/pingplusplus/android/PaymentActivity;->h:Z

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object p1

    iget-object p1, p1, Lcom/pingplusplus/android/PingppObject;->pingppWxHandler:Lcom/pingplusplus/android/j;

    iput-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->g:Lcom/pingplusplus/android/j;

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->g:Lcom/pingplusplus/android/j;

    if-eqz p1, :cond_11

    invoke-interface {p1, p0}, Lcom/pingplusplus/android/j;->a(Lcom/pingplusplus/android/PaymentActivity;)V

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->g:Lcom/pingplusplus/android/j;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/pingplusplus/android/j;->a(Landroid/content/Intent;)V

    goto :goto_6

    :cond_f
    if-eqz v0, :cond_10

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object p1

    iget-object p1, p1, Lcom/pingplusplus/android/PingppObject;->pingppQPayHandler:Lcom/pingplusplus/android/d;

    iput-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->k:Lcom/pingplusplus/android/d;

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->k:Lcom/pingplusplus/android/d;

    if-eqz p1, :cond_11

    invoke-virtual {p1, p0}, Lcom/pingplusplus/android/d;->a(Lcom/pingplusplus/android/PaymentActivity;)V

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->k:Lcom/pingplusplus/android/d;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/pingplusplus/android/d;->a(Landroid/content/Intent;)V

    goto :goto_6

    :cond_10
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_11
    :goto_6
    return-void
.end method

.method public onDestroy()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    const-string v0, "ACTIVITY_LIFE_CYCLE: onDestroy"

    invoke-static {v0}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDestroy isWXPayEntryActivity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/pingplusplus/android/PaymentActivity;->h:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/pingplusplus/android/PingppLog;->a(Ljava/lang/String;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/pingplusplus/android/PaymentActivity;->d:I

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 2

    const-string v0, "ACTIVITY_LIFE_CYCLE: onNewIntent"

    invoke-static {v0}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onNewIntent isWXPayEntryActivity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/pingplusplus/android/PaymentActivity;->h:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/pingplusplus/android/PingppLog;->a(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/pingplusplus/android/PaymentActivity;->a(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->g:Lcom/pingplusplus/android/j;

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->g:Lcom/pingplusplus/android/j;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/pingplusplus/android/j;->a(Landroid/content/Intent;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->k:Lcom/pingplusplus/android/d;

    if-eqz v0, :cond_2

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    iget-object p1, p0, Lcom/pingplusplus/android/PaymentActivity;->k:Lcom/pingplusplus/android/d;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/pingplusplus/android/d;->a(Landroid/content/Intent;)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected onPause()V
    .locals 3

    const-string v0, "ACTIVITY_LIFE_CYCLE: onPause"

    invoke-static {v0}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    iget v0, p0, Lcom/pingplusplus/android/PaymentActivity;->b:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    iput v1, p0, Lcom/pingplusplus/android/PaymentActivity;->b:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/pingplusplus/android/PaymentActivity;->c:I

    if-ne v0, v2, :cond_1

    iput v1, p0, Lcom/pingplusplus/android/PaymentActivity;->c:I

    :cond_1
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 4

    const-string v0, "ACTIVITY_LIFE_CYCLE: onResume"

    invoke-static {v0}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onResume wxPayStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/pingplusplus/android/PaymentActivity;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " isWXPayEntryActivity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/pingplusplus/android/PaymentActivity;->h:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/pingplusplus/android/PingppLog;->a(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Landroid/content/Intent;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/pingplusplus/android/PaymentActivity;->b:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_8

    iget v3, p0, Lcom/pingplusplus/android/PaymentActivity;->c:I

    if-ne v3, v2, :cond_1

    goto/16 :goto_1

    :cond_1
    const/16 v2, -0xa

    if-nez v0, :cond_2

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iget v0, v0, Lcom/pingplusplus/android/PingppObject;->wxErrCode:I

    if-eq v0, v2, :cond_2

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iget-object v0, v0, Lcom/pingplusplus/android/PingppObject;->currentChannel:Ljava/lang/String;

    const-string v3, "wx"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/pingplusplus/android/PaymentActivity;->b()V

    goto :goto_2

    :cond_2
    iget v0, p0, Lcom/pingplusplus/android/PaymentActivity;->c:I

    if-nez v0, :cond_3

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iget v0, v0, Lcom/pingplusplus/android/PingppObject;->qpayErrCode:I

    if-eq v0, v2, :cond_3

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iget-object v0, v0, Lcom/pingplusplus/android/PingppObject;->currentChannel:Ljava/lang/String;

    const-string v2, "qpay"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/pingplusplus/android/PaymentActivity;->a()V

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    const-string v2, "isv_wap"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    const-string v2, "isv_qr"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    :cond_4
    iget-boolean v0, p0, Lcom/pingplusplus/android/PaymentActivity;->i:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    iput-boolean v2, p0, Lcom/pingplusplus/android/PaymentActivity;->i:Z

    goto :goto_0

    :cond_5
    iget-boolean v0, p0, Lcom/pingplusplus/android/PaymentActivity;->j:Z

    if-eqz v0, :cond_6

    iput-boolean v2, p0, Lcom/pingplusplus/android/PaymentActivity;->j:Z

    goto :goto_0

    :cond_6
    iget-object v0, p0, Lcom/pingplusplus/android/PaymentActivity;->a:Ljava/lang/String;

    const-string v2, "ccb_pay"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lcom/pingplusplus/android/PaymentActivity;->j:Z

    if-nez v0, :cond_9

    iput-boolean v1, p0, Lcom/pingplusplus/android/PaymentActivity;->j:Z

    goto :goto_2

    :cond_7
    :goto_0
    const-string v0, "unknown"

    invoke-virtual {p0, v0}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    goto :goto_2

    :cond_8
    :goto_1
    const-string v0, "cancel"

    const-string v1, "user_cancelled"

    invoke-virtual {p0, v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :goto_2
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "ACTIVITY_LIFE_CYCLE: onSaveInstanceState"

    invoke-static {v0}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method
