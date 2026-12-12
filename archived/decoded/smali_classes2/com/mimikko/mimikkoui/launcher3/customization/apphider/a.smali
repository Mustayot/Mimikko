.class public Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;
.super Ljava/lang/Object;
.source "AppHiderPasswordPresenter.java"

# interfaces
.implements Lcom/uchia/patternview/Cell$b;
.implements Lcom/uchia/patternview/UltimatePatternView$d;


# static fields
.field private static final cnt:I = 0x4

.field private static final cnu:Ljava/lang/String; = "AppHiderPassword"

.field private static final cnv:Ljava/lang/String; = "AppHiderLockType"

.field public static final cnw:Z = false


# instance fields
.field private final bUp:Landroid/app/Activity;

.field private cnA:Ljava/lang/String;

.field private cnB:Landroid/widget/FrameLayout;

.field private cnC:Landroid/widget/Button;

.field private cnD:Landroid/widget/Button;

.field private cnE:Landroid/widget/TextView;

.field private cnF:Lcom/uchia/patternview/UltimatePatternView;

.field private cnG:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;

.field private cnH:Lcom/uchia/patternview/rules/enums/PatternType;

.field private cnI:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final cnx:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final cny:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Lcom/uchia/patternview/rules/enums/PatternType;",
            ">;"
        }
    .end annotation
.end field

.field private cnz:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 3

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    sget-object v0, Lcom/uchia/patternview/rules/enums/PatternType;->Gesture:Lcom/uchia/patternview/rules/enums/PatternType;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnH:Lcom/uchia/patternview/rules/enums/PatternType;

    .line 51
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnI:Ljava/util/LinkedList;

    .line 54
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    .line 56
    sget v0, Lcom/android/launcher3/ba$j;->button:I

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnC:Landroid/widget/Button;

    .line 57
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnC:Landroid/widget/Button;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$a$wLQHgt9NLOVXOF1lBZqiVAylDXk;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$a$wLQHgt9NLOVXOF1lBZqiVAylDXk;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    sget v0, Lcom/android/launcher3/ba$j;->change_pwd:I

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnD:Landroid/widget/Button;

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnD:Landroid/widget/Button;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$a$Q5NkRi5fA7H3z7TXKXHlR0MHe3Q;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$a$Q5NkRi5fA7H3z7TXKXHlR0MHe3Q;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    sget v0, Lcom/android/launcher3/ba$j;->status_text:I

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnE:Landroid/widget/TextView;

    .line 64
    sget v0, Lcom/android/launcher3/ba$j;->dot_container:I

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnG:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;

    .line 66
    sget v0, Lcom/android/launcher3/ba$j;->buttonGroup:I

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnB:Landroid/widget/FrameLayout;

    .line 68
    sget v0, Lcom/android/launcher3/ba$j;->pattern_view:I

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/uchia/patternview/UltimatePatternView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnF:Lcom/uchia/patternview/UltimatePatternView;

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnF:Lcom/uchia/patternview/UltimatePatternView;

    invoke-virtual {v0, p0}, Lcom/uchia/patternview/UltimatePatternView;->setOnPatternSelectedListener(Lcom/uchia/patternview/UltimatePatternView$d;)V

    .line 71
    invoke-static {p1}, Ldef/bjo;->gI(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v0}, Ldef/yw;->b(Landroid/content/SharedPreferences;)Ldef/yw;

    move-result-object v0

    const-string v1, "AppHiderPassword"

    const-string v2, ""

    .line 72
    invoke-virtual {v0, v1, v2}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnx:Ldef/yt;

    .line 74
    invoke-static {p1}, Ldef/bjo;->gH(Landroid/content/Context;)Ldef/yw;

    move-result-object p1

    const-string v0, "AppHiderLockType"

    sget-object v1, Lcom/uchia/patternview/rules/enums/PatternType;->Gesture:Lcom/uchia/patternview/rules/enums/PatternType;

    const-class v2, Lcom/uchia/patternview/rules/enums/PatternType;

    .line 75
    invoke-virtual {p1, v0, v1, v2}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Enum;Ljava/lang/Class;)Ldef/yt;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cny:Ldef/yt;

    .line 76
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cny:Ldef/yt;

    invoke-interface {p1}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/uchia/patternview/rules/enums/PatternType;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnH:Lcom/uchia/patternview/rules/enums/PatternType;

    .line 77
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajZ()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 78
    sget-object p1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->New:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;)V

    goto :goto_0

    .line 80
    :cond_0
    sget-object p1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->Normal:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;)V

    .line 82
    :goto_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnF:Lcom/uchia/patternview/UltimatePatternView;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnH:Lcom/uchia/patternview/rules/enums/PatternType;

    invoke-virtual {p1, v0}, Lcom/uchia/patternview/UltimatePatternView;->setPatternType(Lcom/uchia/patternview/rules/enums/PatternType;)V

    .line 83
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnF:Lcom/uchia/patternview/UltimatePatternView;

    const/4 v0, 0x3

    const/4 v1, 0x2

    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$jqtMiCbBScb5iy92aBY3dKQgAxA;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$jqtMiCbBScb5iy92aBY3dKQgAxA;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;)V

    invoke-virtual {p1, v0, v1, v2}, Lcom/uchia/patternview/UltimatePatternView;->a(IILcom/uchia/patternview/Cell$b;)V

    return-void
.end method

.method private synthetic aC(Landroid/view/View;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajX()V

    return-void
.end method

.method private synthetic aM(Landroid/view/View;)V
    .locals 0

    .line 60
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajW()V

    return-void
.end method

.method private ajS()Ljava/lang/String;
    .locals 2

    .line 103
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a$1;->cnJ:[I

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajU()Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    .line 108
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    sget v1, Lcom/android/launcher3/ba$q;->app_hider_change_password:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 106
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    sget v1, Lcom/android/launcher3/ba$q;->app_hider_cancel:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private ajV()V
    .locals 2

    .line 197
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnH:Lcom/uchia/patternview/rules/enums/PatternType;

    sget-object v1, Lcom/uchia/patternview/rules/enums/PatternType;->Number:Lcom/uchia/patternview/rules/enums/PatternType;

    if-ne v0, v1, :cond_0

    .line 198
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnG:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->setDotsToInputState(I)V

    .line 199
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnI:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    goto :goto_0

    .line 201
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnF:Lcom/uchia/patternview/UltimatePatternView;

    invoke-virtual {v0}, Lcom/uchia/patternview/UltimatePatternView;->aEW()V

    :goto_0
    return-void
.end method

.method private ajX()V
    .locals 1

    .line 227
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajZ()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 228
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajY()V

    .line 229
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->New:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;)V

    return-void

    .line 233
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajV()V

    .line 234
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->SwitchPatternMode:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;)V

    return-void
.end method

.method private ajY()V
    .locals 4

    .line 238
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnH:Lcom/uchia/patternview/rules/enums/PatternType;

    sget-object v1, Lcom/uchia/patternview/rules/enums/PatternType;->Gesture:Lcom/uchia/patternview/rules/enums/PatternType;

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/uchia/patternview/rules/enums/PatternType;->Number:Lcom/uchia/patternview/rules/enums/PatternType;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/uchia/patternview/rules/enums/PatternType;->Gesture:Lcom/uchia/patternview/rules/enums/PatternType;

    :goto_0
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnH:Lcom/uchia/patternview/rules/enums/PatternType;

    .line 241
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnF:Lcom/uchia/patternview/UltimatePatternView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnH:Lcom/uchia/patternview/rules/enums/PatternType;

    invoke-virtual {v0, v1}, Lcom/uchia/patternview/UltimatePatternView;->setPatternType(Lcom/uchia/patternview/rules/enums/PatternType;)V

    .line 242
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnF:Lcom/uchia/patternview/UltimatePatternView;

    const/4 v1, 0x3

    const/4 v2, 0x2

    new-instance v3, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$jqtMiCbBScb5iy92aBY3dKQgAxA;

    invoke-direct {v3, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$jqtMiCbBScb5iy92aBY3dKQgAxA;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;)V

    invoke-virtual {v0, v1, v2, v3}, Lcom/uchia/patternview/UltimatePatternView;->a(IILcom/uchia/patternview/Cell$b;)V

    return-void
.end method

.method private ajZ()Z
    .locals 1

    .line 247
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnx:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method private synthetic aka()V
    .locals 2

    .line 278
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnG:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->setDotsToInputState(I)V

    .line 279
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnI:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    return-void
.end method

.method private synthetic akb()V
    .locals 1

    .line 274
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method private b(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;)V
    .locals 6

    .line 158
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajZ()Z

    move-result v0

    .line 160
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnD:Landroid/widget/Button;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajU()Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    move-result-object v2

    sget-object v3, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->New:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    const/4 v4, 0x0

    const/16 v5, 0x8

    if-eq v2, v3, :cond_1

    .line 161
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajU()Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    move-result-object v2

    sget-object v3, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->NewConfirm:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    if-eq v2, v3, :cond_1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/16 v2, 0x8

    .line 160
    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 165
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnC:Landroid/widget/Button;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajU()Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    move-result-object v2

    sget-object v3, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->Reset:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    if-eq v2, v3, :cond_2

    .line 166
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajU()Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    move-result-object v2

    sget-object v3, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->SwitchPatternMode:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    if-ne v2, v3, :cond_3

    :cond_2
    const/16 v4, 0x8

    .line 165
    :cond_3
    invoke-virtual {v1, v4}, Landroid/widget/Button;->setVisibility(I)V

    .line 170
    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->New:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    const/16 v2, 0x11

    if-eq p1, v1, :cond_7

    if-eqz v0, :cond_4

    goto :goto_3

    .line 175
    :cond_4
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->Reset:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    if-eq p1, v0, :cond_6

    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->SwitchPatternMode:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    if-ne p1, v0, :cond_5

    goto :goto_2

    .line 183
    :cond_5
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnC:Landroid/widget/Button;

    .line 184
    invoke-virtual {p1}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v0, 0x13

    .line 185
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 187
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnD:Landroid/widget/Button;

    .line 188
    invoke-virtual {p1}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v0, 0x15

    .line 189
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 190
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnB:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->requestLayout()V

    goto :goto_4

    .line 177
    :cond_6
    :goto_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnD:Landroid/widget/Button;

    .line 178
    invoke-virtual {p1}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 179
    iput v2, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 180
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnB:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->requestLayout()V

    goto :goto_4

    .line 171
    :cond_7
    :goto_3
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnC:Landroid/widget/Button;

    .line 172
    invoke-virtual {p1}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 173
    iput v2, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 174
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnB:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->requestLayout()V

    :goto_4
    return-void
.end method

.method public static synthetic lambda$EeJeSIZStVbvV030JWyF0t2isx8(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->akb()V

    return-void
.end method

.method public static synthetic lambda$IsS-YB9piauOkoemPazEnhrNcxY(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->aka()V

    return-void
.end method

.method public static synthetic lambda$Q5NkRi5fA7H3z7TXKXHlR0MHe3Q(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->aM(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$wLQHgt9NLOVXOF1lBZqiVAylDXk(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->aC(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;)V
    .locals 3

    .line 144
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnz:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    .line 145
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnE:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajT()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 146
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnC:Landroid/widget/Button;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajR()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 147
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnD:Landroid/widget/Button;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajS()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnG:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnH:Lcom/uchia/patternview/rules/enums/PatternType;

    sget-object v2, Lcom/uchia/patternview/rules/enums/PatternType;->Gesture:Lcom/uchia/patternview/rules/enums/PatternType;

    if-ne v1, v2, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->setVisibility(I)V

    .line 152
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->b(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;)V

    return-void
.end method

.method public ajR()Ljava/lang/String;
    .locals 2

    .line 87
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a$1;->cnJ:[I

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajU()Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 91
    :pswitch_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnH:Lcom/uchia/patternview/rules/enums/PatternType;

    sget-object v1, Lcom/uchia/patternview/rules/enums/PatternType;->Gesture:Lcom/uchia/patternview/rules/enums/PatternType;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    sget v1, Lcom/android/launcher3/ba$q;->app_hider_number_choice:I

    .line 92
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    sget v1, Lcom/android/launcher3/ba$q;->app_hider_gesture_choice:I

    .line 93
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :goto_1
    :pswitch_1
    const-string v0, ""

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public ajT()Ljava/lang/String;
    .locals 2

    .line 114
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a$1;->cnJ:[I

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajU()Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    const-string v0, ""

    return-object v0

    .line 118
    :pswitch_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    sget v1, Lcom/android/launcher3/ba$q;->app_hider_reset_password:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 124
    :pswitch_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    sget v1, Lcom/android/launcher3/ba$q;->app_hider_confirm_password:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 127
    :pswitch_2
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajZ()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 128
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    sget v1, Lcom/android/launcher3/ba$q;->app_hider_setup_password:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 131
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnH:Lcom/uchia/patternview/rules/enums/PatternType;

    sget-object v1, Lcom/uchia/patternview/rules/enums/PatternType;->Gesture:Lcom/uchia/patternview/rules/enums/PatternType;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    sget v1, Lcom/android/launcher3/ba$q;->app_hider_input_prev_password_gesture:I

    .line 132
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    sget v1, Lcom/android/launcher3/ba$q;->app_hider_input_prev_password_number:I

    .line 133
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    .line 120
    :pswitch_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnH:Lcom/uchia/patternview/rules/enums/PatternType;

    sget-object v1, Lcom/uchia/patternview/rules/enums/PatternType;->Gesture:Lcom/uchia/patternview/rules/enums/PatternType;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    sget v1, Lcom/android/launcher3/ba$q;->app_hider_input_password_gesture:I

    .line 121
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    sget v1, Lcom/android/launcher3/ba$q;->app_hider_input_password_number:I

    .line 122
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0

    .line 116
    :pswitch_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    sget v1, Lcom/android/launcher3/ba$q;->app_hider_setup_password:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public ajU()Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnz:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    return-object v0
.end method

.method public ajW()V
    .locals 2

    .line 206
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a$1;->cnJ:[I

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajU()Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 211
    :pswitch_0
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->Normal:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;)V

    .line 212
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajV()V

    goto :goto_0

    .line 215
    :pswitch_1
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->Reset:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;)V

    .line 216
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajV()V

    :goto_0
    :pswitch_2
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method public click(Lcom/uchia/patternview/Cell;)V
    .locals 0

    .line 338
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnI:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 339
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnG:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->ake()V

    .line 340
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnI:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method gv(Ljava/lang/String;)Z
    .locals 4

    .line 252
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajU()Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->Normal:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnH:Lcom/uchia/patternview/rules/enums/PatternType;

    sget-object v1, Lcom/uchia/patternview/rules/enums/PatternType;->Number:Lcom/uchia/patternview/rules/enums/PatternType;

    if-ne v0, v1, :cond_0

    .line 253
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnG:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;

    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->setDotsToInputState(I)V

    .line 254
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnI:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 257
    :cond_0
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a$1;->cnJ:[I

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajU()Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    return v2

    .line 264
    :pswitch_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnx:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 265
    sget-object p1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->New:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;)V

    return v1

    :cond_1
    return v2

    .line 284
    :pswitch_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnA:Ljava/lang/String;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 285
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnx:Ldef/yt;

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    .line 286
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cny:Ldef/yt;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnH:Lcom/uchia/patternview/rules/enums/PatternType;

    invoke-interface {p1, v0}, Ldef/yt;->set(Ljava/lang/Object;)V

    .line 287
    sget-object p1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->Normal:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;)V

    return v1

    .line 290
    :cond_2
    sget-object p1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->New:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;)V

    return v2

    .line 294
    :pswitch_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnx:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 295
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    .line 300
    :cond_3
    sget-object p1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->Normal:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;)V

    goto :goto_1

    .line 296
    :cond_4
    :goto_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->ajY()V

    .line 297
    sget-object p1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->New:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;)V

    :goto_1
    return v1

    .line 271
    :pswitch_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnx:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 272
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/Activity;->setResult(I)V

    .line 273
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object p1

    const-string v0, "/apphider/main"

    invoke-virtual {p1, v0}, Ldef/ga;->R(Ljava/lang/String;)Ldef/fb;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->bUp:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Ldef/fb;->C(Landroid/content/Context;)Ljava/lang/Object;

    .line 274
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$a$EeJeSIZStVbvV030JWyF0t2isx8;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$a$EeJeSIZStVbvV030JWyF0t2isx8;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;)V

    const-wide/16 v2, 0x1f4

    invoke-static {p1, v2, v3}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    return v1

    .line 277
    :cond_5
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnG:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;

    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$a$IsS-YB9piauOkoemPazEnhrNcxY;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/-$$Lambda$a$IsS-YB9piauOkoemPazEnhrNcxY;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;)V

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->y(Ljava/lang/Runnable;)V

    return v2

    .line 260
    :pswitch_4
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnA:Ljava/lang/String;

    .line 261
    sget-object p1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->NewConfirm:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;)V

    return v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public gw(Ljava/lang/String;)V
    .locals 2

    .line 314
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnI:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x4

    if-le v0, v1, :cond_0

    return-void

    .line 318
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnI:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-ge v0, v1, :cond_1

    .line 319
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnI:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 320
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnG:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->akd()V

    .line 322
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnI:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    if-ge p1, v1, :cond_1

    return-void

    .line 327
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 328
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->cnI:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 329
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 331
    :cond_2
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 332
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->gv(Ljava/lang/String;)Z

    return-void
.end method
