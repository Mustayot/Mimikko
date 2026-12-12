.class public final Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;
.super Ljava/lang/Object;
.source "ServantBoardPresenter.kt"

# interfaces
.implements Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$a;
.implements Ldef/bek;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$b;,
        Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$a;
    }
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
        "\u0000Z\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u0000 %2\u00020\u00012\u00020\u0002:\u0002%&B\u000f\u0008\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005J\u0012\u0010\u0016\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0017\u001a\u00020\u000eH\u0002J\u0008\u0010\u0018\u001a\u00020\u0019H\u0002J\u0008\u0010\u001a\u001a\u00020\u0007H\u0016J\u0010\u0010\u001a\u001a\u00020\u00072\u0006\u0010\u001b\u001a\u00020\u000fH\u0002J\u0006\u0010\u001c\u001a\u00020\u0019J\u0008\u0010\u001d\u001a\u00020\u0019H\u0016J\u0008\u0010\u001e\u001a\u00020\u0019H\u0016J\u0010\u0010\u001f\u001a\u00020\u00192\u0006\u0010 \u001a\u00020\u000eH\u0016J\u0010\u0010!\u001a\u00020\u00192\u0006\u0010\"\u001a\u00020#H\u0016J\u0010\u0010$\u001a\u00020\u00192\u0006\u0010 \u001a\u00020\u000eH\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0010\u001a\u0008\u0018\u00010\u0011R\u00020\u0000X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\'"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardPresenter;",
        "Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContract$IPresenter;",
        "Lcom/mimikko/mimikkoui/servant_board_feature/ServantBoardListener;",
        "view",
        "Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContract$IView;",
        "(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContract$IView;)V",
        "isDayFlag",
        "",
        "mCalendar",
        "Ljava/util/Calendar;",
        "mContext",
        "Landroid/content/Context;",
        "mMappingTable",
        "",
        "",
        "",
        "mTimeUpdateReceiver",
        "Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardPresenter$TimeUpdateReceiver;",
        "mView",
        "resIdToDrawableMap",
        "Landroid/util/SparseArray;",
        "Landroid/graphics/drawable/Drawable;",
        "getDrawableByMachineName",
        "machineName",
        "initMappingTable",
        "",
        "isDay",
        "hour",
        "mayUpdateDayTheme",
        "onAttachedToWindow",
        "onDetachedFromWindow",
        "onServantChange",
        "servantId",
        "onTease",
        "servantOrder",
        "Lcom/mimikko/mimikkoui/servant_service/ServantOrder;",
        "updateServantName",
        "Companion",
        "TimeUpdateReceiver",
        "servant_board_feature_release"
    }
    k = 0x1
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "ServantBoardPresenter"
    .annotation build Ldef/cka;
    .end annotation
.end field

.field public static final cLm:J = 0x5dcL

.field public static final cLn:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$a;


# instance fields
.field private final cLh:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$b;

.field private final cLi:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final cLj:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private cLk:Z

.field private cLl:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$b;

.field private final ed:Ljava/util/Calendar;

.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$a;-><init>(Ldef/bzf;)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLn:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$a;

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$b;)V
    .locals 2
    .param p1    # Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$b;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "view"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLi:Ljava/util/Map;

    .line 32
    new-instance v0, Landroid/util/SparseArray;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLj:Landroid/util/SparseArray;

    .line 33
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const-string v1, "Calendar.getInstance()"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->ed:Ljava/util/Calendar;

    const/4 v0, 0x1

    .line 35
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLk:Z

    .line 45
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLh:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$b;

    .line 46
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$b;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "view.context"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->mContext:Landroid/content/Context;

    .line 47
    iget-object p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "ServantHelper.getServantId(mContext)"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->hK(Ljava/lang/String;)V

    .line 49
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->ast()V

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;)Ljava/util/Calendar;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 25
    iget-object p0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->ed:Ljava/util/Calendar;

    return-object p0
.end method

.method private final ast()V
    .locals 7

    const-string v0, "initMappingTable1"

    .line 52
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 53
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bej$c;->voice_to_icon_mapping_array:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 56
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 57
    :goto_0
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_2

    .line 58
    invoke-virtual {v0, v2, v1}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    .line 59
    iget v4, v1, Landroid/util/TypedValue;->resourceId:I

    if-eqz v4, :cond_0

    .line 60
    iget v3, v1, Landroid/util/TypedValue;->resourceId:I

    goto :goto_1

    .line 61
    :cond_0
    iget-object v4, v1, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 62
    iget-object v4, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLi:Ljava/util/Map;

    iget-object v5, v1, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    const-string v6, "value.string"

    invoke-static {v5, v6}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Lkotlin/text/p;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 66
    :cond_2
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    const-string v0, "ServantBoardPresenter"

    .line 67
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initMappingTable mappingTable.size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLi:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "initMappingTable1"

    .line 68
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method

.method private final hJ(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLi:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 77
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLi:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_1

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    .line 78
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLj:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2

    return-object v0

    .line 83
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 84
    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLj:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    return-object v0
.end method

.method private final hK(Ljava/lang/String;)V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->P(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 120
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLh:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$b;->setServantName(Ljava/lang/String;)V

    return-void
.end method

.method private final nr(I)Z
    .locals 1

    const/4 v0, 0x6

    if-le v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x16

    if-lt v0, p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    :goto_1
    return p1
.end method


# virtual methods
.method public ass()Z
    .locals 1

    .line 90
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLk:Z

    return v0
.end method

.method public final asu()V
    .locals 3

    .line 135
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->ed:Ljava/util/Calendar;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 136
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->ed:Ljava/util/Calendar;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 137
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->nr(I)Z

    move-result v0

    .line 138
    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLk:Z

    if-eq v1, v0, :cond_0

    .line 139
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLk:Z

    .line 140
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLh:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$b;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLk:Z

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$b;->ex(Z)V

    :cond_0
    return-void
.end method

.method public c(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 4
    .param p1    # Lcom/mimikko/mimikkoui/servant_service/ServantOrder;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "servantOrder"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ServantBoardPresenter"

    .line 124
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "receive servantOrder="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x2c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, " soundStr="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSoundStr()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 124
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "servantOrder.actionName"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->hJ(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 127
    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLh:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getDurMsec()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSoundStr()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v2, v3, p1, v0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$b;->a(JLjava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public hH(Ljava/lang/String;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "servantId"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 131
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->hK(Ljava/lang/String;)V

    return-void
.end method

.method public onAttachedToWindow()V
    .locals 3

    .line 94
    new-instance v0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$b;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$b;-><init>(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLl:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$b;

    .line 95
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.TIME_TICK"

    .line 96
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    .line 97
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.TIME_SET"

    .line 98
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 99
    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLh:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLl:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$b;

    check-cast v2, Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 100
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bel;->ft(Landroid/content/Context;)Ldef/bel;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Ldef/bek;

    invoke-virtual {v0, v1}, Ldef/bel;->a(Ldef/bek;)V

    .line 102
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->asu()V

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 3

    .line 106
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bel;->ft(Landroid/content/Context;)Ldef/bel;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Ldef/bek;

    invoke-virtual {v0, v1}, Ldef/bel;->b(Ldef/bek;)V

    .line 107
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLl:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$b;

    if-eqz v0, :cond_0

    .line 109
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLh:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$b;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->cLl:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$b;

    check-cast v1, Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 111
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const-string v1, "ServantBoardPresenter"

    const-string v2, "onDetachedFromWindow"

    .line 112
    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method
