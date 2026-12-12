.class public Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "AppHiderActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/apphider/main"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AppHiderActivity"


# instance fields
.field private cno:Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;

.field private cnp:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    return-void
.end method

.method private static synthetic a(Landroid/content/Context;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 1

    const-string v0, "com.yanzhenjie.recyclerview.swipe.SwipeMenuRecyclerView"

    .line 63
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 64
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/SkinSwipeMenuRecyclerView;

    const/4 v0, 0x0

    invoke-direct {p1, p0, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/SkinSwipeMenuRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-object p1

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic a(Lcom/yanzhenjie/recyclerview/swipe/SwipeMenu;Lcom/yanzhenjie/recyclerview/swipe/SwipeMenu;I)V
    .locals 0

    .line 83
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->ajQ()Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;

    move-result-object p1

    .line 84
    invoke-virtual {p2, p1}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenu;->addMenuItem(Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;)V

    return-void
.end method

.method private synthetic a(Ljava/util/List;Landroid/view/View;I)V
    .locals 0

    if-ltz p3, :cond_1

    .line 101
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-lt p3, p2, :cond_0

    goto :goto_0

    .line 104
    :cond_0
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;

    .line 105
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->b(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private synthetic a(Ljava/util/List;Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuBridge;)V
    .locals 1

    .line 109
    invoke-virtual {p2}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuBridge;->closeMenu()V

    .line 110
    invoke-virtual {p2}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuBridge;->getAdapterPosition()I

    move-result p2

    if-ltz p2, :cond_1

    .line 112
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lt p2, v0, :cond_0

    goto :goto_0

    .line 115
    :cond_0
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;

    .line 116
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->cnp:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;

    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->remove(I)V

    .line 117
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object p2

    .line 118
    invoke-virtual {p2}, Lcom/android/launcher3/ad;->kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private ajQ()Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;
    .locals 3

    .line 164
    new-instance v0, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;

    invoke-direct {v0, p0}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;-><init>(Landroid/content/Context;)V

    const v1, -0xbbbc

    .line 165
    invoke-virtual {v0, v1}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;->setBackgroundColor(I)Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;

    .line 166
    sget v1, Lcom/android/launcher3/ba$q;->app_hider_app_delete:I

    invoke-virtual {v0, v1}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;->setText(I)Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;

    const/16 v1, 0xd

    .line 167
    invoke-virtual {v0, v1}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;->setTextSize(I)Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;

    const/4 v1, -0x1

    .line 168
    invoke-virtual {v0, v1}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;->setTextColor(I)Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;

    .line 169
    invoke-virtual {v0, v1}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;->setHeight(I)Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;

    .line 170
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$g;->app_hider_slide_menu_width:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;->setWidth(I)Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItem;

    return-object v0
.end method

.method private b(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V
    .locals 5

    if-eqz p1, :cond_2

    .line 136
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 140
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.LAUNCHER"

    .line 141
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 142
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10200000

    .line 143
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 145
    :try_start_0
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 146
    invoke-static {p0}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v1

    .line 147
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v0}, Landroid/content/Intent;->getSourceBounds()Landroid/graphics/Rect;

    move-result-object v0

    const/4 v4, 0x0

    .line 146
    invoke-virtual {v1, v2, v3, v0, v4}, Lcom/android/launcher3/compat/i;->a(Landroid/content/ComponentName;Landroid/os/UserHandle;Landroid/graphics/Rect;Landroid/os/Bundle;)V

    goto :goto_0

    .line 149
    :cond_1
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->startActivity(Landroid/content/Intent;)V

    .line 151
    :goto_0
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->gq(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 153
    :catch_0
    sget p1, Lcom/android/launcher3/ba$q;->activity_not_found:I

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_1
    return-void

    :cond_2
    :goto_2
    const-string v0, "AppHiderActivity"

    .line 137
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startActivitySafely appInfo="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic bn(Landroid/view/View;)V
    .locals 2

    .line 88
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const/16 v0, 0x8

    .line 89
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const v1, 0x30011

    .line 88
    invoke-virtual {p1, v1, v0}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 90
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const v1, 0x30014

    invoke-virtual {p1, v1, v0}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 91
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->finish()V

    return-void
.end method

.method public static synthetic lambda$53SkyMFqOKEapAoPut67FnyLX9c(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;Lcom/yanzhenjie/recyclerview/swipe/SwipeMenu;Lcom/yanzhenjie/recyclerview/swipe/SwipeMenu;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->a(Lcom/yanzhenjie/recyclerview/swipe/SwipeMenu;Lcom/yanzhenjie/recyclerview/swipe/SwipeMenu;I)V

    return-void
.end method

.method public static synthetic lambda$99QyQVgzVO6Y_XU5sss9_sskPuo(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;Ljava/util/List;Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuBridge;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->a(Ljava/util/List;Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuBridge;)V

    return-void
.end method

.method public static synthetic lambda$gOTXwp__3ffoX1WX47nvzUOYGck(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;Ljava/util/List;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->a(Ljava/util/List;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$lmzUr0OSYhosFrlENad6ZOhv-rM(Landroid/content/Context;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->a(Landroid/content/Context;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$rx_PkdAO2SMoKpItG_K4M3mSwDM(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->bn(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 2

    const/4 v0, 0x1

    .line 73
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->eP(Z)V

    .line 74
    sget v1, Lcom/android/launcher3/ba$j;->list:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->kf(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->cno:Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;

    .line 75
    new-instance v1, Landroid/support/v7/widget/DividerItemDecoration;

    invoke-direct {v1, p0, v0}, Landroid/support/v7/widget/DividerItemDecoration;-><init>(Landroid/content/Context;I)V

    .line 76
    sget v0, Lcom/android/launcher3/ba$h;->preference_divider:I

    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 78
    invoke-virtual {v1, v0}, Landroid/support/v7/widget/DividerItemDecoration;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->cno:Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;

    invoke-virtual {v0, v1}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 82
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->cno:Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$AppHiderActivity$53SkyMFqOKEapAoPut67FnyLX9c;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$AppHiderActivity$53SkyMFqOKEapAoPut67FnyLX9c;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;)V

    invoke-virtual {v0, v1}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;->setSwipeMenuCreator(Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuCreator;)V

    .line 87
    sget v0, Lcom/android/launcher3/ba$h;->ic_add_white_20dp:I

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$AppHiderActivity$rx_PkdAO2SMoKpItG_K4M3mSwDM;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$AppHiderActivity$rx_PkdAO2SMoKpItG_K4M3mSwDM;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->c(ILandroid/view/View$OnClickListener;)V

    return-void
.end method

.method public aca()V
    .locals 3

    .line 97
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v0

    .line 98
    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->alw()Lcom/mimikko/mimikkoui/launcher3/customization/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/b;->aiA()Ljava/util/List;

    move-result-object v0

    .line 100
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->cno:Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;

    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$AppHiderActivity$gOTXwp__3ffoX1WX47nvzUOYGck;

    invoke-direct {v2, p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$AppHiderActivity$gOTXwp__3ffoX1WX47nvzUOYGck;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;->setSwipeItemClickListener(Lcom/yanzhenjie/recyclerview/swipe/SwipeItemClickListener;)V

    .line 108
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->cno:Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;

    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$AppHiderActivity$99QyQVgzVO6Y_XU5sss9_sskPuo;

    invoke-direct {v2, p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$AppHiderActivity$99QyQVgzVO6Y_XU5sss9_sskPuo;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;->setSwipeMenuItemClickListener(Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuItemClickListener;)V

    .line 121
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->cno:Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;

    invoke-virtual {v1}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;->getItemAnimator()Landroid/support/v7/widget/RecyclerView$ItemAnimator;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/SimpleItemAnimator;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/support/v7/widget/SimpleItemAnimator;->setSupportsChangeAnimations(Z)V

    .line 131
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;

    invoke-direct {v1, p0, p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;Landroid/content/Context;Ljava/util/List;)V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->cnp:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;

    .line 132
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->cno:Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->cnp:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;

    invoke-virtual {v0, v1}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method public acf()V
    .locals 0

    return-void
.end method

.method protected ajP()V
    .locals 2

    .line 55
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avi()Lskin/support/app/e;

    move-result-object v0

    check-cast v0, Ldef/biy;

    if-nez v0, :cond_0

    return-void

    .line 61
    :cond_0
    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$AppHiderActivity$lmzUr0OSYhosFrlENad6ZOhv-rM;->INSTANCE:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$AppHiderActivity$lmzUr0OSYhosFrlENad6ZOhv-rM;

    invoke-virtual {v0, v1}, Ldef/biy;->a(Ldef/biy$a;)V

    return-void
.end method

.method public az(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;)V"
        }
    .end annotation

    .line 175
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;->cnp:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->setNewData(Ljava/util/List;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 44
    sget v0, Lcom/android/launcher3/ba$m;->activity_app_hider:I

    return v0
.end method

.method public gq(Ljava/lang/String;)V
    .locals 1

    .line 179
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->isAppSilent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 180
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->Q(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected o(IIII)V
    .locals 0

    return-void
.end method
