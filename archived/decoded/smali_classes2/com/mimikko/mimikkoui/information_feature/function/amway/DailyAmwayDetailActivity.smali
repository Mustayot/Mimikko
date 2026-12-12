.class public final Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;
.super Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;
.source "DailyAmwayDetailActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b;,
        Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/information/dailyAmwayDetail"
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0004\u0008\u0007\u0018\u0000 \u001b2\u00020\u0001:\u0002\u001b\u001cB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u000f\u001a\u00020\nH\u0014J\u0006\u0010\u0010\u001a\u00020\u0011J\u0008\u0010\u0012\u001a\u00020\u0011H\u0016J\u0008\u0010\u0013\u001a\u00020\u0011H\u0017J\u0012\u0010\u0014\u001a\u00020\u00112\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u0014J\u0010\u0010\u0017\u001a\u00020\u00112\u0006\u0010\u0018\u001a\u00020\u0019H\u0014J\u0008\u0010\u001a\u001a\u00020\u0011H\u0014R\u001c\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u001a\u0010\t\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000e\u00a8\u0006\u001d"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;",
        "Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;",
        "()V",
        "amwayId",
        "",
        "getAmwayId",
        "()Ljava/lang/String;",
        "setAmwayId",
        "(Ljava/lang/String;)V",
        "hasTask",
        "",
        "getHasTask",
        "()Z",
        "setHasTask",
        "(Z)V",
        "isActionBarOverlay",
        "loadPage",
        "",
        "onBackPressed",
        "onInitView",
        "onNewIntent",
        "intent",
        "Landroid/content/Intent;",
        "progressChanged",
        "newProgress",
        "",
        "refresh",
        "Companion",
        "JsMethod",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "DailyAmwayDetail"
    .annotation build Ldef/cka;
    .end annotation
.end field

.field public static final chT:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$a;


# instance fields
.field private chR:Ljava/lang/String;
    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private chS:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$a;-><init>(Ldef/bzf;)V

    sput-object v0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->chT:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;-><init>()V

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;)V
    .locals 0

    .line 31
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->avt()V

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;Landroid/view/ViewGroup;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->dbN:Landroid/view/ViewGroup;

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation

        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 31
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->iR(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic b(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;)V
    .locals 0

    .line 31
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->awx()V

    return-void
.end method

.method public static final synthetic c(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;)Landroid/view/ViewGroup;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->dbN:Landroid/view/ViewGroup;

    return-object p0
.end method


# virtual methods
.method public abY()V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    .line 47
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 48
    invoke-super {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->abY()V

    const/4 v0, 0x1

    .line 49
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->eP(Z)V

    .line 50
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$h;->ic_btn_history_20dp:I

    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$c;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$c;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;)V

    check-cast v1, Landroid/view/View$OnClickListener;

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->c(ILandroid/view/View$OnClickListener;)V

    .line 54
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v2, "key_amwayid"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->chR:Ljava/lang/String;

    .line 55
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->setTitle(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 56
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->or(I)V

    .line 57
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->ahl()V

    .line 58
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->aW(Ljava/lang/Object;)V

    .line 61
    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Ldef/axz;->x(Landroid/app/Activity;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->chS:Z

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->dbN:Landroid/view/ViewGroup;

    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$d;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$d;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;)V

    check-cast v1, Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method protected agC()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final ahj()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 35
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->chR:Ljava/lang/String;

    return-object v0
.end method

.method public final ahk()Z
    .locals 1

    .line 37
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->chS:Z

    return v0
.end method

.method public final ahl()V
    .locals 4

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->chR:Ljava/lang/String;

    if-eqz v0, :cond_2

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Ldef/bhc;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 73
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->dbN:Landroid/view/ViewGroup;

    const-string v2, "mContent"

    invoke-static {v1, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v2, 0x0

    .line 74
    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    const v1, 0x106000d

    .line 75
    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->or(I)V

    .line 76
    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/d;->chQ:Lcom/mimikko/mimikkoui/information_feature/d;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->chR:Ljava/lang/String;

    if-nez v1, :cond_0

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_0
    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/information_feature/d;->i(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DailyAmwayDetail"

    .line 77
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "url="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->loadUrl(Ljava/lang/String;)V

    goto :goto_0

    .line 73
    :cond_1
    new-instance v0, Lkotlin/an;

    const-string v1, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams"

    invoke-direct {v0, v1}, Lkotlin/an;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    const/4 v0, -0x1

    .line 80
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->oq(I)V

    :goto_0
    return-void
.end method

.method public final dr(Z)V
    .locals 0

    .line 37
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->chS:Z

    return-void
.end method

.method public final gg(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 35
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->chR:Ljava/lang/String;

    return-void
.end method

.method protected kZ(I)V
    .locals 9

    .line 96
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->kZ(I)V

    const/16 v0, 0x64

    if-ne p1, v0, :cond_0

    .line 98
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-wide v1, v3

    .line 99
    invoke-static/range {v1 .. v8}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p1

    .line 101
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->dbN:Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 102
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 103
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->dbN:Landroid/view/ViewGroup;

    const-string v0, "mContent"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setScrollY(I)V

    .line 104
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->dbN:Landroid/view/ViewGroup;

    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$e;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$e;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;)V

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 89
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 92
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->onBackPressed()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 1
    .param p1    # Landroid/content/Intent;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 66
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->onNewIntent(Landroid/content/Intent;)V

    if-eqz p1, :cond_0

    const-string v0, "key_amwayid"

    .line 67
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->chR:Ljava/lang/String;

    .line 68
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->ahl()V

    return-void
.end method

.method protected refresh()V
    .locals 0

    .line 85
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->ahl()V

    return-void
.end method
