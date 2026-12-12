.class public Lcom/android/launcher3/folder/Folder;
.super Lcom/android/launcher3/AbstractFloatingView;
.source "Folder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnFocusChangeListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Landroid/widget/TextView$OnEditorActionListener;
.implements Lcom/android/launcher3/ExtendedEditText$a;
.implements Lcom/android/launcher3/UninstallDropTarget$b;
.implements Lcom/android/launcher3/dragndrop/b$a;
.implements Lcom/android/launcher3/l;
.implements Lcom/android/launcher3/m;
.implements Lcom/android/launcher3/q$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/folder/Folder$c;,
        Lcom/android/launcher3/folder/Folder$a;,
        Lcom/android/launcher3/folder/Folder$b;
    }
.end annotation


# static fields
.field private static final KM:Landroid/graphics/Rect;

.field static final STATE_NONE:I = -0x1

.field private static final TAG:Ljava/lang/String; = "Launcher.Folder"

.field public static final YZ:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/android/launcher3/aa;",
            ">;"
        }
    .end annotation
.end field

.field private static final Yb:I = 0x5

.field static final Yc:I = 0x0

.field static final Yd:I = 0x1

.field static final Ye:I = 0x2

.field public static final Yf:I = 0x1f4

.field public static final Yg:I = 0x384

.field public static final Yh:I = -0x1

.field public static final Yi:I = 0x0

.field public static final Yj:I = 0x1

.field private static final Yk:F = 0.45f

.field private static final Yl:I = 0x279

.field private static final Ym:I = 0xfa

.field private static final Yn:I = 0x190

.field private static Yo:Ljava/lang/String;

.field private static Yp:Ljava/lang/String;


# instance fields
.field LM:Ljava/lang/Runnable;

.field private LN:Z

.field private LO:Z

.field private final Ll:Lcom/android/launcher3/a;

.field YA:Lcom/android/launcher3/folder/FolderPagedView;

.field public YB:Lcom/android/launcher3/ExtendedEditText;

.field private YC:Lcom/android/launcher3/pageindicators/PageIndicatorDots;

.field private YD:Landroid/view/View;

.field private YE:I

.field YF:I

.field YG:I

.field YH:I

.field private YI:Z
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field YJ:Z

.field private YK:Landroid/view/View;

.field private YL:Z

.field private YM:Z

.field private YN:Z

.field private YO:Z

.field private YP:Z

.field YQ:F

.field YR:F

.field private YS:Z

.field private YT:I

.field YU:I

.field YV:I

.field private YW:Z

.field YX:Lcom/android/launcher3/aq;

.field YY:Lcom/android/launcher3/aq;

.field private final Yq:Lcom/android/launcher3/a;

.field private final Yr:Lcom/android/launcher3/a;

.field final Ys:Lcom/android/launcher3/a;

.field final Yt:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private Yu:Landroid/animation/AnimatorSet;

.field private final Yv:I

.field public final Yw:I

.field private final Yx:I

.field public Yy:Lcom/android/launcher3/q;

.field Yz:Lcom/android/launcher3/folder/FolderIcon;

.field private mDestroyed:Z
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field mState:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
        mapping = {
            .subannotation Landroid/view/ViewDebug$IntToString;
                from = -0x1
                to = "STATE_NONE"
            .end subannotation,
            .subannotation Landroid/view/ViewDebug$IntToString;
                from = 0x0
                to = "STATE_SMALL"
            .end subannotation,
            .subannotation Landroid/view/ViewDebug$IntToString;
                from = 0x1
                to = "STATE_ANIMATING"
            .end subannotation,
            .subannotation Landroid/view/ViewDebug$IntToString;
                from = 0x2
                to = "STATE_OPEN"
            .end subannotation
        }
    .end annotation
.end field

.field protected final pD:Lcom/android/launcher3/Launcher;

.field protected zS:Lcom/android/launcher3/dragndrop/b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 128
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lcom/android/launcher3/folder/Folder;->KM:Landroid/graphics/Rect;

    .line 1677
    new-instance v0, Lcom/android/launcher3/folder/Folder$10;

    invoke-direct {v0}, Lcom/android/launcher3/folder/Folder$10;-><init>()V

    sput-object v0, Lcom/android/launcher3/folder/Folder;->YZ:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 216
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/AbstractFloatingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 133
    new-instance p2, Lcom/android/launcher3/a;

    invoke-direct {p2}, Lcom/android/launcher3/a;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/folder/Folder;->Ll:Lcom/android/launcher3/a;

    .line 134
    new-instance p2, Lcom/android/launcher3/a;

    invoke-direct {p2}, Lcom/android/launcher3/a;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/folder/Folder;->Yq:Lcom/android/launcher3/a;

    .line 135
    new-instance p2, Lcom/android/launcher3/a;

    invoke-direct {p2}, Lcom/android/launcher3/a;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/folder/Folder;->Yr:Lcom/android/launcher3/a;

    .line 136
    new-instance p2, Lcom/android/launcher3/a;

    invoke-direct {p2}, Lcom/android/launcher3/a;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/folder/Folder;->Ys:Lcom/android/launcher3/a;

    .line 139
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/folder/Folder;->Yt:Ljava/util/ArrayList;

    const/4 p2, -0x1

    .line 167
    iput p2, p0, Lcom/android/launcher3/folder/Folder;->mState:I

    const/4 v0, 0x0

    .line 176
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YI:Z

    .line 178
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YJ:Z

    .line 181
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YM:Z

    .line 182
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YN:Z

    .line 183
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YO:Z

    .line 184
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YP:Z

    .line 189
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YS:Z

    .line 202
    iput p2, p0, Lcom/android/launcher3/folder/Folder;->YU:I

    .line 204
    iput p2, p0, Lcom/android/launcher3/folder/Folder;->YV:I

    .line 884
    new-instance p2, Lcom/android/launcher3/folder/Folder$2;

    invoke-direct {p2, p0}, Lcom/android/launcher3/folder/Folder$2;-><init>(Lcom/android/launcher3/folder/Folder;)V

    iput-object p2, p0, Lcom/android/launcher3/folder/Folder;->YX:Lcom/android/launcher3/aq;

    .line 967
    new-instance p2, Lcom/android/launcher3/folder/Folder$3;

    invoke-direct {p2, p0}, Lcom/android/launcher3/folder/Folder$3;-><init>(Lcom/android/launcher3/folder/Folder;)V

    iput-object p2, p0, Lcom/android/launcher3/folder/Folder;->YY:Lcom/android/launcher3/aq;

    .line 217
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->setAlwaysDrawnWithCacheEnabled(Z)V

    .line 218
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    .line 219
    sget v0, Lcom/android/launcher3/ba$k;->config_folderExpandDuration:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/folder/Folder;->Yv:I

    .line 220
    sget v0, Lcom/android/launcher3/ba$k;->config_materialFolderExpandDuration:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/folder/Folder;->Yw:I

    .line 221
    sget v0, Lcom/android/launcher3/ba$k;->config_materialFolderExpandStagger:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/folder/Folder;->Yx:I

    .line 223
    sget-object v0, Lcom/android/launcher3/folder/Folder;->Yo:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 224
    sget v0, Lcom/android/launcher3/ba$q;->folder_name:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/launcher3/folder/Folder;->Yo:Ljava/lang/String;

    .line 226
    :cond_0
    sget-object v0, Lcom/android/launcher3/folder/Folder;->Yp:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 227
    sget v0, Lcom/android/launcher3/ba$q;->folder_hint_text:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/android/launcher3/folder/Folder;->Yp:Ljava/lang/String;

    .line 229
    :cond_1
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    const/4 p1, 0x1

    .line 233
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/Folder;->setFocusableInTouchMode(Z)V

    return-void
.end method

.method private a(Lcom/android/launcher3/m$a;[F)I
    .locals 2

    .line 901
    invoke-virtual {p1, p2}, Lcom/android/launcher3/m$a;->a([F)[F

    move-result-object p1

    .line 902
    iget-object p2, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    const/4 v0, 0x0

    aget v0, p1, v0

    float-to-int v0, v0

    .line 903
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    aget p1, p1, v1

    float-to-int p1, p1

    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPaddingTop()I

    move-result v1

    sub-int/2addr p1, v1

    .line 902
    invoke-virtual {p2, v0, p1}, Lcom/android/launcher3/folder/FolderPagedView;->L(II)I

    move-result p1

    return p1
.end method

.method static synthetic a(Lcom/android/launcher3/folder/Folder;Landroid/animation/AnimatorSet;)Landroid/animation/AnimatorSet;
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yu:Landroid/animation/AnimatorSet;

    return-object p1
.end method

.method static synthetic a(Lcom/android/launcher3/folder/Folder;)Landroid/view/View;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/android/launcher3/folder/Folder;->YD:Landroid/view/View;

    return-object p0
.end method

.method private a(ILcom/android/launcher3/m$a;)V
    .locals 2

    .line 950
    iget v0, p0, Lcom/android/launcher3/folder/Folder;->YU:I

    if-eq v0, p1, :cond_0

    .line 951
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/folder/FolderPagedView;->bl(I)V

    .line 952
    iput p1, p0, Lcom/android/launcher3/folder/Folder;->YU:I

    .line 956
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yr:Lcom/android/launcher3/a;

    invoke-virtual {v0}, Lcom/android/launcher3/a;->gG()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/android/launcher3/folder/Folder;->YV:I

    if-eq v0, p1, :cond_2

    .line 957
    :cond_1
    iput p1, p0, Lcom/android/launcher3/folder/Folder;->YV:I

    .line 958
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yr:Lcom/android/launcher3/a;

    invoke-virtual {p1}, Lcom/android/launcher3/a;->gF()V

    .line 959
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yr:Lcom/android/launcher3/a;

    new-instance v0, Lcom/android/launcher3/folder/Folder$b;

    invoke-direct {v0, p0, p2}, Lcom/android/launcher3/folder/Folder$b;-><init>(Lcom/android/launcher3/folder/Folder;Lcom/android/launcher3/m$a;)V

    invoke-virtual {p1, v0}, Lcom/android/launcher3/a;->a(Lcom/android/launcher3/aq;)V

    .line 960
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yr:Lcom/android/launcher3/a;

    const-wide/16 v0, 0x1f4

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/a;->o(J)V

    .line 962
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Ll:Lcom/android/launcher3/a;

    invoke-virtual {p1}, Lcom/android/launcher3/a;->gF()V

    .line 963
    iget p1, p0, Lcom/android/launcher3/folder/Folder;->YH:I

    iput p1, p0, Lcom/android/launcher3/folder/Folder;->YF:I

    :cond_2
    return-void
.end method

.method private a(Landroid/animation/AnimatorSet;)V
    .locals 1

    .line 524
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yu:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yu:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 525
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yu:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    .line 527
    :cond_0
    new-instance v0, Lcom/android/launcher3/folder/Folder$14;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/folder/Folder$14;-><init>(Lcom/android/launcher3/folder/Folder;Landroid/animation/AnimatorSet;)V

    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 539
    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/folder/Folder;Z)Z
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/android/launcher3/folder/Folder;->YS:Z

    return p1
.end method

.method private aI(Z)V
    .locals 4

    .line 786
    new-instance v0, Ldef/gl;

    invoke-direct {v0}, Ldef/gl;-><init>()V

    const-string v1, "Launcher.Folder"

    .line 788
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "animateClosed....mExitSpringLoad="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/launcher3/folder/Folder;->YW:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 789
    iget-boolean v1, p0, Lcom/android/launcher3/folder/Folder;->YW:Z

    if-nez v1, :cond_0

    .line 790
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    sget-object v2, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    invoke-virtual {v1, v2, p1, v0}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/Workspace$State;ZLdef/gl;)Landroid/animation/Animator;

    move-result-object v1

    .line 792
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    sget-object v3, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    invoke-virtual {v2, v3}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/Launcher$State;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x0

    if-eqz p1, :cond_2

    .line 796
    new-instance p1, Lcom/android/launcher3/folder/b;

    invoke-direct {p1, p0, v2}, Lcom/android/launcher3/folder/b;-><init>(Lcom/android/launcher3/folder/Folder;Z)V

    .line 797
    invoke-virtual {p1}, Lcom/android/launcher3/folder/b;->ql()Landroid/animation/AnimatorSet;

    move-result-object p1

    .line 799
    new-instance v2, Lcom/android/launcher3/folder/Folder$18;

    invoke-direct {v2, p0}, Lcom/android/launcher3/folder/Folder$18;-><init>(Lcom/android/launcher3/folder/Folder;)V

    invoke-virtual {p1, v2}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    if-eqz v1, :cond_1

    .line 814
    invoke-virtual {v1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 815
    invoke-virtual {v1}, Landroid/animation/Animator;->start()V

    .line 817
    :cond_1
    invoke-direct {p0, p1}, Lcom/android/launcher3/folder/Folder;->a(Landroid/animation/AnimatorSet;)V

    goto :goto_1

    .line 819
    :cond_2
    invoke-direct {p0, v2}, Lcom/android/launcher3/folder/Folder;->aJ(Z)V

    :goto_1
    return-void
.end method

.method private aJ(Z)V
    .locals 3

    .line 825
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/dragndrop/DragLayer;

    if-eqz v0, :cond_0

    .line 827
    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/DragLayer;->removeView(Landroid/view/View;)V

    .line 829
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/b;->c(Lcom/android/launcher3/m;)V

    .line 830
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->clearFocus()V

    .line 831
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 832
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v0, v2}, Lcom/android/launcher3/folder/FolderIcon;->setVisibility(I)V

    .line 834
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/folder/FolderIcon;->setBackgroundVisible(Z)V

    .line 835
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    iget-object v0, v0, Lcom/android/launcher3/folder/FolderIcon;->Zy:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/BubbleTextView;->setTextVisibility(Z)V

    if-eqz p1, :cond_2

    .line 839
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    iget-object p1, p1, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/f;->qG()V

    .line 840
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    iget-object p1, p1, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/f;->qH()V

    .line 841
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderPagedView;->getCurrentPage()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/folder/FolderIcon;->bh(I)V

    .line 843
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/FolderIcon;->hd()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 844
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/folder/FolderIcon;->d([F)Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    .line 846
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/FolderIcon;->requestFocus()Z

    .line 850
    :cond_2
    iget-boolean p1, p0, Lcom/android/launcher3/folder/Folder;->YI:Z

    if-eqz p1, :cond_3

    .line 851
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->qi()V

    .line 852
    iput-boolean v2, p0, Lcom/android/launcher3/folder/Folder;->YI:Z

    .line 854
    :cond_3
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getItemCount()I

    move-result p1

    if-gt p1, v1, :cond_5

    .line 855
    iget-boolean p1, p0, Lcom/android/launcher3/folder/Folder;->YM:Z

    if-nez p1, :cond_4

    iget-boolean p1, p0, Lcom/android/launcher3/folder/Folder;->YO:Z

    if-nez p1, :cond_4

    .line 856
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->qj()V

    goto :goto_0

    .line 857
    :cond_4
    iget-boolean p1, p0, Lcom/android/launcher3/folder/Folder;->YM:Z

    if-eqz p1, :cond_5

    .line 858
    iput-boolean v1, p0, Lcom/android/launcher3/folder/Folder;->YN:Z

    .line 861
    :cond_5
    :goto_0
    iput-boolean v2, p0, Lcom/android/launcher3/folder/Folder;->YO:Z

    .line 862
    invoke-direct {p0}, Lcom/android/launcher3/folder/Folder;->qe()V

    .line 863
    iput v2, p0, Lcom/android/launcher3/folder/Folder;->mState:I

    .line 864
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {p1, v2}, Lcom/android/launcher3/folder/FolderPagedView;->setCurrentPage(I)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic b(Lcom/android/launcher3/folder/Folder;)Lcom/android/launcher3/pageindicators/PageIndicatorDots;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/android/launcher3/folder/Folder;->YC:Lcom/android/launcher3/pageindicators/PageIndicatorDots;

    return-object p0
.end method

.method static synthetic b(Lcom/android/launcher3/folder/Folder;Z)V
    .locals 0

    .line 92
    invoke-direct {p0, p1}, Lcom/android/launcher3/folder/Folder;->aJ(Z)V

    return-void
.end method

.method private bd(I)I
    .locals 2

    .line 1250
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    add-int/2addr v0, p1

    iget p1, p0, Lcom/android/launcher3/folder/Folder;->YE:I

    add-int/2addr v0, p1

    return v0
.end method

.method static synthetic c(Lcom/android/launcher3/folder/Folder;Z)Z
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/android/launcher3/folder/Folder;->YW:Z

    return p1
.end method

.method private f(Lcom/android/launcher3/bb;)Landroid/view/View;
    .locals 2

    .line 1545
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    new-instance v1, Lcom/android/launcher3/folder/Folder$8;

    invoke-direct {v1, p0, p1}, Lcom/android/launcher3/folder/Folder$8;-><init>(Lcom/android/launcher3/folder/Folder;Lcom/android/launcher3/bb;)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/folder/FolderPagedView;->c(Lcom/android/launcher3/Workspace$c;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method static f(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/folder/Folder;
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InflateParams"
        }
    .end annotation

    .line 499
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p0

    sget v0, Lcom/android/launcher3/ba$m;->user_folder:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/folder/Folder;

    return-object p0
.end method

.method public static g(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/folder/Folder;
    .locals 1

    const/4 v0, 0x1

    .line 1711
    invoke-static {p0, v0}, Lcom/android/launcher3/folder/Folder;->a(Lcom/android/launcher3/Launcher;I)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/folder/Folder;

    return-object p0
.end method

.method private getClosingAnimator()Landroid/animation/AnimatorSet;
    .locals 3

    .line 775
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v0

    const v1, 0x3f666666    # 0.9f

    const/4 v2, 0x0

    .line 776
    invoke-static {p0, v2, v1, v1}, Lcom/android/launcher3/ac;->a(Landroid/view/View;FFF)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 778
    new-instance v1, Ldef/gl;

    invoke-direct {v1}, Ldef/gl;-><init>()V

    .line 779
    invoke-virtual {v1, p0}, Ldef/gl;->addView(Landroid/view/View;)V

    .line 780
    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 781
    iget v1, p0, Lcom/android/launcher3/folder/Folder;->Yv:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    return-object v0
.end method

.method private getContentAreaHeight()I
    .locals 2

    .line 1229
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 1230
    iget v1, v0, Lcom/android/launcher3/k;->vc:I

    .line 1231
    invoke-virtual {v0}, Lcom/android/launcher3/k;->id()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, v0

    iget v0, p0, Lcom/android/launcher3/folder/Folder;->YE:I

    sub-int/2addr v1, v0

    .line 1232
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    .line 1233
    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderPagedView;->getDesiredHeight()I

    move-result v0

    .line 1232
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x5

    .line 1234
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private getContentAreaWidth()I
    .locals 2

    .line 1238
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderPagedView;->getDesiredWidth()I

    move-result v0

    const/4 v1, 0x5

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private getFolderHeight()I
    .locals 1

    .line 1246
    invoke-direct {p0}, Lcom/android/launcher3/folder/Folder;->getContentAreaHeight()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/launcher3/folder/Folder;->bd(I)I

    move-result v0

    return v0
.end method

.method private getFolderWidth()I
    .locals 2

    .line 1242
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPaddingRight()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v1}, Lcom/android/launcher3/folder/FolderPagedView;->getDesiredWidth()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method private getOpeningAnimator()Landroid/animation/AnimatorSet;
    .locals 12

    .line 543
    invoke-direct {p0}, Lcom/android/launcher3/folder/Folder;->qa()V

    .line 544
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderIcon;->qp()V

    .line 546
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v0

    .line 548
    invoke-direct {p0}, Lcom/android/launcher3/folder/Folder;->getFolderWidth()I

    move-result v1

    .line 549
    invoke-direct {p0}, Lcom/android/launcher3/folder/Folder;->getFolderHeight()I

    move-result v2

    .line 551
    div-int/lit8 v3, v1, 0x2

    int-to-float v3, v3

    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPivotX()F

    move-result v4

    sub-float/2addr v3, v4

    const v4, -0x42666666    # -0.075f

    mul-float v3, v3, v4

    .line 552
    div-int/lit8 v5, v2, 0x2

    int-to-float v5, v5

    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPivotY()F

    move-result v6

    sub-float/2addr v5, v6

    mul-float v5, v5, v4

    .line 553
    invoke-virtual {p0, v3}, Lcom/android/launcher3/folder/Folder;->setTranslationX(F)V

    .line 554
    invoke-virtual {p0, v5}, Lcom/android/launcher3/folder/Folder;->setTranslationY(F)V

    .line 555
    sget-object v4, Lcom/android/launcher3/folder/Folder;->TRANSLATION_X:Landroid/util/Property;

    const/4 v6, 0x2

    new-array v7, v6, [F

    const/4 v8, 0x0

    aput v3, v7, v8

    const/4 v3, 0x1

    const/4 v9, 0x0

    aput v9, v7, v3

    invoke-static {v4, v7}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    .line 556
    sget-object v7, Lcom/android/launcher3/folder/Folder;->TRANSLATION_Y:Landroid/util/Property;

    new-array v10, v6, [F

    aput v5, v10, v8

    aput v9, v10, v3

    invoke-static {v7, v10}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v5

    .line 558
    new-array v7, v6, [Landroid/animation/PropertyValuesHolder;

    aput-object v4, v7, v8

    aput-object v5, v7, v3

    invoke-static {p0, v7}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v3

    .line 559
    iget v4, p0, Lcom/android/launcher3/folder/Folder;->Yw:I

    int-to-long v4, v4

    invoke-virtual {v3, v4, v5}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 560
    iget v4, p0, Lcom/android/launcher3/folder/Folder;->Yx:I

    int-to-long v4, v4

    invoke-virtual {v3, v4, v5}, Landroid/animation/Animator;->setStartDelay(J)V

    .line 561
    new-instance v4, Lcom/android/launcher3/ao;

    const/16 v5, 0x64

    invoke-direct {v4, v5, v8}, Lcom/android/launcher3/ao;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-float v1, v1

    .line 563
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPivotX()F

    move-result v4

    sub-float/2addr v1, v4

    invoke-static {v1, v9}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPivotX()F

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-int v1, v1

    int-to-float v2, v2

    .line 564
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPivotY()F

    move-result v4

    sub-float/2addr v2, v4

    invoke-static {v2, v9}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPivotY()F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    float-to-int v2, v2

    int-to-double v10, v1

    int-to-double v1, v2

    .line 565
    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v1

    double-to-float v1, v1

    .line 567
    new-instance v2, Ldef/gm;

    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPivotX()F

    move-result v4

    float-to-int v4, v4

    .line 568
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPivotY()F

    move-result v7

    float-to-int v7, v7

    invoke-direct {v2, v4, v7, v9, v1}, Ldef/gm;-><init>(IIFF)V

    invoke-virtual {v2, p0}, Ldef/gm;->H(Landroid/view/View;)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 569
    iget v2, p0, Lcom/android/launcher3/folder/Folder;->Yw:I

    int-to-long v10, v2

    invoke-virtual {v1, v10, v11}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 570
    new-instance v2, Lcom/android/launcher3/ao;

    invoke-direct {v2, v5, v8}, Lcom/android/launcher3/ao;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 572
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v2, v9}, Lcom/android/launcher3/folder/FolderPagedView;->setAlpha(F)V

    .line 573
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    const-string v4, "alpha"

    new-array v5, v6, [F

    fill-array-data v5, :array_0

    invoke-static {v2, v4, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 574
    iget v4, p0, Lcom/android/launcher3/folder/Folder;->Yw:I

    int-to-long v4, v4

    invoke-virtual {v2, v4, v5}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 575
    iget v4, p0, Lcom/android/launcher3/folder/Folder;->Yx:I

    int-to-long v4, v4

    invoke-virtual {v2, v4, v5}, Landroid/animation/Animator;->setStartDelay(J)V

    .line 576
    new-instance v4, Landroid/view/animation/AccelerateInterpolator;

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-direct {v4, v5}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    invoke-virtual {v2, v4}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 578
    iget-object v4, p0, Lcom/android/launcher3/folder/Folder;->YD:Landroid/view/View;

    invoke-virtual {v4, v9}, Landroid/view/View;->setAlpha(F)V

    .line 579
    iget-object v4, p0, Lcom/android/launcher3/folder/Folder;->YD:Landroid/view/View;

    const-string v7, "alpha"

    new-array v6, v6, [F

    fill-array-data v6, :array_1

    invoke-static {v4, v7, v6}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 580
    iget v6, p0, Lcom/android/launcher3/folder/Folder;->Yw:I

    int-to-long v6, v6

    invoke-virtual {v4, v6, v7}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 581
    iget v6, p0, Lcom/android/launcher3/folder/Folder;->Yx:I

    int-to-long v6, v6

    invoke-virtual {v4, v6, v7}, Landroid/animation/Animator;->setStartDelay(J)V

    .line 582
    new-instance v6, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v6, v5}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    invoke-virtual {v4, v6}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 584
    invoke-virtual {v0, v3}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 585
    invoke-virtual {v0, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 586
    invoke-virtual {v0, v4}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 587
    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 589
    new-instance v1, Ldef/gl;

    invoke-direct {v1}, Ldef/gl;-><init>()V

    .line 590
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v1, v2}, Ldef/gl;->addView(Landroid/view/View;)V

    .line 591
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YD:Landroid/view/View;

    invoke-virtual {v1, v2}, Ldef/gl;->addView(Landroid/view/View;)V

    .line 592
    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private pZ()V
    .locals 1

    .line 509
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Lcom/android/launcher3/dragndrop/DragLayer;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v0, 0x3f4ccccd    # 0.8f

    .line 510
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->setScaleX(F)V

    .line 511
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->setScaleY(F)V

    const/4 v0, 0x0

    .line 512
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->setAlpha(F)V

    const/4 v0, 0x0

    .line 513
    iput v0, p0, Lcom/android/launcher3/folder/Folder;->mState:I

    return-void
.end method

.method private qa()V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 517
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->setScaleX(F)V

    .line 518
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->setScaleY(F)V

    .line 519
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->setAlpha(F)V

    const/4 v0, 0x0

    .line 520
    iput v0, p0, Lcom/android/launcher3/folder/Folder;->mState:I

    return-void
.end method

.method private qe()V
    .locals 1

    const/4 v0, 0x0

    .line 990
    iput-object v0, p0, Lcom/android/launcher3/folder/Folder;->YK:Landroid/view/View;

    const/4 v0, 0x0

    .line 991
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YL:Z

    return-void
.end method

.method private qf()V
    .locals 5

    .line 1125
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getItemsInReadingOrder()Ljava/util/ArrayList;

    move-result-object v0

    .line 1126
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 1127
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 1128
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 1129
    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/aa;

    .line 1130
    iput v3, v4, Lcom/android/launcher3/aa;->zh:I

    .line 1131
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1134
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v0

    iget-object v3, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget-wide v3, v3, Lcom/android/launcher3/q;->id:J

    invoke-virtual {v0, v1, v3, v4, v2}, Lcom/android/launcher3/model/j;->a(Ljava/util/ArrayList;JI)V

    return-void
.end method

.method private qh()V
    .locals 10

    .line 1155
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 1157
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    .line 1158
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    sget v3, Lcom/android/launcher3/ba$j;->drag_layer:I

    invoke-virtual {v2, v3}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/dragndrop/DragLayer;

    .line 1159
    invoke-direct {p0}, Lcom/android/launcher3/folder/Folder;->getFolderWidth()I

    move-result v3

    .line 1160
    invoke-direct {p0}, Lcom/android/launcher3/folder/Folder;->getFolderHeight()I

    move-result v4

    .line 1162
    iget-object v5, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    sget-object v6, Lcom/android/launcher3/folder/Folder;->KM:Landroid/graphics/Rect;

    invoke-virtual {v2, v5, v6}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/graphics/Rect;)F

    .line 1163
    sget-object v2, Lcom/android/launcher3/folder/Folder;->KM:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    .line 1164
    sget-object v5, Lcom/android/launcher3/folder/Folder;->KM:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->centerY()I

    move-result v5

    .line 1165
    div-int/lit8 v6, v3, 0x2

    sub-int/2addr v2, v6

    .line 1166
    div-int/lit8 v7, v4, 0x2

    sub-int/2addr v5, v7

    .line 1169
    iget-object v8, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v8}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v8

    sget-object v9, Lcom/android/launcher3/folder/Folder;->KM:Landroid/graphics/Rect;

    invoke-virtual {v8, v9}, Lcom/android/launcher3/Workspace;->h(Landroid/graphics/Rect;)V

    .line 1172
    iget v8, v0, Lcom/android/launcher3/k;->uZ:I

    sub-int/2addr v8, v3

    div-int/lit8 v8, v8, 0x2

    .line 1173
    iget v0, v0, Lcom/android/launcher3/k;->va:I

    sub-int/2addr v0, v4

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v2, v8

    add-int/2addr v6, v2

    sub-int/2addr v5, v0

    add-int/2addr v7, v5

    int-to-float v2, v6

    .line 1206
    invoke-virtual {p0, v2}, Lcom/android/launcher3/folder/Folder;->setPivotX(F)V

    int-to-float v5, v7

    .line 1207
    invoke-virtual {p0, v5}, Lcom/android/launcher3/folder/Folder;->setPivotY(F)V

    .line 1209
    iget-object v6, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v6}, Lcom/android/launcher3/folder/FolderIcon;->getMeasuredWidth()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x3f800000    # 1.0f

    mul-float v2, v2, v7

    int-to-float v9, v3

    div-float/2addr v2, v9

    mul-float v6, v6, v2

    float-to-int v2, v6

    int-to-float v2, v2

    iput v2, p0, Lcom/android/launcher3/folder/Folder;->YQ:F

    .line 1211
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/FolderIcon;->getMeasuredHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float v5, v5, v7

    int-to-float v6, v4

    div-float/2addr v5, v6

    mul-float v2, v2, v5

    float-to-int v2, v2

    int-to-float v2, v2

    iput v2, p0, Lcom/android/launcher3/folder/Folder;->YR:F

    .line 1214
    iput v3, v1, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->width:I

    .line 1215
    iput v4, v1, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->height:I

    .line 1216
    iput v8, v1, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->x:I

    .line 1217
    iput v0, v1, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->y:I

    return-void
.end method


# virtual methods
.method protected J(I)Z
    .locals 1

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected M(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 749
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->pa:Z

    .line 751
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->pX()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 752
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0}, Lcom/android/launcher3/ExtendedEditText;->iu()V

    .line 755
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    if-eqz v0, :cond_1

    .line 757
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderIcon;->qn()V

    .line 763
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Lcom/android/launcher3/dragndrop/DragLayer;

    if-nez v0, :cond_2

    return-void

    .line 764
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/dragndrop/DragLayer;

    .line 767
    invoke-direct {p0, p1}, Lcom/android/launcher3/folder/Folder;->aI(Z)V

    const/16 p1, 0x20

    .line 771
    invoke-virtual {v0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->sendAccessibilityEvent(I)V

    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V
    .locals 0

    .line 1621
    iget p1, p2, Lcom/android/launcher3/aa;->tN:I

    iput p1, p3, Ldef/hl$f;->afm:I

    .line 1622
    iget p1, p2, Lcom/android/launcher3/aa;->tO:I

    iput p1, p3, Ldef/hl$f;->afn:I

    .line 1623
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/FolderPagedView;->getCurrentPage()I

    move-result p1

    iput p1, p3, Ldef/hl$f;->alG:I

    const/4 p1, 0x3

    .line 1624
    iput p1, p4, Ldef/hl$f;->containerType:I

    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V
    .locals 8

    .line 1026
    iget-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->LN:Z

    if-eqz v0, :cond_0

    const-string v0, "Launcher.Folder"

    const-string v1, "Deferred handling drop because waiting for uninstall."

    .line 1027
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1028
    new-instance v0, Lcom/android/launcher3/folder/Folder$4;

    move-object v2, v0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/android/launcher3/folder/Folder$4;-><init>(Lcom/android/launcher3/folder/Folder;Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V

    iput-object v0, p0, Lcom/android/launcher3/folder/Folder;->LM:Ljava/lang/Runnable;

    return-void

    .line 1037
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->LM:Ljava/lang/Runnable;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz p4, :cond_3

    if-eqz v0, :cond_2

    .line 1038
    iget-boolean p4, p0, Lcom/android/launcher3/folder/Folder;->LO:Z

    if-eqz p4, :cond_3

    :cond_2
    const/4 p4, 0x1

    goto :goto_1

    :cond_3
    const/4 p4, 0x0

    :goto_1
    const/4 v0, 0x0

    if-eqz p4, :cond_4

    .line 1042
    iget-boolean p2, p0, Lcom/android/launcher3/folder/Folder;->YN:Z

    if-eqz p2, :cond_6

    iget-boolean p2, p0, Lcom/android/launcher3/folder/Folder;->YP:Z

    if-nez p2, :cond_6

    if-eq p1, p0, :cond_6

    .line 1043
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->qj()V

    goto :goto_3

    .line 1047
    :cond_4
    iget-object v3, p2, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    check-cast v3, Lcom/android/launcher3/bb;

    .line 1048
    iget-object v4, p0, Lcom/android/launcher3/folder/Folder;->YK:Landroid/view/View;

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/android/launcher3/folder/Folder;->YK:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_5

    iget-object v4, p0, Lcom/android/launcher3/folder/Folder;->YK:Landroid/view/View;

    goto :goto_2

    :cond_5
    iget-object v4, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    .line 1049
    invoke-virtual {v4, v3}, Lcom/android/launcher3/folder/FolderPagedView;->h(Lcom/android/launcher3/bb;)Landroid/view/View;

    move-result-object v4

    .line 1050
    :goto_2
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getItemsInReadingOrder()Ljava/util/ArrayList;

    move-result-object v5

    .line 1051
    iget v3, v3, Lcom/android/launcher3/bb;->zh:I

    invoke-virtual {v5, v3, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 1052
    iget-object v3, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v5, v4}, Lcom/android/launcher3/folder/FolderPagedView;->a(Ljava/util/ArrayList;I)V

    .line 1053
    iput-boolean v1, p0, Lcom/android/launcher3/folder/Folder;->YJ:Z

    .line 1055
    new-instance v3, Lcom/android/launcher3/folder/Folder$c;

    invoke-direct {v3, p0}, Lcom/android/launcher3/folder/Folder$c;-><init>(Lcom/android/launcher3/folder/Folder;)V

    .line 1056
    :try_start_0
    iget-object v4, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v4, p2}, Lcom/android/launcher3/folder/FolderIcon;->e(Lcom/android/launcher3/m$a;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1057
    invoke-virtual {v3}, Lcom/android/launcher3/folder/Folder$c;->close()V

    :cond_6
    :goto_3
    if-eq p1, p0, :cond_8

    .line 1061
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yq:Lcom/android/launcher3/a;

    invoke-virtual {p1}, Lcom/android/launcher3/a;->gG()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 1062
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yq:Lcom/android/launcher3/a;

    invoke-virtual {p1}, Lcom/android/launcher3/a;->gF()V

    if-nez p4, :cond_7

    .line 1064
    iput-boolean v1, p0, Lcom/android/launcher3/folder/Folder;->YO:Z

    .line 1066
    :cond_7
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Ys:Lcom/android/launcher3/a;

    invoke-virtual {p1}, Lcom/android/launcher3/a;->gF()V

    .line 1067
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->qd()V

    .line 1071
    :cond_8
    iput-boolean v2, p0, Lcom/android/launcher3/folder/Folder;->YN:Z

    .line 1072
    iput-boolean v2, p0, Lcom/android/launcher3/folder/Folder;->YM:Z

    .line 1073
    iput-boolean v2, p0, Lcom/android/launcher3/folder/Folder;->YP:Z

    .line 1074
    iput-object v0, p0, Lcom/android/launcher3/folder/Folder;->YK:Landroid/view/View;

    .line 1078
    invoke-direct {p0}, Lcom/android/launcher3/folder/Folder;->qf()V

    .line 1082
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getItemCount()I

    move-result p1

    iget-object p2, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {p2}, Lcom/android/launcher3/folder/FolderPagedView;->qv()I

    move-result p2

    if-gt p1, p2, :cond_9

    .line 1084
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    const/4 p2, 0x4

    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    .line 1085
    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v1

    .line 1084
    invoke-virtual {p1, p2, v2, v1}, Lcom/android/launcher3/q;->a(IZLcom/android/launcher3/model/j;)V

    :cond_9
    if-nez p3, :cond_a

    .line 1088
    iget-boolean p1, p0, Lcom/android/launcher3/folder/Folder;->pa:Z

    if-nez p1, :cond_a

    .line 1090
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    const/16 p2, 0x1f4

    invoke-virtual {p1, p4, p2, v0}, Lcom/android/launcher3/Launcher;->a(ZILjava/lang/Runnable;)V

    :cond_a
    return-void

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_0
    move-exception p1

    move-object v0, p1

    .line 1055
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_4
    if-eqz v0, :cond_b

    .line 1057
    :try_start_2
    invoke-virtual {v3}, Lcom/android/launcher3/folder/Folder$c;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_5

    :catch_1
    move-exception p2

    invoke-virtual {v0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_5

    :cond_b
    invoke-virtual {v3}, Lcom/android/launcher3/folder/Folder$c;->close()V

    :goto_5
    throw p1
.end method

.method public a(Lcom/android/launcher3/bb;I)V
    .locals 10

    .line 1515
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/folder/FolderPagedView;->b(Lcom/android/launcher3/bb;I)Landroid/view/View;

    move-result-object v0

    .line 1516
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v2

    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget-wide v4, v1, Lcom/android/launcher3/q;->id:J

    iget v8, p1, Lcom/android/launcher3/bb;->tN:I

    iget v9, p1, Lcom/android/launcher3/bb;->tO:I

    const-wide/16 v6, 0x0

    move-object v3, p1

    invoke-virtual/range {v2 .. v9}, Lcom/android/launcher3/model/j;->b(Lcom/android/launcher3/aa;JJII)V

    .line 1519
    new-instance p1, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getItemsInReadingOrder()Ljava/util/ArrayList;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1520
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 1521
    invoke-virtual {p1, p2, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 1522
    iget-object p2, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p2, p1, v0}, Lcom/android/launcher3/folder/FolderPagedView;->a(Ljava/util/ArrayList;I)V

    const/4 p1, 0x1

    .line 1523
    iput-boolean p1, p0, Lcom/android/launcher3/folder/Folder;->YJ:Z

    return-void
.end method

.method public a(Lcom/android/launcher3/m$a;)V
    .locals 1

    const/4 v0, -0x1

    .line 877
    iput v0, p0, Lcom/android/launcher3/folder/Folder;->YG:I

    .line 878
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yq:Lcom/android/launcher3/a;

    invoke-virtual {v0}, Lcom/android/launcher3/a;->gF()V

    .line 881
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragView;->getDragRegionWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget p1, p1, Lcom/android/launcher3/m$a;->wh:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/android/launcher3/folder/Folder;->YT:I

    return-void
.end method

.method a(Lcom/android/launcher3/m$a;I)V
    .locals 7

    .line 908
    iget-object p2, p0, Lcom/android/launcher3/folder/Folder;->Ys:Lcom/android/launcher3/a;

    invoke-virtual {p2}, Lcom/android/launcher3/a;->gG()Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    :cond_0
    const/4 p2, 0x2

    .line 911
    new-array p2, p2, [F

    .line 912
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/folder/Folder;->a(Lcom/android/launcher3/m$a;[F)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/folder/Folder;->YF:I

    .line 914
    iget v0, p0, Lcom/android/launcher3/folder/Folder;->YF:I

    iget v1, p0, Lcom/android/launcher3/folder/Folder;->YG:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_1

    .line 915
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Ll:Lcom/android/launcher3/a;

    invoke-virtual {v0}, Lcom/android/launcher3/a;->gF()V

    .line 916
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Ll:Lcom/android/launcher3/a;

    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YX:Lcom/android/launcher3/aq;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/a;->a(Lcom/android/launcher3/aq;)V

    .line 917
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Ll:Lcom/android/launcher3/a;

    const-wide/16 v4, 0xfa

    invoke-virtual {v0, v4, v5}, Lcom/android/launcher3/a;->o(J)V

    .line 918
    iget v0, p0, Lcom/android/launcher3/folder/Folder;->YF:I

    iput v0, p0, Lcom/android/launcher3/folder/Folder;->YG:I

    .line 920
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wr:Lcom/android/launcher3/accessibility/c;

    if-eqz v0, :cond_1

    .line 921
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wr:Lcom/android/launcher3/accessibility/c;

    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v4, Lcom/android/launcher3/ba$q;->move_to_position:I

    new-array v5, v3, [Ljava/lang/Object;

    iget v6, p0, Lcom/android/launcher3/folder/Folder;->YF:I

    add-int/2addr v6, v3

    .line 922
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v2

    .line 921
    invoke-virtual {v1, v4, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/accessibility/c;->c(Ljava/lang/CharSequence;)V

    .line 926
    :cond_1
    aget p2, p2, v2

    .line 927
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderPagedView;->getNextPage()I

    move-result v0

    .line 929
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v1}, Lcom/android/launcher3/folder/FolderPagedView;->getCurrentCellLayout()Lcom/android/launcher3/CellLayout;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/CellLayout;->getCellWidth()I

    move-result v1

    int-to-float v1, v1

    const v4, 0x3ee66666    # 0.45f

    mul-float v1, v1, v4

    cmpg-float v4, p2, v1

    if-gez v4, :cond_2

    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    .line 932
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v1

    cmpl-float p2, p2, v5

    if-lez p2, :cond_3

    const/4 p2, 0x1

    goto :goto_1

    :cond_3
    const/4 p2, 0x0

    :goto_1
    if-lez v0, :cond_5

    .line 934
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    iget-boolean v1, v1, Lcom/android/launcher3/folder/FolderPagedView;->mIsRtl:Z

    if-eqz v1, :cond_4

    if-eqz p2, :cond_5

    goto :goto_2

    :cond_4
    if-eqz v4, :cond_5

    .line 935
    :goto_2
    invoke-direct {p0, v2, p1}, Lcom/android/launcher3/folder/Folder;->a(ILcom/android/launcher3/m$a;)V

    goto :goto_4

    .line 936
    :cond_5
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v1}, Lcom/android/launcher3/folder/FolderPagedView;->getPageCount()I

    move-result v1

    sub-int/2addr v1, v3

    if-ge v0, v1, :cond_7

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    iget-boolean v0, v0, Lcom/android/launcher3/folder/FolderPagedView;->mIsRtl:Z

    if-eqz v0, :cond_6

    if-eqz v4, :cond_7

    goto :goto_3

    :cond_6
    if-eqz p2, :cond_7

    .line 938
    :goto_3
    invoke-direct {p0, v3, p1}, Lcom/android/launcher3/folder/Folder;->a(ILcom/android/launcher3/m$a;)V

    goto :goto_4

    .line 940
    :cond_7
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yr:Lcom/android/launcher3/a;

    invoke-virtual {p1}, Lcom/android/launcher3/a;->gF()V

    .line 941
    iget p1, p0, Lcom/android/launcher3/folder/Folder;->YU:I

    const/4 p2, -0x1

    if-eq p1, p2, :cond_8

    .line 942
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/FolderPagedView;->qt()V

    .line 943
    iput p2, p0, Lcom/android/launcher3/folder/Folder;->YU:I

    :cond_8
    :goto_4
    return-void
.end method

.method public a(Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)V
    .locals 3

    .line 327
    iget-object p2, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    if-eq p2, p0, :cond_0

    return-void

    .line 331
    :cond_0
    iget-object p2, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YK:Landroid/view/View;

    invoke-virtual {p2, v0}, Lcom/android/launcher3/folder/FolderPagedView;->K(Landroid/view/View;)V

    .line 332
    iget-object p2, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    instance-of p2, p2, Lcom/android/launcher3/bb;

    const/4 v0, 0x1

    if-eqz p2, :cond_2

    .line 333
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YJ:Z

    .line 337
    new-instance p2, Lcom/android/launcher3/folder/Folder$c;

    invoke-direct {p2, p0}, Lcom/android/launcher3/folder/Folder$c;-><init>(Lcom/android/launcher3/folder/Folder;)V

    const/4 v1, 0x0

    .line 338
    :try_start_0
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget-object p1, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    check-cast p1, Lcom/android/launcher3/bb;

    invoke-virtual {v2, p1, v0}, Lcom/android/launcher3/q;->c(Lcom/android/launcher3/bb;Z)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 339
    invoke-virtual {p2}, Lcom/android/launcher3/folder/Folder$c;->close()V

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 337
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    if-eqz v1, :cond_1

    .line 339
    :try_start_2
    invoke-virtual {p2}, Lcom/android/launcher3/folder/Folder$c;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p2

    invoke-virtual {v1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Lcom/android/launcher3/folder/Folder$c;->close()V

    :goto_1
    throw p1

    .line 341
    :cond_2
    :goto_2
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YM:Z

    const/4 p1, 0x0

    .line 342
    iput-boolean p1, p0, Lcom/android/launcher3/folder/Folder;->YP:Z

    return-void
.end method

.method a(Lcom/android/launcher3/q;)V
    .locals 3

    .line 446
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    .line 447
    iget-object p1, p1, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    .line 448
    sget-object v0, Lcom/android/launcher3/folder/Folder;->YZ:Ljava/util/Comparator;

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 450
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/folder/FolderPagedView;->k(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p1

    .line 456
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/bb;

    .line 457
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    invoke-virtual {v2, v0, v1}, Lcom/android/launcher3/q;->c(Lcom/android/launcher3/bb;Z)V

    .line 458
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/launcher3/model/j;->n(Lcom/android/launcher3/aa;)V

    goto :goto_0

    .line 461
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    const/4 v0, 0x1

    if-nez p1, :cond_1

    .line 463
    new-instance p1, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    invoke-direct {p1, v1, v1}, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;-><init>(II)V

    .line 464
    iput-boolean v0, p1, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->VK:Z

    .line 465
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/Folder;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 467
    :cond_1
    invoke-direct {p0}, Lcom/android/launcher3/folder/Folder;->qh()V

    .line 469
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YJ:Z

    .line 470
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->qk()V

    .line 471
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    invoke-virtual {p1, p0}, Lcom/android/launcher3/q;->a(Lcom/android/launcher3/q$a;)V

    .line 473
    sget-object p1, Lcom/android/launcher3/folder/Folder;->Yo:Ljava/lang/String;

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget-object v0, v0, Lcom/android/launcher3/q;->title:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 474
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget-object v0, v0, Lcom/android/launcher3/q;->title:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/ExtendedEditText;->setText(Ljava/lang/CharSequence;)V

    .line 475
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/ExtendedEditText;->setHint(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 477
    :cond_2
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/android/launcher3/ExtendedEditText;->setText(Ljava/lang/CharSequence;)V

    .line 478
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    sget-object v0, Lcom/android/launcher3/folder/Folder;->Yp:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/ExtendedEditText;->setHint(Ljava/lang/CharSequence;)V

    .line 482
    :goto_1
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    new-instance v0, Lcom/android/launcher3/folder/Folder$13;

    invoke-direct {v0, p0}, Lcom/android/launcher3/folder/Folder$13;-><init>(Lcom/android/launcher3/folder/Folder;)V

    invoke-virtual {p1, v0}, Lcom/android/launcher3/folder/FolderIcon;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public a(Ljava/lang/CharSequence;)V
    .locals 0

    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/dragndrop/d;)Z
    .locals 4

    .line 298
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 299
    instance-of v1, v0, Lcom/android/launcher3/bb;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 300
    check-cast v0, Lcom/android/launcher3/bb;

    .line 302
    iget v0, v0, Lcom/android/launcher3/bb;->zh:I

    iput v0, p0, Lcom/android/launcher3/folder/Folder;->YH:I

    .line 303
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder;->YK:Landroid/view/View;

    .line 305
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/dragndrop/b$a;)V

    .line 306
    iget-boolean v0, p2, Lcom/android/launcher3/dragndrop/d;->VL:Z

    if-eqz v0, :cond_0

    .line 307
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->zS:Lcom/android/launcher3/dragndrop/b;

    new-instance v1, Lcom/android/launcher3/folder/Folder$11;

    iget-object v3, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-direct {v1, p0, v3, v2}, Lcom/android/launcher3/folder/Folder$11;-><init>(Lcom/android/launcher3/folder/Folder;Landroid/view/ViewGroup;I)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/dragndrop/b$a;)V

    .line 320
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    invoke-virtual {v0, p1, p0, p2}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Lcom/android/launcher3/l;Lcom/android/launcher3/dragndrop/d;)V

    :cond_1
    return v2
.end method

.method public animateOpen()V
    .locals 7

    .line 605
    iget v0, p0, Lcom/android/launcher3/folder/Folder;->mState:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/android/launcher3/folder/Folder;->mState:I

    if-eqz v0, :cond_0

    return-void

    .line 609
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/folder/Folder;->g(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/folder/Folder;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-eq v0, p0, :cond_1

    .line 612
    invoke-virtual {v0, v1}, Lcom/android/launcher3/folder/Folder;->close(Z)V

    .line 615
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    .line 618
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-nez v2, :cond_2

    .line 619
    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/DragLayer;->addView(Landroid/view/View;)V

    .line 620
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v2, p0}, Lcom/android/launcher3/dragndrop/b;->b(Lcom/android/launcher3/m;)V

    .line 628
    :cond_2
    iput-boolean v1, p0, Lcom/android/launcher3/folder/Folder;->pa:Z

    .line 630
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/FolderPagedView;->qu()V

    .line 631
    iget-boolean v2, p0, Lcom/android/launcher3/folder/Folder;->YM:Z

    const/4 v3, 0x0

    if-nez v2, :cond_3

    .line 633
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v2, v3}, Lcom/android/launcher3/folder/FolderPagedView;->as(I)V

    .line 639
    :cond_3
    iput-boolean v3, p0, Lcom/android/launcher3/folder/Folder;->YN:Z

    .line 642
    invoke-direct {p0}, Lcom/android/launcher3/folder/Folder;->qh()V

    .line 644
    new-instance v2, Ldef/gl;

    invoke-direct {v2}, Ldef/gl;-><init>()V

    .line 645
    new-instance v3, Lcom/android/launcher3/folder/b;

    invoke-direct {v3, p0, v1}, Lcom/android/launcher3/folder/b;-><init>(Lcom/android/launcher3/folder/Folder;Z)V

    .line 646
    invoke-virtual {v3}, Lcom/android/launcher3/folder/b;->ql()Landroid/animation/AnimatorSet;

    move-result-object v3

    .line 648
    new-instance v4, Lcom/android/launcher3/folder/Folder$15;

    invoke-direct {v4, p0}, Lcom/android/launcher3/folder/Folder$15;-><init>(Lcom/android/launcher3/folder/Folder;)V

    .line 654
    new-instance v5, Lcom/android/launcher3/folder/Folder$16;

    invoke-direct {v5, p0, v4}, Lcom/android/launcher3/folder/Folder$16;-><init>(Lcom/android/launcher3/folder/Folder;Ljava/lang/Runnable;)V

    invoke-virtual {v3, v5}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 680
    iget-object v4, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v4}, Lcom/android/launcher3/folder/FolderPagedView;->getPageCount()I

    move-result v4

    if-le v4, v1, :cond_5

    iget-object v4, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    const/4 v5, 0x4

    invoke-virtual {v4, v5}, Lcom/android/launcher3/q;->T(I)Z

    move-result v4

    if-nez v4, :cond_5

    .line 681
    iget-object v4, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v4}, Lcom/android/launcher3/folder/FolderPagedView;->getDesiredWidth()I

    move-result v4

    iget-object v5, p0, Lcom/android/launcher3/folder/Folder;->YD:Landroid/view/View;

    .line 682
    invoke-virtual {v5}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    sub-int/2addr v4, v5

    iget-object v5, p0, Lcom/android/launcher3/folder/Folder;->YD:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    sub-int/2addr v4, v5

    .line 684
    iget-object v5, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v5}, Lcom/android/launcher3/ExtendedEditText;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    iget-object v6, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v6}, Lcom/android/launcher3/ExtendedEditText;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    int-to-float v4, v4

    sub-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    .line 686
    iget-object v5, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    iget-object v6, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    iget-boolean v6, v6, Lcom/android/launcher3/folder/FolderPagedView;->mIsRtl:Z

    if-eqz v6, :cond_4

    neg-float v4, v4

    :cond_4
    invoke-virtual {v5, v4}, Lcom/android/launcher3/ExtendedEditText;->setTranslationX(F)V

    .line 687
    iget-object v4, p0, Lcom/android/launcher3/folder/Folder;->YC:Lcom/android/launcher3/pageindicators/PageIndicatorDots;

    invoke-virtual {v4}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->sd()V

    .line 691
    iget-boolean v4, p0, Lcom/android/launcher3/folder/Folder;->YM:Z

    xor-int/2addr v4, v1

    .line 692
    new-instance v5, Lcom/android/launcher3/folder/Folder$17;

    invoke-direct {v5, p0, v4}, Lcom/android/launcher3/folder/Folder$17;-><init>(Lcom/android/launcher3/folder/Folder;Z)V

    invoke-virtual {v3, v5}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    goto :goto_0

    .line 709
    :cond_5
    iget-object v4, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/android/launcher3/ExtendedEditText;->setTranslationX(F)V

    .line 712
    :goto_0
    iget-object v4, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    sget-object v5, Lcom/android/launcher3/Workspace$State;->NORMAL_REALLY_HIDDEN:Lcom/android/launcher3/Workspace$State;

    invoke-virtual {v4, v5, v1, v2}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/Workspace$State;ZLdef/gl;)Landroid/animation/Animator;

    move-result-object v1

    .line 713
    invoke-virtual {v1, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 714
    invoke-virtual {v1}, Landroid/animation/Animator;->start()V

    .line 715
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YC:Lcom/android/launcher3/pageindicators/PageIndicatorDots;

    invoke-virtual {v1}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->sc()V

    .line 716
    invoke-direct {p0, v3}, Lcom/android/launcher3/folder/Folder;->a(Landroid/animation/AnimatorSet;)V

    .line 717
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    sget-object v2, Lcom/android/launcher3/Launcher$State;->HIDDEN:Lcom/android/launcher3/Launcher$State;

    invoke-virtual {v1, v2}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/Launcher$State;)V

    .line 720
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v1}, Lcom/android/launcher3/dragndrop/b;->isDragging()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 721
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v1}, Lcom/android/launcher3/dragndrop/b;->ps()V

    .line 724
    :cond_6
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/FolderPagedView;->getNextPage()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/launcher3/folder/FolderPagedView;->bn(I)V

    const/16 v1, 0x20

    .line 728
    invoke-virtual {p0, v1}, Lcom/android/launcher3/folder/Folder;->sendAccessibilityEvent(I)V

    const/16 v1, 0x800

    .line 729
    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->sendAccessibilityEvent(I)V

    return-void
.end method

.method public au(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 1102
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->LN:Z

    .line 1103
    iput-boolean p1, p0, Lcom/android/launcher3/folder/Folder;->LO:Z

    .line 1104
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->LM:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 1105
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->LM:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method public b(Lcom/android/launcher3/bb;)V
    .locals 2

    const/4 v0, 0x1

    .line 1527
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YJ:Z

    .line 1528
    invoke-direct {p0, p1}, Lcom/android/launcher3/folder/Folder;->f(Lcom/android/launcher3/bb;)Landroid/view/View;

    move-result-object p1

    .line 1529
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v1, p1}, Lcom/android/launcher3/folder/FolderPagedView;->K(Landroid/view/View;)V

    .line 1530
    iget p1, p0, Lcom/android/launcher3/folder/Folder;->mState:I

    if-ne p1, v0, :cond_0

    .line 1531
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YI:Z

    goto :goto_0

    .line 1533
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->qi()V

    .line 1535
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getItemCount()I

    move-result p1

    if-gt p1, v0, :cond_2

    .line 1536
    iget-boolean p1, p0, Lcom/android/launcher3/folder/Folder;->pa:Z

    if-eqz p1, :cond_1

    .line 1537
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->close(Z)V

    goto :goto_1

    .line 1539
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->qj()V

    :cond_2
    :goto_1
    return-void
.end method

.method public b(Lcom/android/launcher3/m$a;)V
    .locals 1

    const/16 v0, 0xfa

    .line 897
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/folder/Folder;->a(Lcom/android/launcher3/m$a;I)V

    return-void
.end method

.method public be(I)V
    .locals 3

    .line 1293
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getItemsInReadingOrder()Ljava/util/ArrayList;

    move-result-object v0

    .line 1294
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v1, v0, p1}, Lcom/android/launcher3/folder/FolderPagedView;->a(Ljava/util/ArrayList;I)V

    const/4 p1, 0x1

    .line 1295
    iput-boolean p1, p0, Lcom/android/launcher3/folder/Folder;->YJ:Z

    return-void
.end method

.method public bf(I)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/android/launcher3/BubbleTextView;",
            ">;"
        }
    .end annotation

    .line 1584
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getItemsInReadingOrder()Ljava/util/ArrayList;

    move-result-object v0

    .line 1585
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v1}, Lcom/android/launcher3/folder/FolderPagedView;->getPageCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 1586
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 1587
    iget-object v3, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v3}, Lcom/android/launcher3/folder/FolderPagedView;->qv()I

    move-result v3

    if-ne p1, v1, :cond_0

    mul-int v1, v3, p1

    sub-int v1, v2, v1

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    mul-int p1, p1, v3

    add-int v2, p1, v1

    .line 1593
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1595
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_1
    if-ge p1, v2, :cond_1

    .line 1597
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/BubbleTextView;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_1
    return-object v3
.end method

.method public c(Landroid/graphics/Rect;)V
    .locals 2

    .line 1614
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/Folder;->getHitRect(Landroid/graphics/Rect;)V

    .line 1615
    iget v0, p1, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lcom/android/launcher3/folder/Folder;->YT:I

    sub-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->left:I

    .line 1616
    iget v0, p1, Landroid/graphics/Rect;->right:I

    iget v1, p0, Lcom/android/launcher3/folder/Folder;->YT:I

    add-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->right:I

    return-void
.end method

.method public c(Lcom/android/launcher3/m$a;)V
    .locals 2

    .line 997
    iget-boolean p1, p1, Lcom/android/launcher3/m$a;->wj:Z

    if-nez p1, :cond_0

    const-string p1, "Launcher.Folder"

    const-string v0, "onDragExit....setOnAlarmListener"

    .line 998
    invoke-static {p1, v0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 999
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yq:Lcom/android/launcher3/a;

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YY:Lcom/android/launcher3/aq;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/a;->a(Lcom/android/launcher3/aq;)V

    .line 1000
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yq:Lcom/android/launcher3/a;

    const-wide/16 v0, 0x190

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/a;->o(J)V

    .line 1002
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Ll:Lcom/android/launcher3/a;

    invoke-virtual {p1}, Lcom/android/launcher3/a;->gF()V

    .line 1004
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yr:Lcom/android/launcher3/a;

    invoke-virtual {p1}, Lcom/android/launcher3/a;->gF()V

    .line 1005
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->Ys:Lcom/android/launcher3/a;

    invoke-virtual {p1}, Lcom/android/launcher3/a;->gF()V

    .line 1006
    iget p1, p0, Lcom/android/launcher3/folder/Folder;->YU:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    .line 1007
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/FolderPagedView;->qt()V

    .line 1008
    iput v0, p0, Lcom/android/launcher3/folder/Folder;->YU:I

    :cond_1
    return-void
.end method

.method public d(Lcom/android/launcher3/bb;)V
    .locals 1

    .line 1504
    invoke-direct {p0, p1}, Lcom/android/launcher3/folder/Folder;->f(Lcom/android/launcher3/bb;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x4

    .line 1505
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public d(Lcom/android/launcher3/m$a;)Z
    .locals 2

    .line 868
    iget-object p1, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    .line 869
    iget p1, p1, Lcom/android/launcher3/aa;->ze:I

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    if-eq p1, v0, :cond_0

    const/4 v1, 0x6

    if-ne p1, v1, :cond_1

    .line 873
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->isFull()Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public e(Lcom/android/launcher3/bb;)V
    .locals 1

    .line 1509
    invoke-direct {p0, p1}, Lcom/android/launcher3/folder/Folder;->f(Lcom/android/launcher3/bb;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    .line 1510
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public e(Lcom/android/launcher3/m$a;)V
    .locals 14

    .line 1393
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    iget-object v0, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    instance-of v0, v0, Lcom/android/launcher3/folder/Folder;

    if-nez v0, :cond_0

    .line 1394
    new-instance v0, Lcom/android/launcher3/folder/Folder$7;

    invoke-direct {v0, p0}, Lcom/android/launcher3/folder/Folder$7;-><init>(Lcom/android/launcher3/folder/Folder;)V

    goto :goto_0

    :cond_0
    move-object v0, v2

    .line 1406
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    iget v3, p0, Lcom/android/launcher3/folder/Folder;->YH:I

    invoke-virtual {v1, v3}, Lcom/android/launcher3/folder/FolderPagedView;->bm(I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1408
    invoke-direct {p0, p1, v2}, Lcom/android/launcher3/folder/Folder;->a(Lcom/android/launcher3/m$a;[F)I

    move-result v1

    iput v1, p0, Lcom/android/launcher3/folder/Folder;->YF:I

    .line 1411
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YX:Lcom/android/launcher3/aq;

    iget-object v3, p0, Lcom/android/launcher3/folder/Folder;->Ll:Lcom/android/launcher3/a;

    invoke-interface {v1, v3}, Lcom/android/launcher3/aq;->a(Lcom/android/launcher3/a;)V

    .line 1413
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->Yr:Lcom/android/launcher3/a;

    invoke-virtual {v1}, Lcom/android/launcher3/a;->gF()V

    .line 1414
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->Ys:Lcom/android/launcher3/a;

    invoke-virtual {v1}, Lcom/android/launcher3/a;->gF()V

    .line 1416
    :cond_1
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v1}, Lcom/android/launcher3/folder/FolderPagedView;->qu()V

    .line 1418
    iget-object v1, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    instance-of v1, v1, Lcom/android/launcher3/widget/a;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    check-cast v1, Lcom/android/launcher3/widget/a;

    move-object v4, v1

    goto :goto_1

    :cond_2
    move-object v4, v2

    :goto_1
    if-eqz v4, :cond_3

    .line 1420
    iget-object v1, v4, Lcom/android/launcher3/widget/a;->afh:Lcom/android/launcher3/compat/q;

    invoke-virtual {v1}, Lcom/android/launcher3/compat/q;->oV()Lcom/android/launcher3/bb;

    move-result-object v1

    goto :goto_2

    :cond_3
    move-object v1, v2

    :goto_2
    const/4 v12, 0x1

    const/4 v13, 0x0

    if-eqz v4, :cond_4

    if-nez v1, :cond_4

    .line 1423
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget-wide v0, v0, Lcom/android/launcher3/q;->id:J

    iput-wide v0, v4, Lcom/android/launcher3/widget/a;->tH:J

    .line 1424
    iget v0, p0, Lcom/android/launcher3/folder/Folder;->YH:I

    iput v0, v4, Lcom/android/launcher3/widget/a;->zh:I

    .line 1426
    iget-object v3, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    iget-wide v5, v4, Lcom/android/launcher3/widget/a;->tH:J

    iget-wide v7, v4, Lcom/android/launcher3/widget/a;->tG:J

    const/4 v9, 0x0

    iget v10, v4, Lcom/android/launcher3/widget/a;->spanX:I

    iget v11, v4, Lcom/android/launcher3/widget/a;->spanY:I

    invoke-virtual/range {v3 .. v11}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/av;JJ[III)V

    .line 1428
    iput-boolean v13, p1, Lcom/android/launcher3/m$a;->wq:Z

    .line 1429
    iput-boolean v12, p0, Lcom/android/launcher3/folder/Folder;->YI:Z

    goto/16 :goto_6

    :cond_4
    if-eqz v1, :cond_5

    goto :goto_3

    .line 1434
    :cond_5
    iget-object v1, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    instance-of v1, v1, Lcom/android/launcher3/e;

    if-eqz v1, :cond_6

    .line 1436
    iget-object v1, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    check-cast v1, Lcom/android/launcher3/e;

    invoke-virtual {v1}, Lcom/android/launcher3/e;->gI()Lcom/android/launcher3/bb;

    move-result-object v1

    goto :goto_3

    .line 1439
    :cond_6
    iget-object v1, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    check-cast v1, Lcom/android/launcher3/bb;

    .line 1443
    :goto_3
    iget-boolean v3, p0, Lcom/android/launcher3/folder/Folder;->YL:Z

    if-eqz v3, :cond_8

    .line 1444
    iget-object v3, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    iget v4, p0, Lcom/android/launcher3/folder/Folder;->YH:I

    invoke-virtual {v3, v1, v4}, Lcom/android/launcher3/folder/FolderPagedView;->b(Lcom/android/launcher3/bb;I)Landroid/view/View;

    move-result-object v11

    .line 1448
    iget-object v3, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v3

    iget-object v4, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget-wide v5, v4, Lcom/android/launcher3/q;->id:J

    const-wide/16 v7, 0x0

    iget v9, v1, Lcom/android/launcher3/bb;->tN:I

    iget v10, v1, Lcom/android/launcher3/bb;->tO:I

    move-object v4, v1

    invoke-virtual/range {v3 .. v10}, Lcom/android/launcher3/model/j;->b(Lcom/android/launcher3/aa;JJII)V

    .line 1453
    iget-object v3, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    if-eq v3, p0, :cond_7

    .line 1454
    invoke-direct {p0}, Lcom/android/launcher3/folder/Folder;->qf()V

    .line 1456
    :cond_7
    iput-boolean v13, p0, Lcom/android/launcher3/folder/Folder;->YL:Z

    goto :goto_4

    .line 1458
    :cond_8
    iget-object v11, p0, Lcom/android/launcher3/folder/Folder;->YK:Landroid/view/View;

    .line 1459
    iget-object v3, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    iget v4, p0, Lcom/android/launcher3/folder/Folder;->YH:I

    invoke-virtual {v3, v11, v1, v4}, Lcom/android/launcher3/folder/FolderPagedView;->a(Landroid/view/View;Lcom/android/launcher3/bb;I)V

    .line 1462
    :goto_4
    iget-object v3, p1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v3}, Lcom/android/launcher3/dragndrop/DragView;->pz()Z

    move-result v3

    if-eqz v3, :cond_9

    .line 1465
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getScaleX()F

    move-result v3

    .line 1466
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getScaleY()F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    .line 1467
    invoke-virtual {p0, v5}, Lcom/android/launcher3/folder/Folder;->setScaleX(F)V

    .line 1468
    invoke-virtual {p0, v5}, Lcom/android/launcher3/folder/Folder;->setScaleY(F)V

    .line 1469
    iget-object v5, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v5}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v5

    iget-object v6, p1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v5, v6, v11, v0, v2}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;Landroid/view/View;Ljava/lang/Runnable;Landroid/view/View;)V

    .line 1471
    invoke-virtual {p0, v3}, Lcom/android/launcher3/folder/Folder;->setScaleX(F)V

    .line 1472
    invoke-virtual {p0, v4}, Lcom/android/launcher3/folder/Folder;->setScaleY(F)V

    goto :goto_5

    .line 1474
    :cond_9
    iput-boolean v13, p1, Lcom/android/launcher3/m$a;->wq:Z

    .line 1475
    invoke-virtual {v11, v13}, Landroid/view/View;->setVisibility(I)V

    .line 1478
    :goto_5
    iput-boolean v12, p0, Lcom/android/launcher3/folder/Folder;->YJ:Z

    .line 1479
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->qi()V

    .line 1482
    new-instance v0, Lcom/android/launcher3/folder/Folder$c;

    invoke-direct {v0, p0}, Lcom/android/launcher3/folder/Folder$c;-><init>(Lcom/android/launcher3/folder/Folder;)V

    .line 1483
    :try_start_0
    iget-object v3, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    invoke-virtual {v3, v1, v13}, Lcom/android/launcher3/q;->b(Lcom/android/launcher3/bb;Z)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1484
    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder$c;->close()V

    .line 1488
    :goto_6
    iput-boolean v13, p0, Lcom/android/launcher3/folder/Folder;->YM:Z

    .line 1490
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderPagedView;->getPageCount()I

    move-result v0

    if-le v0, v12, :cond_a

    .line 1492
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    const/4 v1, 0x4

    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v2

    invoke-virtual {v0, v1, v12, v2}, Lcom/android/launcher3/q;->a(IZLcom/android/launcher3/model/j;)V

    .line 1495
    :cond_a
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wr:Lcom/android/launcher3/accessibility/c;

    if-eqz v0, :cond_b

    .line 1496
    iget-object p1, p1, Lcom/android/launcher3/m$a;->wr:Lcom/android/launcher3/accessibility/c;

    sget v0, Lcom/android/launcher3/ba$q;->item_moved:I

    invoke-virtual {p1, v0}, Lcom/android/launcher3/accessibility/c;->aG(I)V

    :cond_b
    return-void

    :catchall_0
    move-exception p1

    goto :goto_7

    :catch_0
    move-exception p1

    move-object v2, p1

    .line 1482
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_7
    if-eqz v2, :cond_c

    .line 1484
    :try_start_2
    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder$c;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_8

    :catch_1
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_8

    :cond_c
    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder$c;->close()V

    :goto_8
    throw p1
.end method

.method public focusSearch(I)Landroid/view/View;
    .locals 2

    .line 435
    invoke-static {}, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p1}, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public getActiveTextView()Lcom/android/launcher3/ExtendedEditText;
    .locals 1

    .line 402
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->pX()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getFolderIcon()Lcom/android/launcher3/folder/FolderIcon;
    .locals 1

    .line 406
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    return-object v0
.end method

.method public getInfo()Lcom/android/launcher3/q;
    .locals 1

    .line 442
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    return-object v0
.end method

.method public getIntrinsicIconScaleFactor()F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public getItemCount()I
    .locals 1

    .line 1299
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderPagedView;->getItemCount()I

    move-result v0

    return v0
.end method

.method public getItemsInReadingOrder()Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    .line 1568
    iget-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YJ:Z

    if-eqz v0, :cond_0

    .line 1569
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yt:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1570
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    new-instance v1, Lcom/android/launcher3/folder/Folder$9;

    invoke-direct {v1, p0}, Lcom/android/launcher3/folder/Folder$9;-><init>(Lcom/android/launcher3/folder/Folder;)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/folder/FolderPagedView;->c(Lcom/android/launcher3/Workspace$c;)Landroid/view/View;

    const/4 v0, 0x0

    .line 1578
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YJ:Z

    .line 1580
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Yt:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getLogContainerType()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method public getPivotXForIconAnimation()F
    .locals 1

    .line 1221
    iget v0, p0, Lcom/android/launcher3/folder/Folder;->YQ:F

    return v0
.end method

.method public getPivotYForIconAnimation()F
    .locals 1

    .line 1225
    iget v0, p0, Lcom/android/launcher3/folder/Folder;->YR:F

    return v0
.end method

.method public hj()Z
    .locals 2

    .line 1145
    iget v0, p0, Lcom/android/launcher3/folder/Folder;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public hk()V
    .locals 1

    .line 347
    iget-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YL:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YM:Z

    if-eqz v0, :cond_0

    .line 348
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->qd()V

    :cond_0
    const/4 v0, 0x0

    .line 350
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YM:Z

    .line 351
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/b;->b(Lcom/android/launcher3/dragndrop/b$a;)V

    return-void
.end method

.method public hl()V
    .locals 2

    .line 1018
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Ll:Lcom/android/launcher3/a;

    invoke-virtual {v0}, Lcom/android/launcher3/a;->gG()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1019
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->Ll:Lcom/android/launcher3/a;

    invoke-virtual {v0}, Lcom/android/launcher3/a;->gF()V

    .line 1020
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YX:Lcom/android/launcher3/aq;

    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->Ll:Lcom/android/launcher3/a;

    invoke-interface {v0, v1}, Lcom/android/launcher3/aq;->a(Lcom/android/launcher3/a;)V

    :cond_0
    return-void
.end method

.method public ip()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public iq()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isDestroyed()Z
    .locals 1

    .line 1351
    iget-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->mDestroyed:Z

    return v0
.end method

.method public isFull()Z
    .locals 1

    .line 1151
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderPagedView;->isFull()Z

    move-result v0

    return v0
.end method

.method public iv()Z
    .locals 7

    .line 373
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0}, Lcom/android/launcher3/ExtendedEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 374
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/q;->setTitle(Ljava/lang/CharSequence;)V

    .line 375
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    invoke-virtual {v1, v2}, Lcom/android/launcher3/model/j;->m(Lcom/android/launcher3/aa;)V

    .line 377
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    sget-object v2, Lcom/android/launcher3/folder/Folder;->Yo:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v2, Lcom/android/launcher3/folder/Folder;->Yp:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1, v2}, Lcom/android/launcher3/ExtendedEditText;->setHint(Ljava/lang/CharSequence;)V

    const/16 v1, 0x20

    .line 381
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/android/launcher3/ba$q;->folder_renamed:I

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    invoke-virtual {v2, v3, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 379
    invoke-static {p0, v1, v0}, Lcom/android/launcher3/bf;->a(Landroid/view/View;ILjava/lang/String;)V

    .line 385
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0}, Lcom/android/launcher3/ExtendedEditText;->clearFocus()V

    .line 387
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0}, Lcom/android/launcher3/ExtendedEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0, v6, v6}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 388
    iput-boolean v6, p0, Lcom/android/launcher3/folder/Folder;->YS:Z

    return v4
.end method

.method public iw()V
    .locals 1

    const/4 v0, 0x0

    .line 1561
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->close(Z)V

    return-void
.end method

.method public mw()V
    .locals 1

    const/4 v0, 0x1

    .line 1097
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->LN:Z

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .line 422
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->requestFocus()Z

    .line 423
    invoke-super {p0}, Lcom/android/launcher3/AbstractFloatingView;->onAttachedToWindow()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 285
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 286
    instance-of v0, v0, Lcom/android/launcher3/bb;

    if-eqz v0, :cond_0

    .line 287
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Launcher;->onClick(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x6

    if-ne p2, p1, :cond_0

    .line 394
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {p1}, Lcom/android/launcher3/ExtendedEditText;->iu()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected onFinishInflate()V
    .locals 4

    .line 238
    invoke-super {p0}, Lcom/android/launcher3/AbstractFloatingView;->onFinishInflate()V

    .line 239
    sget v0, Lcom/android/launcher3/ba$j;->folder_content:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/folder/FolderPagedView;

    iput-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    .line 240
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/folder/FolderPagedView;->setFolder(Lcom/android/launcher3/folder/Folder;)V

    .line 242
    sget v0, Lcom/android/launcher3/ba$j;->folder_page_indicator:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;

    iput-object v0, p0, Lcom/android/launcher3/folder/Folder;->YC:Lcom/android/launcher3/pageindicators/PageIndicatorDots;

    .line 243
    sget v0, Lcom/android/launcher3/ba$j;->folder_name:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/ExtendedEditText;

    iput-object v0, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    .line 244
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/ExtendedEditText;->setOnBackKeyListener(Lcom/android/launcher3/ExtendedEditText$a;)V

    .line 245
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/ExtendedEditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 247
    sget-boolean v0, Lcom/android/launcher3/bf;->Jt:Z

    if-nez v0, :cond_0

    .line 250
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    new-instance v1, Lcom/android/launcher3/folder/Folder$1;

    invoke-direct {v1, p0}, Lcom/android/launcher3/folder/Folder$1;-><init>(Lcom/android/launcher3/folder/Folder;)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setCustomSelectionActionModeCallback(Landroid/view/ActionMode$Callback;)V

    .line 267
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/ExtendedEditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 268
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setSelectAllOnFocus(Z)V

    .line 269
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v2}, Lcom/android/launcher3/ExtendedEditText;->getInputType()I

    move-result v2

    const v3, -0x8001

    and-int/2addr v2, v3

    const v3, -0x80001

    and-int/2addr v2, v3

    or-int/lit16 v2, v2, 0x2000

    invoke-virtual {v0, v2}, Lcom/android/launcher3/ExtendedEditText;->setInputType(I)V

    .line 273
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->X(Z)V

    .line 275
    sget v0, Lcom/android/launcher3/ba$j;->folder_footer:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/folder/Folder;->YD:Landroid/view/View;

    const/4 v0, 0x0

    .line 280
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YD:Landroid/view/View;

    invoke-virtual {v1, v0, v0}, Landroid/view/View;->measure(II)V

    .line 281
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YD:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/folder/Folder;->YE:I

    return-void
.end method

.method public onFocusChange(Landroid/view/View;Z)V
    .locals 1

    .line 1603
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    if-ne p1, v0, :cond_1

    if-eqz p2, :cond_0

    .line 1605
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->pY()V

    goto :goto_0

    .line 1607
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {p1}, Lcom/android/launcher3/ExtendedEditText;->iu()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onItemsChanged(Z)V
    .locals 0

    .line 1556
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->qk()V

    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 293
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->je()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 294
    :cond_0
    new-instance v0, Lcom/android/launcher3/dragndrop/d;

    invoke-direct {v0}, Lcom/android/launcher3/dragndrop/d;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/folder/Folder;->a(Landroid/view/View;Lcom/android/launcher3/dragndrop/d;)Z

    move-result p1

    return p1
.end method

.method protected onMeasure(II)V
    .locals 7

    .line 1254
    invoke-direct {p0}, Lcom/android/launcher3/folder/Folder;->getContentAreaWidth()I

    move-result p1

    .line 1255
    invoke-direct {p0}, Lcom/android/launcher3/folder/Folder;->getContentAreaHeight()I

    move-result p2

    const/high16 v0, 0x40000000    # 2.0f

    .line 1257
    invoke-static {p1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 1258
    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 1260
    iget-object v3, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v3, p1, p2}, Lcom/android/launcher3/folder/FolderPagedView;->setFixedSize(II)V

    .line 1261
    iget-object v3, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v3, v1, v2}, Lcom/android/launcher3/folder/FolderPagedView;->measure(II)V

    .line 1263
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/FolderPagedView;->getChildCount()I

    move-result v2

    if-lez v2, :cond_0

    .line 1264
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/android/launcher3/folder/FolderPagedView;->bk(I)Lcom/android/launcher3/CellLayout;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->getCellWidth()I

    move-result v2

    iget-object v3, p0, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    .line 1265
    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v3

    iget v3, v3, Lcom/android/launcher3/k;->vy:I

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    .line 1266
    iget-object v3, p0, Lcom/android/launcher3/folder/Folder;->YD:Landroid/view/View;

    iget-object v4, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v4}, Lcom/android/launcher3/folder/FolderPagedView;->getPaddingLeft()I

    move-result v4

    add-int/2addr v4, v2

    iget-object v5, p0, Lcom/android/launcher3/folder/Folder;->YD:Landroid/view/View;

    .line 1267
    invoke-virtual {v5}, Landroid/view/View;->getPaddingTop()I

    move-result v5

    iget-object v6, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    .line 1268
    invoke-virtual {v6}, Lcom/android/launcher3/folder/FolderPagedView;->getPaddingRight()I

    move-result v6

    add-int/2addr v6, v2

    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YD:Landroid/view/View;

    .line 1269
    invoke-virtual {v2}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    .line 1266
    invoke-virtual {v3, v4, v5, v6, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 1271
    :cond_0
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YD:Landroid/view/View;

    iget v3, p0, Lcom/android/launcher3/folder/Folder;->YE:I

    .line 1272
    invoke-static {v3, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 1271
    invoke-virtual {v2, v1, v0}, Landroid/view/View;->measure(II)V

    .line 1274
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getPaddingRight()I

    move-result v1

    add-int/2addr v0, v1

    add-int/2addr v0, p1

    .line 1275
    invoke-direct {p0, p2}, Lcom/android/launcher3/folder/Folder;->bd(I)I

    move-result p1

    .line 1276
    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/folder/Folder;->setMeasuredDimension(II)V

    return-void
.end method

.method public pX()Z
    .locals 1

    .line 355
    iget-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YS:Z

    return v0
.end method

.method public pY()V
    .locals 1

    .line 359
    new-instance v0, Lcom/android/launcher3/folder/Folder$12;

    invoke-direct {v0, p0}, Lcom/android/launcher3/folder/Folder$12;-><init>(Lcom/android/launcher3/folder/Folder;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public qb()V
    .locals 1

    .line 733
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderPagedView;->qr()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/folder/Folder;->YH:I

    const/4 v0, 0x1

    .line 734
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YL:Z

    .line 735
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YM:Z

    .line 739
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/dragndrop/b$a;)V

    return-void
.end method

.method public qc()Z
    .locals 2

    .line 892
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public qd()V
    .locals 2

    .line 978
    iget-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->pa:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 979
    invoke-virtual {p0, v1}, Lcom/android/launcher3/folder/Folder;->close(Z)V

    .line 980
    iput-boolean v1, p0, Lcom/android/launcher3/folder/Folder;->YI:Z

    goto :goto_0

    .line 981
    :cond_0
    iget v0, p0, Lcom/android/launcher3/folder/Folder;->mState:I

    if-ne v0, v1, :cond_1

    .line 982
    iput-boolean v1, p0, Lcom/android/launcher3/folder/Folder;->YI:Z

    goto :goto_0

    .line 984
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/folder/Folder;->qi()V

    .line 985
    invoke-direct {p0}, Lcom/android/launcher3/folder/Folder;->qe()V

    :goto_0
    return-void
.end method

.method public qg()V
    .locals 1

    .line 1138
    iget-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YM:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 1139
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->YP:Z

    :cond_0
    return-void
.end method

.method public qi()V
    .locals 1

    const/4 v0, -0x1

    .line 1283
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->be(I)V

    return-void
.end method

.method qj()V
    .locals 2

    .line 1305
    new-instance v0, Lcom/android/launcher3/folder/Folder$5;

    invoke-direct {v0, p0}, Lcom/android/launcher3/folder/Folder$5;-><init>(Lcom/android/launcher3/folder/Folder;)V

    .line 1341
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v1}, Lcom/android/launcher3/folder/FolderPagedView;->getLastItem()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1343
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/folder/FolderIcon;->i(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 1345
    :cond_0
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :goto_0
    const/4 v0, 0x1

    .line 1347
    iput-boolean v0, p0, Lcom/android/launcher3/folder/Folder;->mDestroyed:Z

    return-void
.end method

.method public qk()V
    .locals 4

    .line 1357
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderPagedView;->getFirstItem()Landroid/view/View;

    move-result-object v0

    .line 1358
    iget-object v1, p0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v1}, Lcom/android/launcher3/folder/FolderPagedView;->getLastItem()Landroid/view/View;

    move-result-object v1

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 1360
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/launcher3/ExtendedEditText;->setNextFocusDownId(I)V

    .line 1361
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/launcher3/ExtendedEditText;->setNextFocusRightId(I)V

    .line 1362
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/launcher3/ExtendedEditText;->setNextFocusLeftId(I)V

    .line 1363
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/launcher3/ExtendedEditText;->setNextFocusUpId(I)V

    .line 1366
    iget-object v2, p0, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/launcher3/ExtendedEditText;->setNextFocusForwardId(I)V

    .line 1369
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/android/launcher3/folder/Folder;->setNextFocusDownId(I)V

    .line 1370
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/android/launcher3/folder/Folder;->setNextFocusRightId(I)V

    .line 1371
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/android/launcher3/folder/Folder;->setNextFocusLeftId(I)V

    .line 1372
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->setNextFocusUpId(I)V

    .line 1374
    new-instance v0, Lcom/android/launcher3/folder/Folder$6;

    invoke-direct {v0, p0, v1}, Lcom/android/launcher3/folder/Folder$6;-><init>(Lcom/android/launcher3/folder/Folder;Landroid/view/View;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/Folder;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_0
    return-void
.end method

.method public setDragController(Lcom/android/launcher3/dragndrop/b;)V
    .locals 0

    .line 410
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder;->zS:Lcom/android/launcher3/dragndrop/b;

    return-void
.end method

.method public setFolderIcon(Lcom/android/launcher3/folder/FolderIcon;)V
    .locals 0

    .line 414
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    return-void
.end method
