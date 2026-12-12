.class public Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;
.source "PhotoBrowserActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "PhotoBrowserActivity"

.field public static final dnk:Ljava/lang/String; = "photo_url"


# instance fields
.field private dnl:Lcom/github/chrisbanes/photoview/PhotoView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;)Lcom/github/chrisbanes/photoview/PhotoView;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->dnl:Lcom/github/chrisbanes/photoview/PhotoView;

    return-object p0
.end method

.method private synthetic b(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    const-string p1, "PhotoBrowserActivity"

    const-string p2, "onFling"

    .line 66
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->finish()V

    const/4 p1, 0x0

    return p1
.end method

.method private synthetic h(Landroid/widget/ImageView;)V
    .locals 1

    const-string p1, "PhotoBrowserActivity"

    const-string v0, "onOutsidePhotoTap "

    .line 62
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->finish()V

    return-void
.end method

.method public static synthetic lambda$NSRQNJOxc4sCpTK7WsODJway8yU(Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->b(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$vN4RS-6sHJPrEyy0OvnpmbnSFzc(Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;Landroid/widget/ImageView;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->h(Landroid/widget/ImageView;)V

    return-void
.end method


# virtual methods
.method protected abX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected anw()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public finish()V
    .locals 2

    .line 123
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->finish()V

    .line 124
    sget v0, Lcom/mimikko/user/b$a;->photo_browser_close_exit:I

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->overridePendingTransition(II)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 42
    sget v0, Lcom/mimikko/user/b$l;->activity_photo_browser:I

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 53
    invoke-static {p0}, Ldef/bhm;->ad(Landroid/app/Activity;)V

    .line 54
    invoke-static {p0}, Ldef/bhm;->ac(Landroid/app/Activity;)V

    .line 55
    sget v0, Lcom/mimikko/user/b$a;->photo_browser_open_enter:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->overridePendingTransition(II)V

    .line 56
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 58
    sget p1, Lcom/mimikko/user/b$i;->photo_view:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/github/chrisbanes/photoview/PhotoView;

    iput-object p1, p0, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->dnl:Lcom/github/chrisbanes/photoview/PhotoView;

    .line 59
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->dnl:Lcom/github/chrisbanes/photoview/PhotoView;

    const v0, 0x3f19999a    # 0.6f

    invoke-virtual {p1, v0}, Lcom/github/chrisbanes/photoview/PhotoView;->setMinimumScale(F)V

    .line 60
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->dnl:Lcom/github/chrisbanes/photoview/PhotoView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/github/chrisbanes/photoview/PhotoView;->setZoomable(Z)V

    .line 61
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->dnl:Lcom/github/chrisbanes/photoview/PhotoView;

    new-instance v2, Lcom/mimikko/user/function/feedback/-$$Lambda$PhotoBrowserActivity$vN4RS-6sHJPrEyy0OvnpmbnSFzc;

    invoke-direct {v2, p0}, Lcom/mimikko/user/function/feedback/-$$Lambda$PhotoBrowserActivity$vN4RS-6sHJPrEyy0OvnpmbnSFzc;-><init>(Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;)V

    invoke-virtual {p1, v2}, Lcom/github/chrisbanes/photoview/PhotoView;->setOnOutsidePhotoTapListener(Lcom/github/chrisbanes/photoview/f;)V

    .line 65
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->dnl:Lcom/github/chrisbanes/photoview/PhotoView;

    new-instance v2, Lcom/mimikko/user/function/feedback/-$$Lambda$PhotoBrowserActivity$NSRQNJOxc4sCpTK7WsODJway8yU;

    invoke-direct {v2, p0}, Lcom/mimikko/user/function/feedback/-$$Lambda$PhotoBrowserActivity$NSRQNJOxc4sCpTK7WsODJway8yU;-><init>(Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;)V

    invoke-virtual {p1, v2}, Lcom/github/chrisbanes/photoview/PhotoView;->setOnSingleFlingListener(Lcom/github/chrisbanes/photoview/i;)V

    .line 70
    sget p1, Lcom/mimikko/user/b$i;->progress_bar:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    .line 72
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "photo_url"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 73
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 74
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->finish()V

    return-void

    :cond_0
    const-string v3, "PhotoBrowserActivity"

    .line 77
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onCreate: url = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 79
    invoke-static {p0}, Lcom/bumptech/glide/d;->a(Landroid/support/v4/app/FragmentActivity;)Lcom/bumptech/glide/l;

    move-result-object v1

    .line 80
    invoke-virtual {v1, v2}, Lcom/bumptech/glide/l;->aP(Ljava/lang/String;)Lcom/bumptech/glide/k;

    move-result-object v1

    new-instance v2, Lcom/bumptech/glide/request/g;

    invoke-direct {v2}, Lcom/bumptech/glide/request/g;-><init>()V

    .line 81
    invoke-virtual {v2, v0}, Lcom/bumptech/glide/request/g;->bn(Z)Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity$1;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity$1;-><init>(Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;Landroid/widget/ProgressBar;)V

    .line 82
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/k;->b(Ldef/qw;)Ldef/qw;

    return-void
.end method
