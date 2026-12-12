.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/c;
.super Ljava/lang/Object;
.source "ServiceEntryTaskUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ServiceEntryTaskUtils"

.field public static final cwP:[Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final cwQ:[Lcom/mimikko/mimikkoui/task/TaskType;

.field private static final cwR:Lcom/mimikko/mimikkoui/task/TaskType;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/4 v0, 0x4

    .line 38
    new-array v1, v0, [Lcom/mimikko/mimikkoui/task/TaskType;

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->CHECK_IN:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->MY_SERVANT:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->STORE:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v5, 0x2

    aput-object v2, v1, v5

    sget-object v2, Lcom/mimikko/mimikkoui/task/TaskType;->CUSTOM_SKIN:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v6, 0x3

    aput-object v2, v1, v6

    sput-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/c;->cwP:[Lcom/mimikko/mimikkoui/task/TaskType;

    .line 40
    new-array v0, v0, [Lcom/mimikko/mimikkoui/task/TaskType;

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->SCHEDULE:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->BANGUMI:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->WALLPAPER:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->NEWS:Lcom/mimikko/mimikkoui/task/TaskType;

    aput-object v1, v0, v6

    sput-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/c;->cwQ:[Lcom/mimikko/mimikkoui/task/TaskType;

    .line 43
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->AMWAY_DAILY:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/c;->cwR:Lcom/mimikko/mimikkoui/task/TaskType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskType;Landroid/view/View;)Z
    .locals 6
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/TaskType;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 149
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return v2

    .line 152
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    const-string v3, "ServiceEntryTaskUtils"

    .line 153
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "checkMainCardEntry "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_1

    return v2

    .line 157
    :cond_1
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/c;->b(Lcom/mimikko/mimikkoui/task/TaskType;)[I

    move-result-object p1

    .line 158
    aget v3, p1, v2

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 159
    invoke-static {p2}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-nez v3, :cond_2

    return v2

    .line 163
    :cond_2
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 164
    invoke-virtual {p2, v4}, Landroid/widget/TextView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 166
    new-instance p2, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {p2, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 167
    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    const/4 v0, 0x5

    iget v5, v4, Landroid/graphics/Rect;->left:I

    iget v4, v4, Landroid/graphics/Rect;->top:I

    .line 168
    invoke-virtual {p2, v3, v0, v5, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    sget v0, Ldef/bak$h;->guide_imge_click:I

    const/high16 v3, 0x40800000    # 4.0f

    .line 170
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    neg-int v3, v3

    const/16 v4, 0x4080

    .line 169
    invoke-virtual {p2, v0, v4, v2, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    aget p1, p1, v1

    const/high16 v0, 0x41a00000    # 20.0f

    .line 172
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    .line 171
    invoke-virtual {p2, p1, v4, v2, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    check-cast p0, Landroid/app/Activity;

    .line 173
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    return v1
.end method

.method private static a(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskType;Landroid/view/ViewGroup;)Z
    .locals 4

    .line 68
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p2, p1, v0}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 70
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return v1

    .line 74
    :cond_0
    new-instance v2, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 75
    invoke-virtual {v2, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Ldef/bak$h;->guide_imge_click:I

    const/16 v2, 0x30

    .line 76
    invoke-virtual {p1, v0, v2, v1, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->q(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Ldef/bak$o;->guide_tip_amway_01:I

    const/16 v2, 0x90

    const/high16 v3, 0x41a00000    # 20.0f

    .line 78
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 77
    invoke-virtual {p1, v0, v2, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    check-cast p0, Landroid/app/Activity;

    .line 79
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_1
    return p2
.end method

.method private static synthetic a([ILjava/util/Iterator;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)Z
    .locals 0

    .line 97
    iget p1, p2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->subType:I

    const/4 p2, 0x0

    aget p0, p0, p2

    if-ne p1, p0, :cond_0

    const/4 p2, 0x1

    :cond_0
    return p2
.end method

.method private static a(Lcom/mimikko/mimikkoui/task/TaskType;)[I
    .locals 4
    .param p0    # Lcom/mimikko/mimikkoui/task/TaskType;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 134
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->SCHEDULE:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ne p0, v0, :cond_0

    .line 135
    new-array p0, v3, [I

    const/4 v0, 0x3

    aput v0, p0, v2

    sget v0, Ldef/bak$o;->guide_tip_schedule_01:I

    aput v0, p0, v1

    return-object p0

    .line 136
    :cond_0
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->BANGUMI:Lcom/mimikko/mimikkoui/task/TaskType;

    if-ne p0, v0, :cond_1

    .line 137
    new-array p0, v3, [I

    aput v3, p0, v2

    sget v0, Ldef/bak$o;->guide_tip_bangumi_01:I

    aput v0, p0, v1

    return-object p0

    .line 138
    :cond_1
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->WALLPAPER:Lcom/mimikko/mimikkoui/task/TaskType;

    if-ne p0, v0, :cond_2

    .line 139
    new-array p0, v3, [I

    aput v1, p0, v2

    sget v0, Ldef/bak$o;->guide_tip_wallpaper_01:I

    aput v0, p0, v1

    return-object p0

    .line 140
    :cond_2
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->NEWS:Lcom/mimikko/mimikkoui/task/TaskType;

    if-ne p0, v0, :cond_3

    .line 141
    new-array p0, v3, [I

    aput v2, p0, v2

    sget v0, Ldef/bak$o;->guide_tip_news_01:I

    aput v0, p0, v1

    return-object p0

    .line 143
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getQuickEntryResIds, task="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static b(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskType;Landroid/view/ViewGroup;)Z
    .locals 8
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/TaskType;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 86
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 87
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    const-string v3, "ServiceEntryTaskUtils"

    .line 88
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "checkQuickEntryGuide "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_0

    return v2

    .line 92
    :cond_0
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/c;->a(Lcom/mimikko/mimikkoui/task/TaskType;)[I

    move-result-object v3

    .line 93
    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->eL(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;

    move-result-object v4

    const/4 v5, 0x2

    .line 94
    invoke-virtual {v4, v5}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->lY(I)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;

    move-result-object v4

    .line 95
    invoke-interface {v4, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;->eg(Landroid/content/Context;)Ljava/util/List;

    move-result-object v4

    .line 97
    new-instance v6, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/-$$Lambda$c$7wcxYnmJ7tlRGI4Ly3qcoGVzUpc;

    invoke-direct {v6, v3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/-$$Lambda$c$7wcxYnmJ7tlRGI4Ly3qcoGVzUpc;-><init>([I)V

    invoke-static {v4, v6}, Ldef/bgz;->a(Ljava/lang/Iterable;Ldef/bgz$a;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    if-eqz v4, :cond_1

    .line 103
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v6, Ldef/bak$l;->item_service_card_quick_menu:I

    invoke-virtual {p1, v6, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 104
    sget v6, Ldef/bak$i;->icon_title:I

    invoke-virtual {p1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 105
    iget-object v7, v4, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->title:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    iget v4, v4, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->iconResId:I

    invoke-static {p0, v4}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    const/4 v7, 0x0

    invoke-virtual {v6, v4, v7, v7, v7}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 108
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v4

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v6

    sub-int/2addr v4, v6

    .line 109
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result p2

    sub-int/2addr v4, p2

    const/high16 p2, 0x40c00000    # 6.0f

    invoke-static {p0, p2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p2

    sub-int/2addr v4, p2

    div-int/2addr v4, v5

    .line 110
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/high16 v5, 0x40000000    # 2.0f

    .line 112
    invoke-static {v4, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 113
    invoke-static {p2, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 112
    invoke-virtual {p1, v4, p2}, Landroid/view/View;->measure(II)V

    .line 114
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    invoke-virtual {p1, v2, v2, p2, v4}, Landroid/view/View;->layout(IIII)V

    .line 115
    invoke-static {p1}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 117
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    mul-int/lit8 p1, p1, 0x3

    div-int/lit8 p1, p1, 0x5

    neg-int v4, p1

    .line 120
    new-instance v5, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v5, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 121
    invoke-virtual {v5, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/16 v5, 0x30

    .line 122
    invoke-virtual {v0, p2, v5, v2, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    sget v0, Ldef/bak$h;->guide_imge_click:I

    const/16 v5, 0x1200

    .line 123
    invoke-virtual {p2, v0, v5, v4, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    aget p2, v3, v1

    const/16 v0, 0x90

    const/high16 v3, 0x41a00000    # 20.0f

    .line 125
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 124
    invoke-virtual {p1, p2, v0, v2, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    check-cast p0, Landroid/app/Activity;

    .line 126
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    return v1

    .line 99
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "checkQuickEntryTaskGuide can not found task\'model task="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    return v2
.end method

.method private static b(Lcom/mimikko/mimikkoui/task/TaskType;)[I
    .locals 4
    .param p0    # Lcom/mimikko/mimikkoui/task/TaskType;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 185
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->CHECK_IN:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ne p0, v0, :cond_0

    .line 186
    new-array p0, v3, [I

    sget v0, Ldef/bak$i;->notice_sign:I

    aput v0, p0, v2

    sget v0, Ldef/bak$o;->guide_tip_check_in_01:I

    aput v0, p0, v1

    return-object p0

    .line 187
    :cond_0
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->MY_SERVANT:Lcom/mimikko/mimikkoui/task/TaskType;

    if-ne p0, v0, :cond_1

    .line 188
    new-array p0, v3, [I

    sget v0, Ldef/bak$i;->my_assistant:I

    aput v0, p0, v2

    sget v0, Ldef/bak$o;->guide_tip_my_servant_01:I

    aput v0, p0, v1

    return-object p0

    .line 189
    :cond_1
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->STORE:Lcom/mimikko/mimikkoui/task/TaskType;

    if-ne p0, v0, :cond_2

    .line 190
    new-array p0, v3, [I

    sget v0, Ldef/bak$i;->shop:I

    aput v0, p0, v2

    sget v0, Ldef/bak$o;->guide_tip_store_01:I

    aput v0, p0, v1

    return-object p0

    .line 191
    :cond_2
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->CUSTOM_SKIN:Lcom/mimikko/mimikkoui/task/TaskType;

    if-ne p0, v0, :cond_3

    .line 192
    new-array p0, v3, [I

    sget v0, Ldef/bak$i;->custom_skin:I

    aput v0, p0, v2

    sget v0, Ldef/bak$o;->guide_tip_custom_skin_01:I

    aput v0, p0, v1

    return-object p0

    .line 194
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getMainCardTargetResId, task="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static d(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 5
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 46
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/c;->cwP:[Lcom/mimikko/mimikkoui/task/TaskType;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 47
    invoke-static {p0, v4, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/c;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskType;Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-void

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 51
    :cond_1
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/c;->cwQ:[Lcom/mimikko/mimikkoui/task/TaskType;

    array-length v1, v0

    :goto_1
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    .line 52
    invoke-static {p0, v3, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/c;->b(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskType;Landroid/view/ViewGroup;)Z

    move-result v3

    if-eqz v3, :cond_2

    return-void

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 57
    :cond_3
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/c;->cwR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-static {p0, v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/c;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskType;Landroid/view/ViewGroup;)Z

    move-result v0

    if-eqz v0, :cond_4

    return-void

    .line 61
    :cond_4
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/c;->e(Landroid/content/Context;Landroid/view/ViewGroup;)Z

    move-result p0

    if-eqz p0, :cond_5

    return-void

    :cond_5
    return-void
.end method

.method private static e(Landroid/content/Context;Landroid/view/ViewGroup;)Z
    .locals 6
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 199
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->USER_CENTER:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 202
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v3, Lcom/mimikko/mimikkoui/task/TaskType;->USER_CENTER:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    const-string v3, "ServiceEntryTaskUtils"

    .line 203
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "checkAndTipUserCenterTask "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_1

    return v1

    .line 207
    :cond_1
    sget v3, Ldef/bak$i;->avatar:I

    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 208
    invoke-static {p1}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-nez v3, :cond_2

    return v1

    .line 212
    :cond_2
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 213
    invoke-virtual {p1, v4}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 215
    new-instance p1, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 216
    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 v0, 0x5

    iget v5, v4, Landroid/graphics/Rect;->left:I

    iget v4, v4, Landroid/graphics/Rect;->top:I

    .line 217
    invoke-virtual {p1, v3, v0, v5, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Ldef/bak$h;->guide_imge_click:I

    const/high16 v3, 0x40800000    # 4.0f

    .line 219
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    neg-int v3, v3

    const/16 v4, 0x4080

    .line 218
    invoke-virtual {p1, v0, v4, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Ldef/bak$o;->guide_tip_user_center_01:I

    const/high16 v3, 0x41a00000    # 20.0f

    .line 221
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 220
    invoke-virtual {p1, v0, v4, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    check-cast p0, Landroid/app/Activity;

    .line 222
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    return v2
.end method

.method public static synthetic lambda$7wcxYnmJ7tlRGI4Ly3qcoGVzUpc([ILjava/util/Iterator;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/c;->a([ILjava/util/Iterator;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)Z

    move-result p0

    return p0
.end method
