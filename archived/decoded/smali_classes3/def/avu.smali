.class public Ldef/avu;
.super Ljava/lang/Object;
.source "ShowToastUtil.java"


# static fields
.field public static bUH:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dj(Landroid/content/Context;)V
    .locals 6

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 28
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_first:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->first_emui2_tip:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 29
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_second:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->select:I

    sget v4, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->i_mimikkoui_push:I

    sget v5, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->second_emui2_tip:I

    invoke-direct {v1, v2, v3, v4, v5}, Ldef/avg;-><init>(IIII)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 30
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_third:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_default_set_select_back:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 31
    new-instance v1, Ldef/avh;

    invoke-direct {v1, p0}, Ldef/avh;-><init>(Landroid/content/Context;)V

    .line 32
    invoke-virtual {v1, v0}, Ldef/avh;->s(Ljava/util/ArrayList;)V

    .line 33
    new-instance v0, Ldef/avi;

    invoke-virtual {v1}, Ldef/avh;->aaz()Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/avi;-><init>(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v0}, Ldef/avi;->show()V

    return-void
.end method

.method public static dk(Landroid/content/Context;)V
    .locals 4

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 38
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_first:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->first_flyme_click_set_launcher:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 39
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_second:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->second_flyme_click_mimikko_launcher:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_third:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_default_set_select_back:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 41
    new-instance v1, Ldef/avh;

    invoke-direct {v1, p0}, Ldef/avh;-><init>(Landroid/content/Context;)V

    .line 42
    invoke-virtual {v1, v0}, Ldef/avh;->s(Ljava/util/ArrayList;)V

    .line 43
    new-instance v0, Ldef/avi;

    invoke-virtual {v1}, Ldef/avh;->aaz()Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/avi;-><init>(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v0}, Ldef/avi;->show()V

    return-void
.end method

.method public static dl(Landroid/content/Context;)V
    .locals 6

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 48
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_first:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->set_defdsk_nubia_step1:I

    sget v4, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->set_defdsk_nubia_right_three_dot:I

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v4, v5}, Ldef/avg;-><init>(IIII)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 49
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_second:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->set_defdsk_nubia_step2:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 50
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_third:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->set_defdsk_nubia_step3:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 51
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_fourth:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->select:I

    sget v4, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->i_mimikkoui_push:I

    sget v5, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->set_defdsk_nubia_step4:I

    invoke-direct {v1, v2, v3, v4, v5}, Ldef/avg;-><init>(IIII)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_fifth:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->set_defdsk_nubia_step5:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 53
    new-instance v1, Ldef/avh;

    invoke-direct {v1, p0}, Ldef/avh;-><init>(Landroid/content/Context;)V

    .line 54
    invoke-virtual {v1, v0}, Ldef/avh;->s(Ljava/util/ArrayList;)V

    .line 55
    new-instance v0, Ldef/avi;

    invoke-virtual {v1}, Ldef/avh;->aaz()Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/avi;-><init>(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v0}, Ldef/avi;->show()V

    return-void
.end method

.method public static dm(Landroid/content/Context;)V
    .locals 6

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 60
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_first:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->select:I

    sget v4, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->i_mimikkoui_push:I

    sget v5, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->set_defdsk_smartisan_step1:I

    invoke-direct {v1, v2, v3, v4, v5}, Ldef/avg;-><init>(IIII)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 61
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_second:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->set_defdsk_smartisan_step2:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    new-instance v1, Ldef/avh;

    invoke-direct {v1, p0}, Ldef/avh;-><init>(Landroid/content/Context;)V

    .line 63
    invoke-virtual {v1, v0}, Ldef/avh;->s(Ljava/util/ArrayList;)V

    .line 64
    new-instance v0, Ldef/avi;

    invoke-virtual {v1}, Ldef/avh;->aaz()Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/avi;-><init>(Landroid/content/Context;Landroid/view/View;)V

    const/4 p0, 0x0

    const/16 v1, 0x30

    .line 65
    invoke-virtual {v0, v1, p0, p0}, Ldef/avi;->p(III)Ldef/avj;

    .line 66
    invoke-virtual {v0}, Ldef/avi;->show()V

    return-void
.end method

.method public static dn(Landroid/content/Context;)V
    .locals 6

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 71
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_first:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->select:I

    sget v4, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->i_mimikkoui_push:I

    sget v5, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_default_set_select_imimikkoui:I

    invoke-direct {v1, v2, v3, v4, v5}, Ldef/avg;-><init>(IIII)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 72
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_second:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_default_set_select_back:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 73
    new-instance v1, Ldef/avh;

    invoke-direct {v1, p0}, Ldef/avh;-><init>(Landroid/content/Context;)V

    .line 74
    invoke-virtual {v1, v0}, Ldef/avh;->s(Ljava/util/ArrayList;)V

    .line 75
    new-instance v0, Ldef/avi;

    invoke-virtual {v1}, Ldef/avh;->aaz()Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/avi;-><init>(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v0}, Ldef/avi;->show()V

    return-void
.end method

.method public static do(Landroid/content/Context;)V
    .locals 4

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 80
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_first:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->first_xiaolajiao_click_set_launcher:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 81
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_second:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->second_xiaolajiao_click_mimikkoui_launcher:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 82
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_third:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_default_set_select_back:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 83
    new-instance v1, Ldef/avh;

    invoke-direct {v1, p0}, Ldef/avh;-><init>(Landroid/content/Context;)V

    .line 84
    invoke-virtual {v1, v0}, Ldef/avh;->s(Ljava/util/ArrayList;)V

    .line 85
    new-instance v0, Ldef/avi;

    invoke-virtual {v1}, Ldef/avh;->aaz()Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/avi;-><init>(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v0}, Ldef/avi;->show()V

    return-void
.end method

.method public static final dp(Landroid/content/Context;)V
    .locals 4

    const-string v0, "HongLi"

    const-string v1, "in showTopView()"

    .line 89
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Ldef/avu$1;

    invoke-direct {v1, p0}, Ldef/avu$1;-><init>(Landroid/content/Context;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static dq(Landroid/content/Context;)V
    .locals 4

    const-string v0, "HongLi"

    const-string v1, "in showTopView()"

    .line 115
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Ldef/avu$3;

    invoke-direct {v1, p0}, Ldef/avu$3;-><init>(Landroid/content/Context;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static p(Landroid/content/Context;I)V
    .locals 2

    const-string v0, "HongLi"

    const-string v1, "in showTopView()"

    .line 102
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Ldef/avu$2;

    invoke-direct {v1, p0, p1}, Ldef/avu$2;-><init>(Landroid/content/Context;I)V

    const-wide/16 p0, 0x1f4

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
