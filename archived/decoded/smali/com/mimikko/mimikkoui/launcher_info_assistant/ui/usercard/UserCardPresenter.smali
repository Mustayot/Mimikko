.class Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;
.super Ljava/lang/Object;
.source "UserCardPresenter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter$TimeUpdateReceiver;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "UserCardPresenter"

.field private static final cxw:Ljava/lang/String; = "com.mimikko.mimikkoui.servicepage_service.ServicePageService"

.field private static final cxx:J = 0x3e8L

.field public static final cxy:J = 0x1388L


# instance fields
.field private AJ:Landroid/content/BroadcastReceiver;

.field private context:Landroid/content/Context;

.field private cxA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

.field private cxB:Landroid/widget/ImageView;

.field private cxC:Landroid/widget/TextView;

.field private cxD:Landroid/widget/TextView;

.field private cxE:Landroid/support/v7/widget/RecyclerView;

.field private cxF:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;

.field private cxG:Ljava/util/Calendar;

.field private cxH:I

.field private cxI:Z

.field private cxJ:I

.field private cxK:I

.field private cxL:J

.field private cxM:Ljava/lang/Runnable;

.field private cxN:Ljava/lang/Runnable;

.field private cxz:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 2

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxG:Ljava/util/Calendar;

    .line 64
    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter$TimeUpdateReceiver;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter$TimeUpdateReceiver;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->AJ:Landroid/content/BroadcastReceiver;

    const/4 v0, -0x1

    .line 65
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxH:I

    const/4 v0, 0x0

    .line 66
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxI:Z

    .line 67
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxG:Ljava/util/Calendar;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxJ:I

    .line 68
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxG:Ljava/util/Calendar;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxK:I

    .line 71
    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$0xm3J36BqAIeS16yX4NurRcYGrU;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$0xm3J36BqAIeS16yX4NurRcYGrU;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxM:Ljava/lang/Runnable;

    .line 78
    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$nSLWD7avZKFfwwp60wo4BaDU4Z0;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$nSLWD7avZKFfwwp60wo4BaDU4Z0;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxN:Ljava/lang/Runnable;

    .line 88
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    .line 89
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxz:Landroid/view/ViewGroup;

    .line 90
    new-instance p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;

    invoke-direct {p2, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxF:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;I)I
    .locals 0

    .line 44
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxJ:I

    return p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)Ljava/util/Calendar;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxG:Ljava/util/Calendar;

    return-object p0
.end method

.method private synthetic a(Ljava/util/Map$Entry;)V
    .locals 3

    .line 218
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {v0, v1, v2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->b(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method private synthetic aC(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 199
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/center"

    .line 200
    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string v0, "which_tab"

    const-string v1, "task"

    .line 201
    invoke-virtual {p1, v0, v1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    .line 202
    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic aD(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 191
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/skin/seleted"

    .line 192
    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const v0, 0x8000

    .line 193
    invoke-virtual {p1, v0}, Ldef/att;->jm(I)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    .line 194
    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic aE(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 179
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/launcher_settings/main"

    .line 180
    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const v0, 0x8000

    .line 181
    invoke-virtual {p1, v0}, Ldef/att;->jm(I)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    .line 182
    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic aF(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 168
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result p1

    if-nez p1, :cond_0

    .line 169
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/saveLoginInfo"

    .line 170
    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const v0, 0x8000

    .line 171
    invoke-virtual {p1, v0}, Ldef/att;->jm(I)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    .line 172
    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method private synthetic aG(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 159
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/checkin/sign"

    .line 160
    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const v0, 0x8000

    .line 161
    invoke-virtual {p1, v0}, Ldef/att;->jm(I)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    .line 162
    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic aH(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 142
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result p1

    const v0, 0x8000

    if-eqz p1, :cond_0

    .line 143
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v1, "/store/shopcenter"

    .line 144
    invoke-virtual {p1, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 145
    invoke-virtual {p1, v0}, Ldef/att;->jm(I)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    .line 146
    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    goto :goto_0

    .line 148
    :cond_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v1, "/user/saveLoginInfo"

    .line 149
    invoke-virtual {p1, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 150
    invoke-virtual {p1, v0}, Ldef/att;->jm(I)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    .line 151
    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    :goto_0
    return-void
.end method

.method private synthetic aI(Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 124
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/mimikko/common/utils/e;->cu(Landroid/content/Context;)Z

    move-result p1

    const v0, 0x8000

    if-eqz p1, :cond_0

    .line 125
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v1, "/servant/my"

    .line 126
    invoke-virtual {p1, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 127
    invoke-virtual {p1, v0}, Ldef/att;->jm(I)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    .line 128
    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    goto :goto_0

    .line 130
    :cond_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v1, "/servant/sdcard"

    .line 131
    invoke-virtual {p1, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string v1, "url"

    const-string v2, "/servant/my"

    .line 132
    invoke-virtual {p1, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string v1, "title"

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    sget v3, Ldef/bak$o;->text_title_my_servant:I

    .line 133
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 134
    invoke-virtual {p1, v0}, Ldef/att;->jm(I)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    .line 135
    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    :goto_0
    return-void
.end method

.method private synthetic aJ(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 110
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "/user/center"

    goto :goto_0

    :cond_0
    const-string p1, "/user/saveLoginInfo"

    .line 115
    :goto_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    .line 116
    invoke-virtual {v0, p1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const v0, 0x8000

    .line 117
    invoke-virtual {p1, v0}, Ldef/att;->jm(I)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    .line 118
    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic afE()V
    .locals 2

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    if-eqz v0, :cond_0

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->anN()V

    const-string v0, "UserCardPresenter"

    const-string v1, "goToTimePage"

    .line 74
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private anR()V
    .locals 4

    .line 264
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxF:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxK:I

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->mb(I)Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 268
    :cond_0
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->getType()I

    move-result v1

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxH:I

    if-eq v1, v2, :cond_1

    .line 269
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->getType()I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxH:I

    const/4 v1, 0x1

    .line 270
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxI:Z

    .line 271
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxF:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "UserCardPresenter"

    .line 272
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateGreeting content="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 274
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->setSubTitle(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private anS()V
    .locals 1

    .line 280
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->setTimeContainer()V

    return-void
.end method

.method private synthetic anU()V
    .locals 1

    const/4 v0, 0x1

    .line 330
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->ed(Z)V

    return-void
.end method

.method private synthetic anV()V
    .locals 2

    .line 206
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxG:Ljava/util/Calendar;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxJ:I

    .line 207
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxG:Ljava/util/Calendar;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxK:I

    .line 208
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->anR()V

    return-void
.end method

.method private synthetic anW()V
    .locals 3

    .line 79
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    if-eqz v0, :cond_0

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->anM()V

    const-string v0, "UserCardPresenter"

    const-string v1, "goToWelcomePage"

    .line 81
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxM:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1388

    invoke-static {v0, v1, v2}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxJ:I

    return p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;I)I
    .locals 0

    .line 44
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxK:I

    return p1
.end method

.method private synthetic bC(Landroid/view/View;)V
    .locals 0

    .line 101
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxM:Ljava/lang/Runnable;

    invoke-static {p1}, Ldef/bhp;->G(Ljava/lang/Runnable;)V

    .line 102
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxN:Ljava/lang/Runnable;

    invoke-static {p1}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic bD(Landroid/view/View;)V
    .locals 0

    .line 97
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxN:Ljava/lang/Runnable;

    invoke-static {p1}, Ldef/bhp;->G(Ljava/lang/Runnable;)V

    .line 98
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxM:Ljava/lang/Runnable;

    invoke-static {p1}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return-void
.end method

.method private bd(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 213
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    .line 214
    invoke-static {v0}, Lcom/mimikko/common/utils/AutoAdapter$a;->cp(Landroid/content/Context;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object v0

    .line 215
    invoke-virtual {v0, p1}, Lcom/mimikko/common/utils/AutoAdapter$a;->ag(Ljava/util/List;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p1

    sget v0, Ldef/bak$l;->item_user_title_icon_small:I

    .line 216
    invoke-virtual {p1, v0}, Lcom/mimikko/common/utils/AutoAdapter$a;->jq(I)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p1

    sget v0, Ldef/bak$i;->image:I

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$g4b-jkHO8R5_HdWRenaVQky79gU;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$g4b-jkHO8R5_HdWRenaVQky79gU;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    .line 217
    invoke-virtual {p1, v0, v1}, Lcom/mimikko/common/utils/AutoAdapter$a;->b(ILdef/ij;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxE:Landroid/support/v7/widget/RecyclerView;

    .line 219
    invoke-virtual {p1, v0}, Lcom/mimikko/common/utils/AutoAdapter$a;->a(Landroid/support/v7/widget/RecyclerView;)Lcom/mimikko/common/utils/AutoAdapter$a;

    move-result-object p1

    .line 220
    invoke-virtual {p1}, Lcom/mimikko/common/utils/AutoAdapter$a;->XQ()Lcom/mimikko/common/utils/AutoAdapter;

    return-void
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->anS()V

    return-void
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxK:I

    return p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->anR()V

    return-void
.end method

.method public static synthetic lambda$0sswXQPZp_rgkaj_FSzzE4f3258(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->anV()V

    return-void
.end method

.method public static synthetic lambda$0xm3J36BqAIeS16yX4NurRcYGrU(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->afE()V

    return-void
.end method

.method public static synthetic lambda$3WeR-JeQM23dVtMPbZwds9f4Pew(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aD(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$9SY8ikehMMnwKL3IQGa86kRXAFc(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aF(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$DjkMH1aEBWXU1duTaiLcwjhkpCU(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aE(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$FjpwzC8UyCiYJMK9691m-fvnn5E(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->anU()V

    return-void
.end method

.method public static synthetic lambda$O2XOZdezNDT-UMgaaqNG-MJvc40(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aH(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$PA0nyngsTFJisZLpSxOCk02G12w(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aG(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$_33KCCPi0e_Vl_oMXSqU9B8dWUY(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->bC(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$_MZlGR1ztVYeew_7Bpq9d78aRdc(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aC(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$g4b-jkHO8R5_HdWRenaVQky79gU(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;Ljava/util/Map$Entry;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->a(Ljava/util/Map$Entry;)V

    return-void
.end method

.method public static synthetic lambda$nSLWD7avZKFfwwp60wo4BaDU4Z0(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->anW()V

    return-void
.end method

.method public static synthetic lambda$oZOiHwqnhUi8V-rZFIK9liAVTLg(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->bD(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$u8uYCCGI4MVPujWn0wDuNmkQXOU(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aI(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$ykioLXYLt4CLy-H6pT2eGy0UtEc(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aJ(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected aX(Landroid/view/View;)Lio/reactivex/Observable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 318
    invoke-static {p1}, Ldef/ahz;->af(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1f4

    .line 319
    invoke-virtual {p1, v1, v2, v0}, Lio/reactivex/Observable;->throttleFirst(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object p1

    .line 320
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 321
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public ajF()V
    .locals 7

    const-string v0, "UserCardPresenter"

    const-string v1, "attachedToWindow"

    .line 284
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 285
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    .line 286
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.TIME_TICK"

    .line 287
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    .line 288
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.TIME_SET"

    .line 289
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 290
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->AJ:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 291
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxL:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    if-eqz v0, :cond_1

    .line 293
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxL:J

    sub-long/2addr v0, v4

    .line 294
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->anO()Z

    move-result v4

    if-nez v4, :cond_0

    .line 295
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxM:Ljava/lang/Runnable;

    const-wide/16 v5, 0x1388

    sub-long/2addr v5, v0

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {v4, v0, v1}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    goto :goto_0

    :cond_0
    const-string v0, "UserCardPresenter"

    const-string v1, "resetScale"

    .line 297
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->anP()V

    :cond_1
    :goto_0
    return-void
.end method

.method public anT()V
    .locals 3

    const-string v0, "UserCardPresenter"

    const-string v1, "detachFromWindow"

    .line 304
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxL:J

    .line 307
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->AJ:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "UserCardPresenter"

    const-string v2, "detachFromWindow: "

    .line 309
    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 311
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxN:Ljava/lang/Runnable;

    invoke-static {v0}, Ldef/bhp;->G(Ljava/lang/Runnable;)V

    .line 312
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxM:Ljava/lang/Runnable;

    invoke-static {v0}, Ldef/bhp;->G(Ljava/lang/Runnable;)V

    .line 313
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    return-void
.end method

.method public ed(Z)V
    .locals 8

    .line 224
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 228
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 232
    :cond_1
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v0

    .line 233
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxz:Landroid/view/ViewGroup;

    sget v2, Ldef/bak$i;->guide_task:I

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    const/4 v3, 0x0

    goto :goto_0

    :cond_2
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    if-eqz v0, :cond_4

    .line 235
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxE:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->setVisibility(I)V

    .line 237
    invoke-static {}, Ldef/bjw;->getTitleList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->bd(Ljava/util/List;)V

    .line 239
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxD:Landroid/widget/TextView;

    invoke-static {}, Ldef/bjw;->getUserName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 241
    invoke-static {}, Ldef/bjw;->avA()Ljava/lang/String;

    move-result-object v4

    .line 242
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 243
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxB:Landroid/widget/ImageView;

    sget v6, Ldef/bak$h;->avatar:I

    sget v7, Ldef/bak$h;->avatar:I

    invoke-virtual/range {v2 .. v7}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->c(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;II)V

    goto :goto_1

    .line 245
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxB:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    sget v2, Ldef/bak$h;->avatar:I

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_1
    if-eqz p1, :cond_5

    .line 249
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxN:Ljava/lang/Runnable;

    const-wide/16 v0, 0x3e8

    invoke-static {p1, v0, v1}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    goto :goto_2

    .line 252
    :cond_4
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxD:Landroid/widget/TextView;

    sget v0, Ldef/bak$o;->app_login:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 253
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxE:Landroid/support/v7/widget/RecyclerView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setVisibility(I)V

    .line 254
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxB:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    sget v1, Ldef/bak$h;->avatar:I

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public ee(Z)V
    .locals 1
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30001
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 330
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxz:Landroid/view/ViewGroup;

    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$FjpwzC8UyCiYJMK9691m-fvnn5E;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$FjpwzC8UyCiYJMK9691m-fvnn5E;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public ef(Z)V
    .locals 0
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30006
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 376
    invoke-static {}, Ldef/bjw;->getTitleList()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 378
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->bd(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public gL(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30012
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    const-string v0, "com.mimikko.mimikkoui.servicepage_service.ServicePageService"

    .line 339
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 340
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxI:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 341
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxI:Z

    .line 342
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxM:Ljava/lang/Runnable;

    invoke-static {p1}, Ldef/bhp;->G(Ljava/lang/Runnable;)V

    .line 343
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxN:Ljava/lang/Runnable;

    invoke-static {p1}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public gM(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30003
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 354
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 355
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxB:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, p1, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    :cond_0
    return-void
.end method

.method public gN(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30005
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 365
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 366
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxD:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public init()V
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxz:Landroid/view/ViewGroup;

    sget v1, Ldef/bak$i;->top_title:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    .line 96
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$oZOiHwqnhUi8V-rZFIK9liAVTLg;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$oZOiHwqnhUi8V-rZFIK9liAVTLg;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->setWelcomeClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxA:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$_33KCCPi0e_Vl_oMXSqU9B8dWUY;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$_33KCCPi0e_Vl_oMXSqU9B8dWUY;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->setTimeClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxz:Landroid/view/ViewGroup;

    sget v1, Ldef/bak$i;->avatar:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxB:Landroid/widget/ImageView;

    .line 106
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxB:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$ykioLXYLt4CLy-H6pT2eGy0UtEc;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$ykioLXYLt4CLy-H6pT2eGy0UtEc;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    .line 107
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 121
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxz:Landroid/view/ViewGroup;

    sget v1, Ldef/bak$i;->my_assistant:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$u8uYCCGI4MVPujWn0wDuNmkQXOU;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$u8uYCCGI4MVPujWn0wDuNmkQXOU;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    .line 122
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 140
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxz:Landroid/view/ViewGroup;

    sget v1, Ldef/bak$i;->shop:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$O2XOZdezNDT-UMgaaqNG-MJvc40;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$O2XOZdezNDT-UMgaaqNG-MJvc40;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    .line 141
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 156
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxz:Landroid/view/ViewGroup;

    sget v1, Ldef/bak$i;->notice_sign:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$PA0nyngsTFJisZLpSxOCk02G12w;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$PA0nyngsTFJisZLpSxOCk02G12w;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    .line 157
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxz:Landroid/view/ViewGroup;

    sget v1, Ldef/bak$i;->user_id:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxD:Landroid/widget/TextView;

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxD:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$9SY8ikehMMnwKL3IQGa86kRXAFc;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$9SY8ikehMMnwKL3IQGa86kRXAFc;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    .line 167
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 176
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxz:Landroid/view/ViewGroup;

    sget v1, Ldef/bak$i;->desktop_setting:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxC:Landroid/widget/TextView;

    .line 177
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxC:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$DjkMH1aEBWXU1duTaiLcwjhkpCU;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$DjkMH1aEBWXU1duTaiLcwjhkpCU;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    .line 178
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 185
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxz:Landroid/view/ViewGroup;

    sget v1, Ldef/bak$i;->user_title:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxE:Landroid/support/v7/widget/RecyclerView;

    .line 186
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxE:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->context:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v3}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 189
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxz:Landroid/view/ViewGroup;

    sget v1, Ldef/bak$i;->custom_skin:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$3WeR-JeQM23dVtMPbZwds9f4Pew;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$3WeR-JeQM23dVtMPbZwds9f4Pew;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    .line 190
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 197
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxz:Landroid/view/ViewGroup;

    sget v1, Ldef/bak$i;->guide_task:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$_MZlGR1ztVYeew_7Bpq9d78aRdc;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$_MZlGR1ztVYeew_7Bpq9d78aRdc;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    .line 198
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 205
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->cxF:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$0sswXQPZp_rgkaj_FSzzE4f3258;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$UserCardPresenter$0sswXQPZp_rgkaj_FSzzE4f3258;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->B(Ljava/lang/Runnable;)V

    return-void
.end method
