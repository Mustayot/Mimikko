.class Lcom/mimikko/mimikkoui/analytics/bugly/a$1;
.super Ljava/lang/Object;
.source "BuglyUtil.java"

# interfaces
.implements Lcom/tencent/bugly/beta/ui/UILifecycleListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/analytics/bugly/a;->d(Landroid/content/Context;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/tencent/bugly/beta/ui/UILifecycleListener<",
        "Lcom/tencent/bugly/beta/UpgradeInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/analytics/bugly/a;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$1;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Landroid/view/View;Lcom/tencent/bugly/beta/UpgradeInfo;)V
    .locals 0

    const-string p1, "BuglyUtil"

    const-string p2, "onCreate"

    .line 171
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Landroid/content/Context;Landroid/view/View;Lcom/tencent/bugly/beta/UpgradeInfo;)V
    .locals 0

    const-string p1, "BuglyUtil"

    const-string p2, "onStart"

    .line 176
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public c(Landroid/content/Context;Landroid/view/View;Lcom/tencent/bugly/beta/UpgradeInfo;)V
    .locals 0

    const-string p1, "BuglyUtil"

    const-string p2, "onResume"

    .line 181
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public d(Landroid/content/Context;Landroid/view/View;Lcom/tencent/bugly/beta/UpgradeInfo;)V
    .locals 0

    const-string p1, "BuglyUtil"

    const-string p2, "onPause"

    .line 186
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public e(Landroid/content/Context;Landroid/view/View;Lcom/tencent/bugly/beta/UpgradeInfo;)V
    .locals 0

    const-string p1, "BuglyUtil"

    const-string p2, "onStop"

    .line 191
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public f(Landroid/content/Context;Landroid/view/View;Lcom/tencent/bugly/beta/UpgradeInfo;)V
    .locals 0

    const-string p1, "BuglyUtil"

    const-string p2, "onDestroy"

    .line 196
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic onCreate(Landroid/content/Context;Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    .line 168
    check-cast p3, Lcom/tencent/bugly/beta/UpgradeInfo;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/analytics/bugly/a$1;->a(Landroid/content/Context;Landroid/view/View;Lcom/tencent/bugly/beta/UpgradeInfo;)V

    return-void
.end method

.method public synthetic onDestroy(Landroid/content/Context;Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    .line 168
    check-cast p3, Lcom/tencent/bugly/beta/UpgradeInfo;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/analytics/bugly/a$1;->f(Landroid/content/Context;Landroid/view/View;Lcom/tencent/bugly/beta/UpgradeInfo;)V

    return-void
.end method

.method public synthetic onPause(Landroid/content/Context;Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    .line 168
    check-cast p3, Lcom/tencent/bugly/beta/UpgradeInfo;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/analytics/bugly/a$1;->d(Landroid/content/Context;Landroid/view/View;Lcom/tencent/bugly/beta/UpgradeInfo;)V

    return-void
.end method

.method public synthetic onResume(Landroid/content/Context;Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    .line 168
    check-cast p3, Lcom/tencent/bugly/beta/UpgradeInfo;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/analytics/bugly/a$1;->c(Landroid/content/Context;Landroid/view/View;Lcom/tencent/bugly/beta/UpgradeInfo;)V

    return-void
.end method

.method public synthetic onStart(Landroid/content/Context;Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    .line 168
    check-cast p3, Lcom/tencent/bugly/beta/UpgradeInfo;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/analytics/bugly/a$1;->b(Landroid/content/Context;Landroid/view/View;Lcom/tencent/bugly/beta/UpgradeInfo;)V

    return-void
.end method

.method public synthetic onStop(Landroid/content/Context;Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    .line 168
    check-cast p3, Lcom/tencent/bugly/beta/UpgradeInfo;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/analytics/bugly/a$1;->e(Landroid/content/Context;Landroid/view/View;Lcom/tencent/bugly/beta/UpgradeInfo;)V

    return-void
.end method
