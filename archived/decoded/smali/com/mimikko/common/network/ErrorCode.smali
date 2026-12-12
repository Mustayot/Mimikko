.class public Lcom/mimikko/common/network/ErrorCode;
.super Ljava/lang/Object;
.source "ErrorCode.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/common/network/ErrorCode$a;,
        Lcom/mimikko/common/network/ErrorCode$Error;
    }
.end annotation


# static fields
.field public static final ERROR_CONNECT:I = 0x384

.field public static final ERROR_TIMEOUT:I = 0x385

.field public static final bJZ:I = 0x3e8

.field public static final bKa:I = 0x71

.field public static final bKb:Ljava/lang/String; = "mmn.mimikkoui.USER_LOGIN_OUT"

.field public static final bKc:Ljava/lang/String; = "mmn.mimikkoui.QQ_HAS_BIND"

.field public static final bKd:Ljava/lang/String; = "mmn.mimikkoui.VERSION_HAS_DEPRECATED"

.field private static bKe:Lcom/mimikko/common/network/ErrorCode$a;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static XJ()V
    .locals 1

    const/4 v0, 0x0

    .line 189
    sput-object v0, Lcom/mimikko/common/network/ErrorCode;->bKe:Lcom/mimikko/common/network/ErrorCode$a;

    return-void
.end method

.method private static synthetic a(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 217
    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Ldef/bfq;->jL(I)V

    .line 218
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method public static a(Lcom/mimikko/common/network/ErrorCode$a;)V
    .locals 0

    .line 185
    sput-object p0, Lcom/mimikko/common/network/ErrorCode;->bKe:Lcom/mimikko/common/network/ErrorCode$a;

    return-void
.end method

.method private static synthetic b(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 214
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method public static jk(I)Lcom/mimikko/common/network/ErrorCode$Error;
    .locals 5

    .line 165
    invoke-static {}, Lcom/mimikko/common/network/ErrorCode$Error;->values()[Lcom/mimikko/common/network/ErrorCode$Error;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 166
    iget v4, v3, Lcom/mimikko/common/network/ErrorCode$Error;->code:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static jl(I)Ljava/lang/String;
    .locals 5

    .line 174
    invoke-static {}, Lcom/mimikko/common/network/ErrorCode$Error;->values()[Lcom/mimikko/common/network/ErrorCode$Error;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 175
    iget v4, v3, Lcom/mimikko/common/network/ErrorCode$Error;->code:I

    if-ne v4, p0, :cond_0

    .line 176
    invoke-virtual {v3}, Lcom/mimikko/common/network/ErrorCode$Error;->getMsg()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method public static synthetic lambda$K-5rD0qFQXh2vTO4fpmAFy8pbCk(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/common/network/ErrorCode;->b(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$bZAA-EFyNEEcBb6OsCXSjg3F_dI(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/common/network/ErrorCode;->a(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static n(Landroid/content/Context;I)V
    .locals 2

    .line 193
    invoke-static {p1}, Lcom/mimikko/common/network/ErrorCode;->jl(I)Ljava/lang/String;

    move-result-object v0

    .line 194
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 195
    sget-object v1, Lcom/mimikko/common/network/ErrorCode$Error;->FORBIDDEN:Lcom/mimikko/common/network/ErrorCode$Error;

    invoke-virtual {v1}, Lcom/mimikko/common/network/ErrorCode$Error;->getCode()I

    move-result v1

    if-ne p1, v1, :cond_0

    .line 196
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v1, "mmn.mimikkoui.USER_LOGIN_OUT"

    .line 197
    invoke-virtual {p1, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 198
    invoke-virtual {p0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_0

    .line 199
    :cond_0
    sget-object v1, Lcom/mimikko/common/network/ErrorCode$Error;->QQ_EXISTS:Lcom/mimikko/common/network/ErrorCode$Error;

    invoke-virtual {v1}, Lcom/mimikko/common/network/ErrorCode$Error;->getCode()I

    move-result v1

    if-ne p1, v1, :cond_1

    .line 200
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v1, "mmn.mimikkoui.QQ_HAS_BIND"

    .line 201
    invoke-virtual {p1, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 202
    invoke-virtual {p0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_0

    .line 203
    :cond_1
    sget-object v1, Lcom/mimikko/common/network/ErrorCode$Error;->VERSION_DEPRECATED:Lcom/mimikko/common/network/ErrorCode$Error;

    invoke-virtual {v1}, Lcom/mimikko/common/network/ErrorCode$Error;->getCode()I

    move-result v1

    if-ne p1, v1, :cond_2

    .line 204
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v1, "mmn.mimikkoui.VERSION_HAS_DEPRECATED"

    .line 205
    invoke-virtual {p1, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 206
    invoke-virtual {p0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 207
    sget-object p1, Lcom/mimikko/common/network/ErrorCode;->bKe:Lcom/mimikko/common/network/ErrorCode$a;

    if-eqz p1, :cond_2

    .line 208
    sget-object p1, Lcom/mimikko/common/network/ErrorCode;->bKe:Lcom/mimikko/common/network/ErrorCode$a;

    invoke-interface {p1}, Lcom/mimikko/common/network/ErrorCode$a;->XK()Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 210
    new-instance p0, Ldef/bfz$a;

    invoke-direct {p0, p1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string p1, "\u6ce8\u610f"

    .line 211
    invoke-virtual {p0, p1}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object p0

    const-string p1, "\u9601\u4e0b\u5f53\u524d\u7684\u5e94\u7528\u7248\u672c\u592a\u4f4e\u4e86\uff0c\u8d76\u5feb\u53bb\u5347\u7ea7\u5427~"

    .line 212
    invoke-virtual {p0, p1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object p0

    const/high16 p1, 0x1040000

    sget-object v0, Lcom/mimikko/common/network/-$$Lambda$ErrorCode$K-5rD0qFQXh2vTO4fpmAFy8pbCk;->INSTANCE:Lcom/mimikko/common/network/-$$Lambda$ErrorCode$K-5rD0qFQXh2vTO4fpmAFy8pbCk;

    .line 213
    invoke-virtual {p0, p1, v0}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p0

    const p1, 0x104000a

    sget-object v0, Lcom/mimikko/common/network/-$$Lambda$ErrorCode$bZAA-EFyNEEcBb6OsCXSjg3F_dI;->INSTANCE:Lcom/mimikko/common/network/-$$Lambda$ErrorCode$bZAA-EFyNEEcBb6OsCXSjg3F_dI;

    .line 216
    invoke-virtual {p0, p1, v0}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p0

    .line 220
    invoke-virtual {p0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object p0

    .line 221
    invoke-virtual {p0}, Ldef/bfz;->show()V

    return-void

    .line 226
    :cond_2
    :goto_0
    invoke-static {p0, v0}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    :cond_3
    return-void
.end method
