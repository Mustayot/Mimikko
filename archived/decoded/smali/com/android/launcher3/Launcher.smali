.class public abstract Lcom/android/launcher3/Launcher;
.super Lcom/android/launcher3/BaseActivity;
.source "Launcher.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;
.implements Lcom/android/launcher3/LauncherModel$b;
.implements Lcom/android/launcher3/ah;
.implements Lcom/android/launcher3/aj;
.implements Lcom/android/launcher3/dynamicui/d$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/Launcher$e;,
        Lcom/android/launcher3/Launcher$d;,
        Lcom/android/launcher3/Launcher$c;,
        Lcom/android/launcher3/Launcher$b;,
        Lcom/android/launcher3/Launcher$a;,
        Lcom/android/launcher3/Launcher$State;
    }
.end annotation


# static fields
.field private static final As:I = 0x1f4

.field protected static final Az:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/android/launcher3/i;",
            ">;"
        }
    .end annotation
.end field

.field static final LOGD:Z = false

.field public static final TAG:Ljava/lang/String; = "MimikkoLauncher"

.field static final zA:Ljava/lang/String; = "com.android.launcher3.intent.extra.shortcut.INGORE_LAUNCH_ANIMATION"

.field private static final zB:Ljava/lang/String; = "launcher.current_screen"

.field private static final zC:Ljava/lang/String; = "launcher.state"

.field private static final zD:Ljava/lang/String; = "launcher.request_args"

.field private static final zE:Ljava/lang/String; = "launcher.activity_result"

.field static final zF:Ljava/lang/String; = "launcher.apps_view_shown"

.field public static final zK:I = 0x1f4

.field private static final zL:I = 0x1f4

.field protected static final zM:I = 0x1f4

.field private static final zN:I = 0x5

.field protected static final zO:I = 0x1f4

.field public static final zk:Z = false

.field static final zl:Z = false

.field static final zm:Z = false

.field static final zn:Z = false

.field private static final zo:I = 0x1

.field private static final zp:I = 0x5

.field private static final zq:I = 0x9

.field private static final zr:I = 0xa

.field private static final zs:I = 0xb

.field private static final zt:I = 0xc

.field private static final zu:I = 0xd

.field private static final zv:I = 0xe

.field private static final zw:F = 1.3f

.field protected static final zx:I = 0x64

.field private static final zy:I = 0x20

.field private static final zz:I = 0x10


# instance fields
.field protected AA:Ljava/lang/Runnable;

.field final AB:Ljava/lang/Runnable;

.field private AC:Lcom/android/launcher3/util/ActivityResultInfo;

.field protected AD:Lcom/android/launcher3/util/PendingRequestArgs;

.field protected AE:F

.field public AF:Ldef/ha;

.field private AG:Z

.field private AH:Lcom/android/launcher3/Launcher$e;

.field protected AI:Lcom/android/launcher3/ag;

.field private final AJ:Landroid/content/BroadcastReceiver;

.field protected Aa:Landroid/view/View;

.field protected Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

.field protected Ac:Lcom/android/launcher3/allapps/d;

.field protected Ad:Lcom/android/launcher3/widget/WidgetsContainerView;

.field private Ae:Lcom/android/launcher3/Launcher$State;

.field private Af:Landroid/text/SpannableStringBuilder;

.field Ag:Z

.field private Ah:Z

.field private final Ai:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private final Aj:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private Ak:Lcom/android/launcher3/util/ah;

.field private Al:Lcom/android/launcher3/LauncherModel;

.field private Am:Lcom/android/launcher3/model/j;

.field private An:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

.field protected Ao:Z

.field private Ap:Landroid/animation/ObjectAnimator;

.field private Aq:Z

.field private Ar:Lcom/android/launcher3/popup/a;

.field private final At:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private Au:Landroid/content/SharedPreferences;

.field private Av:Z

.field protected Aw:Lcom/android/launcher3/BubbleTextView;

.field protected Ax:Z

.field private Ay:Z

.field protected final mHandler:Landroid/os/Handler;

.field private mOrientation:I

.field private mPaused:Z

.field protected pI:Lcom/android/launcher3/dragndrop/DragLayer;

.field private pk:Lcom/android/launcher3/t;

.field private rU:Lcom/android/launcher3/DropTargetBar;

.field private zG:Z

.field protected zH:Lcom/android/launcher3/Launcher$State;

.field protected zI:Ldef/ayb;

.field private zJ:Z

.field private final zP:Lcom/android/launcher3/dynamicui/b;

.field protected zQ:Lcom/android/launcher3/Workspace;

.field private zR:Landroid/view/View;

.field protected zS:Lcom/android/launcher3/dragndrop/b;

.field public zT:Landroid/view/View;

.field private zU:Lcom/android/launcher3/compat/b;

.field private zV:Lcom/android/launcher3/ae;

.field private final zW:[I

.field protected zX:Lcom/android/launcher3/Hotseat;

.field protected zY:Landroid/view/ViewGroup;

.field private zZ:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 345
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/launcher3/Launcher;->Az:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 169
    invoke-direct {p0}, Lcom/android/launcher3/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 223
    iput-boolean v0, p0, Lcom/android/launcher3/Launcher;->zG:Z

    .line 237
    sget-object v1, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    iput-object v1, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    .line 253
    new-instance v1, Lcom/android/launcher3/dynamicui/b;

    invoke-direct {v1}, Lcom/android/launcher3/dynamicui/b;-><init>()V

    iput-object v1, p0, Lcom/android/launcher3/Launcher;->zP:Lcom/android/launcher3/dynamicui/b;

    const/4 v1, 0x2

    .line 267
    new-array v1, v1, [I

    iput-object v1, p0, Lcom/android/launcher3/Launcher;->zW:[I

    .line 296
    sget-object v1, Lcom/android/launcher3/Launcher$State;->NONE:Lcom/android/launcher3/Launcher$State;

    iput-object v1, p0, Lcom/android/launcher3/Launcher;->Ae:Lcom/android/launcher3/Launcher$State;

    const/4 v1, 0x0

    .line 298
    iput-object v1, p0, Lcom/android/launcher3/Launcher;->Af:Landroid/text/SpannableStringBuilder;

    const/4 v1, 0x1

    .line 300
    iput-boolean v1, p0, Lcom/android/launcher3/Launcher;->Ag:Z

    .line 303
    iput-boolean v1, p0, Lcom/android/launcher3/Launcher;->mPaused:Z

    .line 306
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/launcher3/Launcher;->Ai:Ljava/util/ArrayList;

    .line 307
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/launcher3/Launcher;->Aj:Ljava/util/ArrayList;

    .line 314
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Lcom/android/launcher3/Launcher;->mHandler:Landroid/os/Handler;

    .line 315
    iput-boolean v0, p0, Lcom/android/launcher3/Launcher;->Ao:Z

    .line 326
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/launcher3/Launcher;->At:Ljava/util/ArrayList;

    .line 359
    new-instance v1, Lcom/android/launcher3/Launcher$1;

    invoke-direct {v1, p0}, Lcom/android/launcher3/Launcher$1;-><init>(Lcom/android/launcher3/Launcher;)V

    iput-object v1, p0, Lcom/android/launcher3/Launcher;->AB:Ljava/lang/Runnable;

    const/4 v1, 0x0

    .line 376
    iput v1, p0, Lcom/android/launcher3/Launcher;->AE:F

    .line 379
    iput-boolean v0, p0, Lcom/android/launcher3/Launcher;->AG:Z

    .line 1694
    new-instance v0, Lcom/android/launcher3/Launcher$5;

    invoke-direct {v0, p0}, Lcom/android/launcher3/Launcher$5;-><init>(Lcom/android/launcher3/Launcher;)V

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->AJ:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method public static S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;
    .locals 1

    .line 4322
    instance-of v0, p0, Lcom/android/launcher3/Launcher;

    if-eqz v0, :cond_0

    .line 4323
    check-cast p0, Lcom/android/launcher3/Launcher;

    return-object p0

    .line 4325
    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/Launcher;

    return-object p0
.end method

.method private a(ILandroid/content/Intent;ILcom/android/launcher3/util/PendingRequestArgs;)J
    .locals 11

    .line 727
    iget-wide v0, p4, Lcom/android/launcher3/util/PendingRequestArgs;->tG:J

    .line 728
    iget-wide v2, p4, Lcom/android/launcher3/util/PendingRequestArgs;->tH:J

    const-wide/16 v4, -0x64

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    .line 731
    iget-wide v0, p4, Lcom/android/launcher3/util/PendingRequestArgs;->tG:J

    invoke-direct {p0, v0, v1}, Lcom/android/launcher3/Launcher;->p(J)J

    move-result-wide v0

    :cond_0
    const/4 v2, 0x1

    if-eq p1, v2, :cond_2

    const/4 p2, 0x5

    if-eq p1, p2, :cond_1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 p1, 0x0

    .line 742
    invoke-direct {p0, p3, p1}, Lcom/android/launcher3/Launcher;->r(II)Lcom/android/launcher3/af;

    goto :goto_0

    :pswitch_1
    const/4 p1, 0x4

    .line 747
    invoke-direct {p0, p3, p1}, Lcom/android/launcher3/Launcher;->r(II)Lcom/android/launcher3/af;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 750
    iget-object p2, p0, Lcom/android/launcher3/Launcher;->zU:Lcom/android/launcher3/compat/b;

    .line 751
    invoke-virtual {p2, p3}, Lcom/android/launcher3/compat/b;->aU(I)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 753
    new-instance p3, Lcom/android/launcher3/widget/WidgetAddFlowHandler;

    invoke-direct {p3, p2}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;-><init>(Landroid/appwidget/AppWidgetProviderInfo;)V

    const/16 p2, 0xd

    .line 754
    invoke-virtual {p3, p0, p1, p2}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->a(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/af;I)Z

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 739
    invoke-virtual {p0, p3, p4, p1, p1}, Lcom/android/launcher3/Launcher;->a(ILcom/android/launcher3/aa;Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;)V

    goto :goto_0

    .line 736
    :cond_2
    iget-wide v4, p4, Lcom/android/launcher3/util/PendingRequestArgs;->tH:J

    iget v8, p4, Lcom/android/launcher3/util/PendingRequestArgs;->tN:I

    iget v9, p4, Lcom/android/launcher3/util/PendingRequestArgs;->tO:I

    move-object v2, p0

    move-object v3, p2

    move-wide v6, v0

    move-object v10, p4

    invoke-direct/range {v2 .. v10}, Lcom/android/launcher3/Launcher;->a(Landroid/content/Intent;JJIILcom/android/launcher3/util/PendingRequestArgs;)V

    :cond_3
    :goto_0
    return-wide v0

    :pswitch_data_0
    .packed-switch 0xc
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic a(Lcom/android/launcher3/Launcher;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/android/launcher3/Launcher;->Ap:Landroid/animation/ObjectAnimator;

    return-object p1
.end method

.method private a(Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/af;)V
    .locals 0

    .line 1688
    invoke-virtual {p1, p2}, Landroid/appwidget/AppWidgetHostView;->setTag(Ljava/lang/Object;)V

    .line 1689
    invoke-virtual {p2, p0, p1}, Lcom/android/launcher3/af;->a(Lcom/android/launcher3/Launcher;Landroid/appwidget/AppWidgetHostView;)V

    const/4 p2, 0x1

    .line 1690
    invoke-virtual {p1, p2}, Landroid/appwidget/AppWidgetHostView;->setFocusable(Z)V

    .line 1691
    iget-object p2, p0, Lcom/android/launcher3/Launcher;->AF:Ldef/ha;

    invoke-virtual {p1, p2}, Landroid/appwidget/AppWidgetHostView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method private a(Landroid/content/Intent;JJIILcom/android/launcher3/util/PendingRequestArgs;)V
    .locals 22

    move-object/from16 v0, p0

    move-wide/from16 v11, p2

    move-object/from16 v3, p8

    .line 1566
    invoke-virtual/range {p8 .. p8}, Lcom/android/launcher3/util/PendingRequestArgs;->getRequestCode()I

    move-result v4

    const/4 v13, 0x1

    if-ne v4, v13, :cond_c

    .line 1567
    invoke-virtual/range {p8 .. p8}, Lcom/android/launcher3/util/PendingRequestArgs;->sY()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v4

    if-nez v4, :cond_0

    goto/16 :goto_5

    .line 1571
    :cond_0
    iget-object v15, v0, Lcom/android/launcher3/Launcher;->zW:[I

    move-wide/from16 v9, p4

    .line 1572
    invoke-virtual {v0, v11, v12, v9, v10}, Lcom/android/launcher3/Launcher;->c(JJ)Lcom/android/launcher3/CellLayout;

    move-result-object v14

    .line 1575
    sget-boolean v4, Lcom/android/launcher3/bf;->Jq:Z

    const-wide/16 v5, 0x0

    if-eqz v4, :cond_1

    .line 1577
    invoke-static/range {p1 .. p1}, Lcom/android/launcher3/compat/l;->getPinItemRequest(Landroid/content/Intent;)Landroid/content/pm/LauncherApps$PinItemRequest;

    move-result-object v4

    .line 1576
    invoke-static {v0, v4, v5, v6}, Lcom/android/launcher3/compat/l;->a(Landroid/content/Context;Landroid/content/pm/LauncherApps$PinItemRequest;J)Lcom/android/launcher3/bb;

    move-result-object v4

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    const/4 v8, 0x0

    if-nez v4, :cond_5

    .line 1582
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v4

    iget-object v7, v3, Lcom/android/launcher3/util/PendingRequestArgs;->yl:Landroid/os/UserHandle;

    invoke-virtual {v4, v7}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1583
    invoke-static/range {p0 .. p1}, Lcom/android/launcher3/InstallShortcutReceiver;->e(Landroid/content/Context;Landroid/content/Intent;)Lcom/android/launcher3/bb;

    move-result-object v7

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    :goto_1
    if-nez v7, :cond_3

    const-string v1, "MimikkoLauncher"

    const-string v2, "Unable to parse a valid custom shortcut result"

    .line 1586
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1588
    :cond_3
    new-instance v4, Lcom/android/launcher3/util/t;

    invoke-direct {v4, v0}, Lcom/android/launcher3/util/t;-><init>(Landroid/content/Context;)V

    iget-object v13, v7, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    .line 1589
    invoke-virtual/range {p8 .. p8}, Lcom/android/launcher3/util/PendingRequestArgs;->sY()Landroid/content/Intent;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 1588
    invoke-virtual {v4, v13, v5}, Lcom/android/launcher3/util/t;->b(Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v1, "MimikkoLauncher"

    .line 1591
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Ignoring malicious intent "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v7, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    invoke-virtual {v3, v8}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4
    move-object v13, v7

    const-wide/16 v4, 0x0

    goto :goto_2

    :cond_5
    move-object v13, v4

    move-wide v4, v5

    :goto_2
    cmp-long v6, v11, v4

    if-gez v6, :cond_a

    .line 1598
    invoke-virtual {v0, v13}, Lcom/android/launcher3/Launcher;->c(Lcom/android/launcher3/bb;)Landroid/view/View;

    move-result-object v7

    if-ltz p6, :cond_8

    if-ltz p7, :cond_8

    .line 1602
    aput p6, v15, v8

    const/4 v1, 0x1

    .line 1603
    aput p7, v15, v1

    .line 1607
    iget-object v1, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    const/16 v16, 0x0

    const/16 v17, 0x1

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v2, v7

    move-wide/from16 v3, p2

    move-object v5, v14

    move-object v6, v15

    move-object/from16 v21, v7

    move/from16 v7, v16

    move/from16 v8, v17

    move-object/from16 v9, v18

    move-object/from16 v10, v19

    invoke-virtual/range {v1 .. v10}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;JLcom/android/launcher3/CellLayout;[IFZLcom/android/launcher3/dragndrop/DragView;Ljava/lang/Runnable;)Z

    move-result v1

    if-eqz v1, :cond_6

    return-void

    .line 1611
    :cond_6
    new-instance v1, Lcom/android/launcher3/m$a;

    invoke-direct {v1}, Lcom/android/launcher3/m$a;-><init>()V

    .line 1612
    iput-object v13, v1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    .line 1613
    iget-object v2, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    const/16 v18, 0x0

    const/16 v20, 0x1

    move-object v3, v14

    move-object v14, v2

    move-object v2, v15

    move-object/from16 v15, v21

    move-object/from16 v16, v3

    move-object/from16 v17, v2

    move-object/from16 v19, v1

    invoke-virtual/range {v14 .. v20}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Lcom/android/launcher3/CellLayout;[IFLcom/android/launcher3/m$a;Z)Z

    move-result v1

    if-eqz v1, :cond_7

    return-void

    :cond_7
    const/4 v1, 0x1

    const/4 v4, 0x1

    goto :goto_3

    :cond_8
    move-object/from16 v21, v7

    move-object v3, v14

    move-object v2, v15

    const/4 v1, 0x1

    .line 1618
    invoke-virtual {v3, v2, v1, v1}, Lcom/android/launcher3/CellLayout;->a([III)Z

    move-result v4

    :goto_3
    if-nez v4, :cond_9

    .line 1622
    iget-object v1, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1, v3}, Lcom/android/launcher3/Workspace;->D(Landroid/view/View;)V

    return-void

    .line 1626
    :cond_9
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v3

    const/4 v4, 0x0

    aget v7, v2, v4

    aget v8, v2, v1

    move-object v1, v3

    move-object v2, v13

    move-wide/from16 v3, p2

    move-wide/from16 v5, p4

    invoke-virtual/range {v1 .. v8}, Lcom/android/launcher3/model/j;->d(Lcom/android/launcher3/aa;JJII)V

    .line 1627
    iget-object v1, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    move-object/from16 v2, v21

    invoke-virtual {v1, v2, v13}, Lcom/android/launcher3/Workspace;->b(Landroid/view/View;Lcom/android/launcher3/aa;)V

    goto :goto_4

    :cond_a
    const/4 v4, 0x0

    .line 1630
    invoke-virtual {v0, v11, v12}, Lcom/android/launcher3/Launcher;->q(J)Lcom/android/launcher3/folder/FolderIcon;

    move-result-object v1

    if-eqz v1, :cond_b

    .line 1632
    invoke-virtual {v1}, Lcom/android/launcher3/folder/FolderIcon;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/q;

    .line 1633
    iget v2, v3, Lcom/android/launcher3/util/PendingRequestArgs;->zh:I

    invoke-virtual {v1, v13, v2, v4}, Lcom/android/launcher3/q;->a(Lcom/android/launcher3/bb;IZ)V

    goto :goto_4

    :cond_b
    const-string v1, "MimikkoLauncher"

    .line 1635
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not find folder with id "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " to add shortcut."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4
    return-void

    :cond_c
    :goto_5
    return-void
.end method

.method private a(Landroid/content/Intent;Landroid/os/Bundle;Lcom/android/launcher3/aa;)V
    .locals 8

    .line 2837
    :try_start_0
    invoke-static {}, Landroid/os/StrictMode;->getVmPolicy()Landroid/os/StrictMode$VmPolicy;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2842
    :try_start_1
    new-instance v1, Landroid/os/StrictMode$VmPolicy$Builder;

    invoke-direct {v1}, Landroid/os/StrictMode$VmPolicy$Builder;-><init>()V

    invoke-virtual {v1}, Landroid/os/StrictMode$VmPolicy$Builder;->detectAll()Landroid/os/StrictMode$VmPolicy$Builder;

    move-result-object v1

    .line 2843
    invoke-virtual {v1}, Landroid/os/StrictMode$VmPolicy$Builder;->penaltyLog()Landroid/os/StrictMode$VmPolicy$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/StrictMode$VmPolicy$Builder;->build()Landroid/os/StrictMode$VmPolicy;

    move-result-object v1

    .line 2842
    invoke-static {v1}, Landroid/os/StrictMode;->setVmPolicy(Landroid/os/StrictMode$VmPolicy;)V

    .line 2845
    iget v1, p3, Lcom/android/launcher3/aa;->ze:I

    const/4 v2, 0x6

    if-ne v1, v2, :cond_0

    .line 2846
    move-object v1, p3

    check-cast v1, Lcom/android/launcher3/bb;

    invoke-virtual {v1}, Lcom/android/launcher3/bb;->mu()Ljava/lang/String;

    move-result-object v4

    .line 2847
    invoke-virtual {p1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v3

    .line 2848
    invoke-static {p0}, Lcom/android/launcher3/shortcuts/a;->aM(Landroid/content/Context;)Lcom/android/launcher3/shortcuts/a;

    move-result-object v2

    iget-object v7, p3, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    move-object v5, p1

    move-object v6, p2

    invoke-virtual/range {v2 .. v7}, Lcom/android/launcher3/shortcuts/a;->a(Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;Landroid/os/Bundle;Landroid/os/UserHandle;)V

    goto :goto_0

    .line 2852
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/Launcher;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2855
    :goto_0
    :try_start_2
    invoke-static {v0}, Landroid/os/StrictMode;->setVmPolicy(Landroid/os/StrictMode$VmPolicy;)V

    goto :goto_1

    :catchall_0
    move-exception p2

    invoke-static {v0}, Landroid/os/StrictMode;->setVmPolicy(Landroid/os/StrictMode$VmPolicy;)V

    .line 2856
    throw p2
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p2

    .line 2861
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "android.intent.action.CALL"

    .line 2862
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "android.permission.CALL_PHONE"

    .line 2863
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    const/16 p2, 0xe

    .line 2867
    invoke-static {p2, p1, p3}, Lcom/android/launcher3/util/PendingRequestArgs;->a(ILandroid/content/Intent;Lcom/android/launcher3/aa;)Lcom/android/launcher3/util/PendingRequestArgs;

    move-result-object p1

    .line 2866
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/util/PendingRequestArgs;)V

    const-string p1, "android.permission.CALL_PHONE"

    .line 2868
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/Launcher;->requestPermissions([Ljava/lang/String;I)V

    :goto_1
    return-void

    .line 2872
    :cond_1
    throw p2
.end method

.method private a(Landroid/view/View;Ljava/lang/String;)V
    .locals 1

    .line 2610
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/aa;

    .line 2611
    invoke-static {p2}, Lcom/android/launcher3/util/t;->aN(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 2612
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Landroid/content/Intent;Lcom/android/launcher3/aa;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 2613
    instance-of p2, p1, Lcom/android/launcher3/BubbleTextView;

    if-eqz p2, :cond_0

    .line 2614
    check-cast p1, Lcom/android/launcher3/BubbleTextView;

    iput-object p1, p0, Lcom/android/launcher3/Launcher;->Aw:Lcom/android/launcher3/BubbleTextView;

    .line 2615
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->Aw:Lcom/android/launcher3/BubbleTextView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/android/launcher3/BubbleTextView;->setStayPressed(Z)V

    :cond_0
    return-void
.end method

.method private a(Landroid/view/View;Ljava/lang/String;Z)V
    .locals 2

    if-eqz p3, :cond_0

    .line 2587
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Ljava/lang/String;)V

    return-void

    .line 2590
    :cond_0
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v0, Lcom/android/launcher3/ba$q;->abandoned_promises_title:I

    .line 2591
    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    sget v0, Lcom/android/launcher3/ba$q;->abandoned_promise_explanation:I

    .line 2592
    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    sget v0, Lcom/android/launcher3/ba$q;->abandoned_search:I

    new-instance v1, Lcom/android/launcher3/Launcher$14;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/launcher3/Launcher$14;-><init>(Lcom/android/launcher3/Launcher;Landroid/view/View;Ljava/lang/String;)V

    .line 2593
    invoke-virtual {p3, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget p3, Lcom/android/launcher3/ba$q;->abandoned_clean_this:I

    new-instance v0, Lcom/android/launcher3/Launcher$13;

    invoke-direct {v0, p0, p2}, Lcom/android/launcher3/Launcher$13;-><init>(Lcom/android/launcher3/Launcher;Ljava/lang/String;)V

    .line 2599
    invoke-virtual {p1, p3, v0}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 2606
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/Launcher;Landroid/view/View;Ljava/lang/String;)V
    .locals 0

    .line 169
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/android/launcher3/widget/a;)V
    .locals 2

    .line 2297
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_SHORTCUT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/android/launcher3/widget/a;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x1

    .line 2298
    invoke-static {v1, v0, p1}, Lcom/android/launcher3/util/PendingRequestArgs;->a(ILandroid/content/Intent;Lcom/android/launcher3/aa;)Lcom/android/launcher3/util/PendingRequestArgs;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/util/PendingRequestArgs;)V

    .line 2299
    iget-object p1, p1, Lcom/android/launcher3/widget/a;->afh:Lcom/android/launcher3/compat/q;

    invoke-virtual {p1, p0, v1}, Lcom/android/launcher3/compat/q;->c(Landroid/app/Activity;I)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 2300
    invoke-direct {p0, v1, p1, v0}, Lcom/android/launcher3/Launcher;->b(IILandroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method private aa(Z)V
    .locals 1

    .line 2216
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jF()Z

    move-result v0

    .line 2217
    iput-boolean p1, p0, Lcom/android/launcher3/Launcher;->Ag:Z

    .line 2218
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jF()Z

    move-result p1

    if-eq v0, p1, :cond_0

    .line 2219
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jH()V

    :cond_0
    return-void
.end method

.method public static ay(Ljava/lang/String;)Lcom/android/launcher3/i;
    .locals 1

    .line 4314
    sget-object v0, Lcom/android/launcher3/Launcher;->Az:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/i;

    return-object p0
.end method

.method private b(IILandroid/content/Intent;)V
    .locals 16

    move-object/from16 v6, p0

    move/from16 v0, p1

    move/from16 v2, p2

    move-object/from16 v1, p3

    .line 768
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/Launcher;->jG()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 770
    new-instance v3, Lcom/android/launcher3/util/ActivityResultInfo;

    invoke-direct {v3, v0, v2, v1}, Lcom/android/launcher3/util/ActivityResultInfo;-><init>(IILandroid/content/Intent;)V

    iput-object v3, v6, Lcom/android/launcher3/Launcher;->AC:Lcom/android/launcher3/util/ActivityResultInfo;

    return-void

    :cond_0
    const/4 v3, 0x0

    .line 773
    iput-object v3, v6, Lcom/android/launcher3/Launcher;->AC:Lcom/android/launcher3/util/ActivityResultInfo;

    .line 776
    iget-object v4, v6, Lcom/android/launcher3/Launcher;->AD:Lcom/android/launcher3/util/PendingRequestArgs;

    .line 777
    invoke-virtual {v6, v3}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/util/PendingRequestArgs;)V

    if-nez v4, :cond_1

    return-void

    .line 782
    :cond_1
    invoke-virtual {v4}, Lcom/android/launcher3/util/PendingRequestArgs;->sX()I

    move-result v3

    .line 784
    new-instance v5, Lcom/android/launcher3/Launcher$12;

    invoke-direct {v5, v6, v2}, Lcom/android/launcher3/Launcher$12;-><init>(Lcom/android/launcher3/Launcher;I)V

    const/16 v7, 0xb

    const/16 v8, 0x1f4

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, -0x1

    if-ne v0, v7, :cond_5

    if-eqz v1, :cond_2

    const-string v0, "appWidgetId"

    .line 795
    invoke-virtual {v1, v0, v11}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    move v1, v0

    goto :goto_0

    :cond_2
    const/4 v1, -0x1

    :goto_0
    if-nez v2, :cond_3

    .line 797
    invoke-virtual {v6, v10, v1, v4}, Lcom/android/launcher3/Launcher;->a(IILcom/android/launcher3/util/PendingRequestArgs;)V

    .line 798
    iget-object v0, v6, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, v9, v5, v8, v10}, Lcom/android/launcher3/Workspace;->a(ZLjava/lang/Runnable;IZ)V

    goto :goto_1

    :cond_3
    if-ne v2, v11, :cond_4

    const/4 v3, 0x0

    .line 803
    invoke-virtual {v4}, Lcom/android/launcher3/util/PendingRequestArgs;->sW()Lcom/android/launcher3/widget/WidgetAddFlowHandler;

    move-result-object v5

    const/16 v7, 0x1f4

    move-object/from16 v0, p0

    move-object v2, v4

    move-object v4, v5

    move v5, v7

    .line 801
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/Launcher;->a(ILcom/android/launcher3/aa;Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/widget/WidgetAddFlowHandler;I)V

    :cond_4
    :goto_1
    return-void

    :cond_5
    const/16 v7, 0xa

    if-ne v0, v7, :cond_7

    if-ne v2, v11, :cond_6

    .line 808
    iget-object v0, v6, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 811
    iget-object v0, v6, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v1, v6, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->getPageNearestToCenterOfScreen()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->setCurrentPage(I)V

    .line 812
    invoke-virtual {v6, v10}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    :cond_6
    return-void

    :cond_7
    const/16 v7, 0x9

    if-eq v0, v7, :cond_9

    const/4 v7, 0x5

    if-ne v0, v7, :cond_8

    goto :goto_2

    :cond_8
    const/4 v7, 0x0

    goto :goto_3

    :cond_9
    :goto_2
    const/4 v7, 0x1

    :goto_3
    if-eqz v7, :cond_f

    if-eqz v1, :cond_a

    const-string v0, "appWidgetId"

    .line 823
    invoke-virtual {v1, v0, v11}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v11

    :cond_a
    if-gez v11, :cond_b

    goto :goto_4

    :cond_b
    move v3, v11

    :goto_4
    if-ltz v3, :cond_e

    if-nez v2, :cond_c

    goto :goto_5

    .line 847
    :cond_c
    iget-wide v0, v4, Lcom/android/launcher3/util/PendingRequestArgs;->tH:J

    const-wide/16 v11, -0x64

    cmp-long v5, v0, v11

    if-nez v5, :cond_d

    .line 850
    iget-wide v0, v4, Lcom/android/launcher3/util/PendingRequestArgs;->tG:J

    .line 851
    invoke-direct {v6, v0, v1}, Lcom/android/launcher3/Launcher;->p(J)J

    move-result-wide v0

    iput-wide v0, v4, Lcom/android/launcher3/util/PendingRequestArgs;->tG:J

    .line 853
    :cond_d
    iget-object v0, v6, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-wide v11, v4, Lcom/android/launcher3/util/PendingRequestArgs;->tG:J

    .line 854
    invoke-virtual {v0, v11, v12}, Lcom/android/launcher3/Workspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object v5

    .line 856
    invoke-virtual {v5, v9}, Lcom/android/launcher3/CellLayout;->setDropPending(Z)V

    .line 857
    new-instance v7, Lcom/android/launcher3/Launcher$34;

    move-object v0, v7

    move-object/from16 v1, p0

    move/from16 v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/Launcher$34;-><init>(Lcom/android/launcher3/Launcher;IILcom/android/launcher3/util/PendingRequestArgs;Lcom/android/launcher3/CellLayout;)V

    .line 864
    iget-object v0, v6, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, v9, v7, v8, v10}, Lcom/android/launcher3/Workspace;->a(ZLjava/lang/Runnable;IZ)V

    goto :goto_6

    :cond_e
    :goto_5
    const-string v0, "MimikkoLauncher"

    const-string v1, "Error: appWidgetId (EXTRA_APPWIDGET_ID) was not returned from the widget configuration activity."

    .line 833
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 836
    invoke-virtual {v6, v10, v3, v4}, Lcom/android/launcher3/Launcher;->a(IILcom/android/launcher3/util/PendingRequestArgs;)V

    .line 837
    new-instance v0, Lcom/android/launcher3/Launcher$23;

    invoke-direct {v0, v6}, Lcom/android/launcher3/Launcher$23;-><init>(Lcom/android/launcher3/Launcher;)V

    .line 844
    iget-object v1, v6, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1, v9, v0, v8, v10}, Lcom/android/launcher3/Workspace;->a(ZLjava/lang/Runnable;IZ)V

    :goto_6
    return-void

    :cond_f
    const/16 v7, 0xd

    if-eq v0, v7, :cond_13

    const/16 v7, 0xc

    if-ne v0, v7, :cond_10

    goto :goto_8

    :cond_10
    if-ne v0, v9, :cond_12

    if-ne v2, v11, :cond_11

    .line 882
    iget-wide v12, v4, Lcom/android/launcher3/util/PendingRequestArgs;->tH:J

    const-wide/16 v14, -0x1

    cmp-long v3, v12, v14

    if-eqz v3, :cond_11

    .line 883
    invoke-direct {v6, v0, v1, v11, v4}, Lcom/android/launcher3/Launcher;->a(ILandroid/content/Intent;ILcom/android/launcher3/util/PendingRequestArgs;)J

    .line 884
    iget-object v0, v6, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, v9, v5, v8, v10}, Lcom/android/launcher3/Workspace;->a(ZLjava/lang/Runnable;IZ)V

    goto :goto_7

    :cond_11
    if-nez v2, :cond_12

    .line 888
    iget-object v0, v6, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, v9, v5, v8, v10}, Lcom/android/launcher3/Workspace;->a(ZLjava/lang/Runnable;IZ)V

    .line 892
    :cond_12
    :goto_7
    iget-object v0, v6, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragLayer;->pv()V

    return-void

    :cond_13
    :goto_8
    if-ne v2, v11, :cond_14

    .line 874
    invoke-direct {v6, v0, v1, v3, v4}, Lcom/android/launcher3/Launcher;->a(ILandroid/content/Intent;ILcom/android/launcher3/util/PendingRequestArgs;)J

    :cond_14
    return-void
.end method

.method private synthetic b(Ljava/util/HashSet;)V
    .locals 0

    .line 4069
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->a(Ljava/util/HashSet;)V

    return-void
.end method

.method static synthetic c(Lcom/android/launcher3/Launcher;Z)Z
    .locals 0

    .line 169
    iput-boolean p1, p0, Lcom/android/launcher3/Launcher;->Aq:Z

    return p1
.end method

.method private d(Landroid/os/Bundle;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "launcher.state"

    .line 1391
    sget-object v1, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher$State;->ordinal()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 1392
    invoke-static {}, Lcom/android/launcher3/Launcher$State;->values()[Lcom/android/launcher3/Launcher$State;

    move-result-object v1

    if-ltz v0, :cond_1

    .line 1393
    array-length v2, v1

    if-ge v0, v2, :cond_1

    aget-object v0, v1, v0

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    .line 1395
    :goto_0
    sget-object v1, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    if-eq v0, v1, :cond_2

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WIDGETS:Lcom/android/launcher3/Launcher$State;

    if-ne v0, v1, :cond_3

    .line 1396
    :cond_2
    iput-object v0, p0, Lcom/android/launcher3/Launcher;->Ae:Lcom/android/launcher3/Launcher$State;

    :cond_3
    const-string v0, "launcher.request_args"

    .line 1399
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/util/PendingRequestArgs;

    if-eqz v0, :cond_4

    .line 1401
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/util/PendingRequestArgs;)V

    :cond_4
    const-string v0, "launcher.activity_result"

    .line 1404
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/util/ActivityResultInfo;

    iput-object p1, p0, Lcom/android/launcher3/Launcher;->AC:Lcom/android/launcher3/util/ActivityResultInfo;

    return-void
.end method

.method private iZ()V
    .locals 3

    .line 618
    sget-boolean v0, Lcom/android/launcher3/bf;->Js:Z

    if-eqz v0, :cond_0

    .line 619
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zP:Lcom/android/launcher3/dynamicui/b;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dynamicui/b;->au(Landroid/content/Context;)V

    .line 620
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zP:Lcom/android/launcher3/dynamicui/b;

    iget-boolean v2, p0, Lcom/android/launcher3/Launcher;->mPaused:Z

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/Hotseat;->a(Lcom/android/launcher3/dynamicui/b;Z)V

    .line 621
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getPageIndicator()Lcom/android/launcher3/pageindicators/PageIndicator;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zP:Lcom/android/launcher3/dynamicui/b;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/pageindicators/PageIndicator;->a(Lcom/android/launcher3/dynamicui/b;)V

    :cond_0
    return-void
.end method

.method private jO()V
    .locals 0

    return-void
.end method

.method private jg()V
    .locals 2

    const-string v0, "settings_key_enable_adaptation_light_wallpaper"

    const/4 v1, 0x0

    .line 1050
    invoke-static {p0, v0, v1}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    .line 1052
    iget-boolean v1, p0, Lcom/android/launcher3/Launcher;->Ay:Z

    if-eq v1, v0, :cond_1

    if-eqz v0, :cond_0

    .line 1055
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {v1, p0}, Lcom/android/launcher3/LauncherModel;->X(Landroid/content/Context;)Z

    goto :goto_0

    .line 1057
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {v1}, Lcom/android/launcher3/LauncherModel;->kZ()V

    .line 1060
    :cond_1
    :goto_0
    iput-boolean v0, p0, Lcom/android/launcher3/Launcher;->Ay:Z

    return-void
.end method

.method private jj()Z
    .locals 1

    const-string v0, "input_method"

    .line 1316
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1317
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->isFullscreenMode()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private jk()Ljava/lang/String;
    .locals 1

    .line 1371
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Af:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private kh()V
    .locals 3

    .line 4184
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Au:Landroid/content/SharedPreferences;

    const-string v1, "launcher.apps_view_shown"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4187
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Au:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "launcher.apps_view_shown"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private ki()Z
    .locals 4

    .line 4191
    invoke-static {p0}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object v0

    .line 4192
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v2, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->Au:Landroid/content/SharedPreferences;

    const-string v2, "launcher.apps_view_shown"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/android/launcher3/compat/s;->isDemoUser()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v3, 0x1

    :cond_0
    return v3
.end method

.method public static kk()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/android/launcher3/i;",
            ">;"
        }
    .end annotation

    .line 4318
    sget-object v0, Lcom/android/launcher3/Launcher;->Az:Ljava/util/HashMap;

    return-object v0
.end method

.method public static synthetic lambda$piqJGjsQpsklr7epJFiAFs3yCKs(Lcom/android/launcher3/Launcher;Ljava/util/HashSet;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/launcher3/Launcher;->b(Ljava/util/HashSet;)V

    return-void
.end method

.method private p(J)J
    .locals 1

    .line 944
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/Workspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-nez v0, :cond_0

    .line 948
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->mO()Z

    .line 949
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->mS()J

    move-result-wide p1

    return-wide p1

    :cond_0
    return-wide p1
.end method

.method private r(II)Lcom/android/launcher3/af;
    .locals 2

    .line 3800
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->aA(I)Lcom/android/launcher3/LauncherAppWidgetHostView;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 3801
    instance-of v1, p1, Lcom/android/launcher3/PendingAppWidgetHostView;

    if-nez v1, :cond_0

    goto :goto_0

    .line 3806
    :cond_0
    invoke-virtual {p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/af;

    .line 3807
    iput p2, p1, Lcom/android/launcher3/af;->Cn:I

    .line 3808
    iget p2, p1, Lcom/android/launcher3/af;->Cn:I

    if-nez p2, :cond_1

    .line 3809
    iput-object v0, p1, Lcom/android/launcher3/af;->Cq:Lcom/android/launcher3/model/l;

    .line 3812
    :cond_1
    iget-object p2, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p2}, Lcom/android/launcher3/Workspace;->mX()V

    .line 3813
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/launcher3/model/j;->m(Lcom/android/launcher3/aa;)V

    return-object p1

    :cond_2
    :goto_0
    const-string p1, "MimikkoLauncher"

    const-string p2, "Widget update called, when the widget no longer exists."

    .line 3802
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method


# virtual methods
.method public a(Lcom/android/launcher3/Workspace$State;ZLdef/gl;)Landroid/animation/Animator;
    .locals 2

    .line 3243
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getState()Lcom/android/launcher3/Workspace$State;

    move-result-object v0

    .line 3244
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1, p1, p2, p3}, Lcom/android/launcher3/Workspace;->b(Lcom/android/launcher3/Workspace$State;ZLdef/gl;)Landroid/animation/Animator;

    move-result-object p2

    .line 3245
    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;)V

    return-object p2
.end method

.method public a(Landroid/view/ViewGroup;Lcom/android/launcher3/bb;)Landroid/view/View;
    .locals 3

    .line 1551
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$m;->app_icon:I

    const/4 v2, 0x0

    .line 1552
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/BubbleTextView;

    .line 1553
    invoke-virtual {p1, p2}, Lcom/android/launcher3/BubbleTextView;->a(Lcom/android/launcher3/bb;)V

    .line 1554
    invoke-virtual {p1, p0}, Lcom/android/launcher3/BubbleTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1555
    iget-object p2, p0, Lcom/android/launcher3/Launcher;->AF:Ldef/ha;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/BubbleTextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-object p1
.end method

.method a(Lcom/android/launcher3/CellLayout;JJII)Lcom/android/launcher3/folder/FolderIcon;
    .locals 10

    move-object v0, p0

    .line 2341
    new-instance v9, Lcom/android/launcher3/q;

    invoke-direct {v9}, Lcom/android/launcher3/q;-><init>()V

    .line 2342
    sget v1, Lcom/android/launcher3/ba$q;->folder_name:I

    invoke-virtual {p0, v1}, Lcom/android/launcher3/Launcher;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, v9, Lcom/android/launcher3/q;->title:Ljava/lang/CharSequence;

    .line 2345
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v1

    move-object v2, v9

    move-wide v3, p2

    move-wide v5, p4

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-virtual/range {v1 .. v8}, Lcom/android/launcher3/model/j;->d(Lcom/android/launcher3/aa;JJII)V

    .line 2348
    sget v1, Lcom/android/launcher3/ba$m;->folder_icon:I

    move-object v2, p1

    invoke-static {v1, p0, p1, v9}, Lcom/android/launcher3/folder/FolderIcon;->a(ILcom/android/launcher3/Launcher;Landroid/view/ViewGroup;Lcom/android/launcher3/q;)Lcom/android/launcher3/folder/FolderIcon;

    move-result-object v1

    .line 2349
    iget-object v2, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v2, v1, v9}, Lcom/android/launcher3/Workspace;->b(Landroid/view/View;Lcom/android/launcher3/aa;)V

    .line 2351
    iget-object v2, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v2, v1}, Lcom/android/launcher3/Workspace;->F(Landroid/view/View;)Lcom/android/launcher3/CellLayout;

    move-result-object v2

    .line 2352
    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->A(Landroid/view/View;)V

    return-object v1
.end method

.method public a(Lcom/android/launcher3/util/u;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/u;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/launcher3/model/p;",
            ">;"
        }
    .end annotation

    .line 4145
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ad:Lcom/android/launcher3/widget/WidgetsContainerView;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/widget/WidgetsContainerView;->a(Lcom/android/launcher3/util/u;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method a(IILcom/android/launcher3/util/PendingRequestArgs;)V
    .locals 12

    .line 958
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-wide v1, p3, Lcom/android/launcher3/util/PendingRequestArgs;->tG:J

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/Workspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object v5

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-ne p1, v1, :cond_0

    const/4 v0, 0x3

    .line 965
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zV:Lcom/android/launcher3/ae;

    .line 966
    invoke-virtual {p3}, Lcom/android/launcher3/util/PendingRequestArgs;->sW()Lcom/android/launcher3/widget/WidgetAddFlowHandler;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->aX(Landroid/content/Context;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object v2

    .line 965
    invoke-virtual {v1, p0, p2, v2}, Lcom/android/launcher3/ae;->a(Landroid/content/Context;ILcom/android/launcher3/LauncherAppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v1

    .line 968
    new-instance v2, Lcom/android/launcher3/Launcher$36;

    move-object v6, v2

    move-object v7, p0

    move v8, p2

    move-object v9, p3

    move-object v10, v1

    move v11, p1

    invoke-direct/range {v6 .. v11}, Lcom/android/launcher3/Launcher$36;-><init>(Lcom/android/launcher3/Launcher;ILcom/android/launcher3/util/PendingRequestArgs;Landroid/appwidget/AppWidgetHostView;I)V

    move-object v9, v1

    move-object v7, v2

    const/4 v8, 0x3

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    .line 977
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zV:Lcom/android/launcher3/ae;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/ae;->deleteAppWidgetId(I)V

    const/4 p1, 0x4

    move-object v7, v0

    move-object v9, v7

    const/4 v8, 0x4

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    move-object v7, v0

    move-object v9, v7

    const/4 v8, 0x0

    .line 980
    :goto_0
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragLayer;->getAnimatedView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 981
    iget-object v3, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object p1, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    .line 982
    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragLayer;->getAnimatedView()Landroid/view/View;

    move-result-object p1

    move-object v6, p1

    check-cast v6, Lcom/android/launcher3/dragndrop/DragView;

    const/4 v10, 0x1

    move-object v4, p3

    .line 981
    invoke-virtual/range {v3 .. v10}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/dragndrop/DragView;Ljava/lang/Runnable;ILandroid/view/View;Z)V

    goto :goto_1

    :cond_2
    if-eqz v7, :cond_3

    .line 986
    invoke-interface {v7}, Ljava/lang/Runnable;->run()V

    :cond_3
    :goto_1
    return-void
.end method

.method a(ILcom/android/launcher3/aa;Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;)V
    .locals 9

    if-nez p4, :cond_0

    .line 1659
    iget-object p4, p0, Lcom/android/launcher3/Launcher;->zU:Lcom/android/launcher3/compat/b;

    invoke-virtual {p4, p1}, Lcom/android/launcher3/compat/b;->aU(I)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object p4

    .line 1662
    :cond_0
    iget-boolean v0, p4, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->Cs:Z

    if-eqz v0, :cond_1

    const/16 p1, -0x64

    .line 1667
    :cond_1
    new-instance v8, Lcom/android/launcher3/af;

    iget-object v0, p4, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-direct {v8, p1, v0}, Lcom/android/launcher3/af;-><init>(ILandroid/content/ComponentName;)V

    .line 1668
    iget v0, p2, Lcom/android/launcher3/aa;->spanX:I

    iput v0, v8, Lcom/android/launcher3/af;->spanX:I

    .line 1669
    iget v0, p2, Lcom/android/launcher3/aa;->spanY:I

    iput v0, v8, Lcom/android/launcher3/af;->spanY:I

    .line 1670
    iget v0, p2, Lcom/android/launcher3/aa;->zf:I

    iput v0, v8, Lcom/android/launcher3/af;->zf:I

    .line 1671
    iget v0, p2, Lcom/android/launcher3/aa;->zg:I

    iput v0, v8, Lcom/android/launcher3/af;->zg:I

    .line 1672
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_2

    invoke-virtual {p4}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    goto :goto_0

    .line 1673
    :cond_2
    invoke-static {}, Lcom/android/launcher3/compat/r;->oY()Landroid/os/UserHandle;

    move-result-object v0

    :goto_0
    iput-object v0, v8, Lcom/android/launcher3/af;->yl:Landroid/os/UserHandle;

    .line 1675
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v0

    iget-wide v2, p2, Lcom/android/launcher3/aa;->tH:J

    iget-wide v4, p2, Lcom/android/launcher3/aa;->tG:J

    iget v6, p2, Lcom/android/launcher3/aa;->tN:I

    iget v7, p2, Lcom/android/launcher3/aa;->tO:I

    move-object v1, v8

    invoke-virtual/range {v0 .. v7}, Lcom/android/launcher3/model/j;->d(Lcom/android/launcher3/aa;JJII)V

    if-nez p3, :cond_3

    .line 1680
    iget-object p2, p0, Lcom/android/launcher3/Launcher;->zV:Lcom/android/launcher3/ae;

    invoke-virtual {p2, p0, p1, p4}, Lcom/android/launcher3/ae;->a(Landroid/content/Context;ILcom/android/launcher3/LauncherAppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object p3

    :cond_3
    const/4 p1, 0x0

    .line 1682
    invoke-virtual {p3, p1}, Landroid/appwidget/AppWidgetHostView;->setVisibility(I)V

    .line 1683
    invoke-direct {p0, p3, v8}, Lcom/android/launcher3/Launcher;->a(Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/af;)V

    .line 1684
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1, p3, v8}, Lcom/android/launcher3/Workspace;->b(Landroid/view/View;Lcom/android/launcher3/aa;)V

    return-void
.end method

.method a(ILcom/android/launcher3/aa;Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/widget/WidgetAddFlowHandler;)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 2242
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/Launcher;->a(ILcom/android/launcher3/aa;Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/widget/WidgetAddFlowHandler;I)V

    return-void
.end method

.method a(ILcom/android/launcher3/aa;Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/widget/WidgetAddFlowHandler;I)V
    .locals 1

    const/4 v0, 0x5

    .line 2247
    invoke-virtual {p4, p0, p1, p2, v0}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->a(Lcom/android/launcher3/Launcher;ILcom/android/launcher3/aa;I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2250
    new-instance v0, Lcom/android/launcher3/Launcher$10;

    invoke-direct {v0, p0}, Lcom/android/launcher3/Launcher$10;-><init>(Lcom/android/launcher3/Launcher;)V

    .line 2258
    invoke-virtual {p4, p0}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->aX(Landroid/content/Context;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/launcher3/Launcher;->a(ILcom/android/launcher3/aa;Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;)V

    .line 2259
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    const/4 p2, 0x1

    const/4 p3, 0x0

    invoke-virtual {p1, p2, v0, p5, p3}, Lcom/android/launcher3/Workspace;->a(ZLjava/lang/Runnable;IZ)V

    :cond_0
    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/Launcher$a;Ljava/lang/String;)V
    .locals 1

    .line 1279
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Lcom/android/launcher3/Launcher$a;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/Launcher$State;)V
    .locals 0

    .line 3151
    iput-object p1, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    .line 3152
    invoke-direct {p0}, Lcom/android/launcher3/Launcher;->jO()V

    return-void
.end method

.method public a(Lcom/android/launcher3/PendingAppWidgetHostView;)V
    .locals 4

    .line 2534
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->zJ:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2535
    sget p1, Lcom/android/launcher3/ba$q;->safemode_widget_error:I

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 2539
    :cond_0
    invoke-virtual {p1}, Lcom/android/launcher3/PendingAppWidgetHostView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/af;

    .line 2540
    invoke-virtual {p1}, Lcom/android/launcher3/PendingAppWidgetHostView;->mk()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    .line 2541
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zU:Lcom/android/launcher3/compat/b;

    iget-object v1, v0, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    iget-object v2, v0, Lcom/android/launcher3/af;->yl:Landroid/os/UserHandle;

    .line 2542
    invoke-virtual {p1, v1, v2}, Lcom/android/launcher3/compat/b;->c(Landroid/content/ComponentName;Landroid/os/UserHandle;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 2546
    :cond_1
    new-instance v1, Lcom/android/launcher3/widget/WidgetAddFlowHandler;

    invoke-direct {v1, p1}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;-><init>(Landroid/appwidget/AppWidgetProviderInfo;)V

    .line 2548
    invoke-virtual {v0, v3}, Lcom/android/launcher3/af;->ac(I)Z

    move-result p1

    if-eqz p1, :cond_3

    const/16 p1, 0x10

    .line 2549
    invoke-virtual {v0, p1}, Lcom/android/launcher3/af;->ac(I)Z

    move-result p1

    if-nez p1, :cond_2

    return-void

    .line 2553
    :cond_2
    iget p1, v0, Lcom/android/launcher3/af;->Cl:I

    const/16 v2, 0xc

    invoke-virtual {v1, p0, p1, v0, v2}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->b(Lcom/android/launcher3/Launcher;ILcom/android/launcher3/aa;I)V

    goto :goto_0

    :cond_3
    const/16 p1, 0xd

    .line 2556
    invoke-virtual {v1, p0, v0, p1}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->a(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/af;I)Z

    goto :goto_0

    .line 2559
    :cond_4
    iget-object v2, v0, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 2560
    iget v0, v0, Lcom/android/launcher3/af;->Co:I

    if-ltz v0, :cond_5

    const/4 v1, 0x1

    :cond_5
    invoke-direct {p0, p1, v2, v1}, Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Ljava/lang/String;Z)V

    :goto_0
    return-void
.end method

.method public a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;)V
    .locals 3

    .line 2826
    sget-object v0, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 2827
    :goto_0
    sget-object v0, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-eq p2, v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    if-eqz v1, :cond_2

    .line 2829
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jK()V

    goto :goto_1

    :cond_2
    if-eqz p1, :cond_3

    .line 2831
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jJ()V

    :cond_3
    :goto_1
    return-void
.end method

.method public a(Lcom/android/launcher3/af;)V
    .locals 3

    .line 2401
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jx()Lcom/android/launcher3/ae;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2402
    invoke-virtual {p1}, Lcom/android/launcher3/af;->kM()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Lcom/android/launcher3/af;->kN()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2405
    new-instance v1, Lcom/android/launcher3/Launcher$11;

    invoke-direct {v1, p0, v0, p1}, Lcom/android/launcher3/Launcher$11;-><init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/ae;Lcom/android/launcher3/af;)V

    sget-object v0, Lcom/android/launcher3/bf;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    .line 2410
    invoke-virtual {v1, v0, v2}, Lcom/android/launcher3/Launcher$11;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 2412
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/launcher3/model/j;->n(Lcom/android/launcher3/aa;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/av;JJ[III)V
    .locals 0

    .line 2271
    iput-wide p2, p1, Lcom/android/launcher3/av;->tH:J

    .line 2272
    iput-wide p4, p1, Lcom/android/launcher3/av;->tG:J

    const/4 p2, 0x1

    if-eqz p6, :cond_0

    const/4 p3, 0x0

    .line 2274
    aget p3, p6, p3

    iput p3, p1, Lcom/android/launcher3/av;->tN:I

    .line 2275
    aget p3, p6, p2

    iput p3, p1, Lcom/android/launcher3/av;->tO:I

    .line 2277
    :cond_0
    iput p7, p1, Lcom/android/launcher3/av;->spanX:I

    .line 2278
    iput p8, p1, Lcom/android/launcher3/av;->spanY:I

    .line 2280
    iget p3, p1, Lcom/android/launcher3/av;->ze:I

    if-eq p3, p2, :cond_1

    packed-switch p3, :pswitch_data_0

    .line 2289
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Unknown item type: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lcom/android/launcher3/av;->ze:I

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 2283
    :pswitch_0
    check-cast p1, Lcom/android/launcher3/widget/b;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/widget/b;)V

    goto :goto_0

    .line 2286
    :cond_1
    check-cast p1, Lcom/android/launcher3/widget/a;

    invoke-direct {p0, p1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/widget/a;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public a(Lcom/android/launcher3/az;)V
    .locals 1

    .line 4013
    new-instance v0, Lcom/android/launcher3/Launcher$28;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/Launcher$28;-><init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/az;)V

    .line 4018
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->f(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4022
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    if-eqz v0, :cond_1

    .line 4023
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->b(Lcom/android/launcher3/az;)V

    :cond_1
    return-void
.end method

.method public a(Lcom/android/launcher3/bg;)V
    .locals 3

    const-string v0, "MimikkoLauncher"

    .line 4349
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyWallpaperModeChanged mode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 4350
    invoke-static {}, Ldef/bhm;->aua()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4351
    invoke-virtual {p1}, Lcom/android/launcher3/bg;->my()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p0, v0}, Ldef/bhm;->h(Landroid/app/Activity;Z)Z

    .line 4353
    :cond_0
    invoke-virtual {p1}, Lcom/android/launcher3/bg;->mz()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->af(Z)V

    return-void
.end method

.method public a(Lcom/android/launcher3/util/PendingRequestArgs;)V
    .locals 1

    .line 2224
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jF()Z

    move-result v0

    .line 2225
    iput-object p1, p0, Lcom/android/launcher3/Launcher;->AD:Lcom/android/launcher3/util/PendingRequestArgs;

    .line 2226
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jF()Z

    move-result p1

    if-eq v0, p1, :cond_0

    .line 2227
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jH()V

    :cond_0
    return-void
.end method

.method public a(Lcom/android/launcher3/util/ah;)V
    .locals 1

    .line 3824
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ak:Lcom/android/launcher3/util/ah;

    if-eqz v0, :cond_0

    .line 3825
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ak:Lcom/android/launcher3/util/ah;

    invoke-virtual {v0}, Lcom/android/launcher3/util/ah;->th()V

    .line 3827
    :cond_0
    iput-object p1, p0, Lcom/android/launcher3/Launcher;->Ak:Lcom/android/launcher3/util/ah;

    .line 3828
    invoke-virtual {p1, p0}, Lcom/android/launcher3/util/ah;->j(Lcom/android/launcher3/Launcher;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/util/k;)V
    .locals 1

    .line 4087
    new-instance v0, Lcom/android/launcher3/Launcher$31;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/Launcher$31;-><init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/util/k;)V

    .line 4092
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->f(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4095
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->b(Lcom/android/launcher3/util/k;)V

    .line 4096
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/dragndrop/b;->c(Lcom/android/launcher3/util/k;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/util/r;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/r<",
            "Lcom/android/launcher3/util/b;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 3987
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ar:Lcom/android/launcher3/popup/a;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/popup/a;->c(Lcom/android/launcher3/util/r;)V

    return-void
.end method

.method protected a(Lcom/android/launcher3/widget/b;)V
    .locals 6

    .line 2308
    iget-object v0, p1, Lcom/android/launcher3/widget/b;->aoD:Landroid/appwidget/AppWidgetHostView;

    .line 2310
    invoke-virtual {p1}, Lcom/android/launcher3/widget/b;->pG()Lcom/android/launcher3/widget/WidgetAddFlowHandler;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 2316
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/android/launcher3/dragndrop/DragLayer;->removeView(Landroid/view/View;)V

    .line 2318
    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result v3

    .line 2319
    invoke-virtual {p0, v3, p1, v0, v1}, Lcom/android/launcher3/Launcher;->a(ILcom/android/launcher3/aa;Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/widget/WidgetAddFlowHandler;)V

    .line 2322
    iput-object v2, p1, Lcom/android/launcher3/widget/b;->aoD:Landroid/appwidget/AppWidgetHostView;

    goto :goto_0

    .line 2326
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jx()Lcom/android/launcher3/ae;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/ae;->allocateAppWidgetId()I

    move-result v0

    .line 2327
    iget-object v3, p1, Lcom/android/launcher3/widget/b;->aoE:Landroid/os/Bundle;

    .line 2329
    iget-object v4, p0, Lcom/android/launcher3/Launcher;->zU:Lcom/android/launcher3/compat/b;

    iget-object v5, p1, Lcom/android/launcher3/widget/b;->aoC:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    invoke-virtual {v4, v0, v5, v3}, Lcom/android/launcher3/compat/b;->a(ILandroid/appwidget/AppWidgetProviderInfo;Landroid/os/Bundle;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2332
    invoke-virtual {p0, v0, p1, v2, v1}, Lcom/android/launcher3/Launcher;->a(ILcom/android/launcher3/aa;Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/widget/WidgetAddFlowHandler;)V

    goto :goto_0

    :cond_1
    const/16 v2, 0xb

    .line 2334
    invoke-virtual {v1, p0, v0, p1, v2}, Lcom/android/launcher3/widget/WidgetAddFlowHandler;->b(Lcom/android/launcher3/Launcher;ILcom/android/launcher3/aa;I)V

    :goto_0
    return-void
.end method

.method public a(Ljava/lang/String;ZLandroid/os/Bundle;Landroid/graphics/Rect;)V
    .locals 4

    const-string v0, "search"

    .line 2149
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/SearchManager;

    .line 2150
    invoke-virtual {v0}, Landroid/app/SearchManager;->getGlobalSearchActivity()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "MimikkoLauncher"

    const-string p2, "No global search activity found."

    .line 2152
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2155
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.search.action.GLOBAL_SEARCH"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x10000000

    .line 2156
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2157
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    if-nez p3, :cond_1

    .line 2160
    new-instance p3, Landroid/os/Bundle;

    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    goto :goto_0

    .line 2162
    :cond_1
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2, p3}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    move-object p3, v2

    :goto_0
    const-string v2, "source"

    .line 2165
    invoke-virtual {p3, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "source"

    .line 2166
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const-string v2, "app_data"

    .line 2168
    invoke-virtual {v1, v2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 2169
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_3

    const-string p3, "query"

    .line 2170
    invoke-virtual {v1, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_3
    if-eqz p2, :cond_4

    const-string p1, "select_query"

    .line 2173
    invoke-virtual {v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 2175
    :cond_4
    invoke-virtual {v1, p4}, Landroid/content/Intent;->setSourceBounds(Landroid/graphics/Rect;)V

    .line 2177
    :try_start_0
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Launcher;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string p1, "MimikkoLauncher"

    .line 2179
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Global search activity not found: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public a(Ljava/util/ArrayList;Landroid/os/UserHandle;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/bb;",
            ">;",
            "Landroid/os/UserHandle;",
            ")V"
        }
    .end annotation

    .line 4048
    new-instance v0, Lcom/android/launcher3/Launcher$30;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/launcher3/Launcher$30;-><init>(Lcom/android/launcher3/Launcher;Ljava/util/ArrayList;Landroid/os/UserHandle;)V

    .line 4053
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->f(Ljava/lang/Runnable;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 4057
    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    .line 4058
    iget-object p2, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/Workspace;->h(Ljava/util/ArrayList;)V

    :cond_1
    return-void
.end method

.method public a(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/aa;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/aa;",
            ">;)V"
        }
    .end annotation

    .line 3510
    new-instance v0, Lcom/android/launcher3/Launcher$18;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/launcher3/Launcher$18;-><init>(Lcom/android/launcher3/Launcher;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 3515
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->f(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 3518
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-nez v0, :cond_1

    return-void

    :cond_1
    if-eqz p1, :cond_2

    .line 3524
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->c(Ljava/util/ArrayList;)V

    :cond_2
    const/4 p1, 0x0

    if-eqz p2, :cond_3

    .line 3529
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 3530
    invoke-virtual {p0, p2, p1}, Lcom/android/launcher3/Launcher;->a(Ljava/util/List;Z)V

    :cond_3
    if-eqz p3, :cond_4

    .line 3532
    invoke-virtual {p3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4

    const/4 p2, 0x1

    .line 3533
    invoke-virtual {p0, p3, p2}, Lcom/android/launcher3/Launcher;->a(Ljava/util/List;Z)V

    .line 3537
    :cond_4
    iget-object p2, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p2, p1, p1}, Lcom/android/launcher3/Workspace;->h(ZZ)V

    return-void
.end method

.method public a(Ljava/util/HashSet;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Lcom/android/launcher3/aa;",
            ">;)V"
        }
    .end annotation

    .line 4069
    new-instance v0, Lcom/android/launcher3/-$$Lambda$Launcher$piqJGjsQpsklr7epJFiAFs3yCKs;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/-$$Lambda$Launcher$piqJGjsQpsklr7epJFiAFs3yCKs;-><init>(Lcom/android/launcher3/Launcher;Ljava/util/HashSet;)V

    .line 4070
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->f(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4073
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-eqz v0, :cond_1

    .line 4074
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->c(Ljava/util/HashSet;)V

    :cond_1
    return-void
.end method

.method public a(Ljava/util/List;Z)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/aa;",
            ">;Z)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 3547
    new-instance v3, Lcom/android/launcher3/Launcher$19;

    invoke-direct {v3, v0, v1, v2}, Lcom/android/launcher3/Launcher$19;-><init>(Lcom/android/launcher3/Launcher;Ljava/util/List;Z)V

    .line 3552
    invoke-virtual {v0, v3}, Lcom/android/launcher3/Launcher;->f(Ljava/lang/Runnable;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    .line 3555
    :cond_0
    iget-object v3, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-nez v3, :cond_1

    return-void

    .line 3560
    :cond_1
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v3

    .line 3561
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    if-eqz v2, :cond_2

    .line 3562
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/Launcher;->kb()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    .line 3563
    :goto_0
    iget-object v6, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    .line 3565
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v7

    const-wide/16 v10, -0x1

    :goto_1
    if-ge v5, v7, :cond_9

    .line 3567
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/launcher3/aa;

    .line 3570
    iget-wide v13, v12, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v15, -0x65

    cmp-long v17, v13, v15

    if-nez v17, :cond_3

    iget-object v13, v0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    if-nez v13, :cond_3

    goto/16 :goto_3

    .line 3576
    :cond_3
    iget v13, v12, Lcom/android/launcher3/aa;->ze:I

    const/4 v14, 0x4

    if-eq v13, v14, :cond_5

    const/4 v14, 0x6

    if-eq v13, v14, :cond_4

    packed-switch v13, :pswitch_data_0

    .line 3598
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Invalid Item Type"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 3585
    :pswitch_0
    sget v13, Lcom/android/launcher3/ba$m;->folder_icon:I

    .line 3586
    invoke-virtual {v6}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v14

    invoke-virtual {v6, v14}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/view/ViewGroup;

    move-object v15, v12

    check-cast v15, Lcom/android/launcher3/q;

    .line 3585
    invoke-static {v13, v0, v14, v15}, Lcom/android/launcher3/folder/FolderIcon;->a(ILcom/android/launcher3/Launcher;Landroid/view/ViewGroup;Lcom/android/launcher3/q;)Lcom/android/launcher3/folder/FolderIcon;

    move-result-object v13

    goto :goto_2

    .line 3580
    :cond_4
    :pswitch_1
    move-object v13, v12

    check-cast v13, Lcom/android/launcher3/bb;

    .line 3581
    invoke-virtual {v0, v13}, Lcom/android/launcher3/Launcher;->c(Lcom/android/launcher3/bb;)Landroid/view/View;

    move-result-object v13

    goto :goto_2

    .line 3591
    :cond_5
    move-object v13, v12

    check-cast v13, Lcom/android/launcher3/af;

    invoke-virtual {v0, v13}, Lcom/android/launcher3/Launcher;->c(Lcom/android/launcher3/af;)Landroid/view/View;

    move-result-object v13

    if-nez v13, :cond_6

    goto :goto_3

    .line 3604
    :cond_6
    :goto_2
    iget-wide v14, v12, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v16, -0x64

    cmp-long v18, v14, v16

    if-nez v18, :cond_7

    .line 3605
    iget-object v14, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-wide v8, v12, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v14, v8, v9}, Lcom/android/launcher3/Workspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object v8

    if-eqz v8, :cond_7

    .line 3606
    iget v9, v12, Lcom/android/launcher3/aa;->tN:I

    iget v14, v12, Lcom/android/launcher3/aa;->tO:I

    invoke-virtual {v8, v9, v14}, Lcom/android/launcher3/CellLayout;->l(II)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 3607
    iget v9, v12, Lcom/android/launcher3/aa;->tN:I

    iget v13, v12, Lcom/android/launcher3/aa;->tO:I

    invoke-virtual {v8, v9, v13}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object v8

    .line 3608
    invoke-virtual {v8}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v8

    .line 3609
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Collision while binding workspace item: "

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, ". Collides with "

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "MimikkoLauncher"

    .line 3614
    invoke-static {v9, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3615
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v8

    invoke-virtual {v8, v12}, Lcom/android/launcher3/model/j;->n(Lcom/android/launcher3/aa;)V

    goto :goto_3

    .line 3620
    :cond_7
    invoke-virtual {v6, v13, v12}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Lcom/android/launcher3/aa;)V

    if-eqz v2, :cond_8

    const/4 v8, 0x0

    .line 3623
    invoke-virtual {v13, v8}, Landroid/view/View;->setAlpha(F)V

    .line 3624
    invoke-virtual {v13, v8}, Landroid/view/View;->setScaleX(F)V

    .line 3625
    invoke-virtual {v13, v8}, Landroid/view/View;->setScaleY(F)V

    .line 3626
    invoke-virtual {v0, v13, v5}, Lcom/android/launcher3/Launcher;->b(Landroid/view/View;I)Landroid/animation/ValueAnimator;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 3627
    iget-wide v8, v12, Lcom/android/launcher3/aa;->tG:J

    move-wide v10, v8

    :cond_8
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :cond_9
    if-eqz v2, :cond_b

    const-wide/16 v1, -0x1

    cmp-long v5, v10, v1

    if-lez v5, :cond_b

    .line 3634
    iget-object v1, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v2, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v2}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/launcher3/Workspace;->ax(I)J

    move-result-wide v1

    .line 3635
    iget-object v5, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v5, v10, v11}, Lcom/android/launcher3/Workspace;->v(J)I

    move-result v5

    .line 3636
    new-instance v7, Lcom/android/launcher3/Launcher$20;

    invoke-direct {v7, v0, v3, v4}, Lcom/android/launcher3/Launcher$20;-><init>(Lcom/android/launcher3/Launcher;Landroid/animation/AnimatorSet;Ljava/util/Collection;)V

    const-wide/16 v3, 0x1f4

    cmp-long v8, v10, v1

    if-eqz v8, :cond_a

    .line 3645
    iget-object v1, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    new-instance v2, Lcom/android/launcher3/Launcher$21;

    invoke-direct {v2, v0, v5, v7}, Lcom/android/launcher3/Launcher$21;-><init>(Lcom/android/launcher3/Launcher;ILjava/lang/Runnable;)V

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/launcher3/Workspace;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_4

    .line 3655
    :cond_a
    iget-object v1, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1, v7, v3, v4}, Lcom/android/launcher3/Workspace;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3659
    :cond_b
    :goto_4
    invoke-virtual {v6}, Lcom/android/launcher3/Workspace;->requestLayout()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public a(ZILjava/lang/Runnable;)V
    .locals 2

    .line 3264
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jQ()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3267
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AA:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    .line 3268
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->AA:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3270
    :cond_1
    new-instance v0, Lcom/android/launcher3/Launcher$17;

    invoke-direct {v0, p0, p1, p3}, Lcom/android/launcher3/Launcher$17;-><init>(Lcom/android/launcher3/Launcher;ZLjava/lang/Runnable;)V

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->AA:Ljava/lang/Runnable;

    .line 3287
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->mHandler:Landroid/os/Handler;

    iget-object p3, p0, Lcom/android/launcher3/Launcher;->AA:Ljava/lang/Runnable;

    int-to-long v0, p2

    invoke-virtual {p1, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public a(Landroid/view/View;Landroid/content/Intent;Lcom/android/launcher3/aa;)Z
    .locals 6

    .line 2911
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->zJ:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {p0, p2}, Lcom/android/launcher3/bf;->f(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2912
    sget p1, Lcom/android/launcher3/ba$q;->safemode_shortcut_error:I

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return v1

    :cond_0
    const/4 v0, 0x1

    if-eqz p1, :cond_1

    const-string v2, "com.android.launcher3.intent.extra.shortcut.INGORE_LAUNCH_ANIMATION"

    .line 2918
    invoke-virtual {p2, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 2919
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->i(Landroid/view/View;)Landroid/os/Bundle;

    move-result-object v2

    goto :goto_1

    :cond_2
    move-object v2, v3

    :goto_1
    if-nez p3, :cond_3

    goto :goto_2

    .line 2921
    :cond_3
    iget-object v3, p3, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    :goto_2
    const/high16 v4, 0x10000000

    .line 2924
    invoke-virtual {p2, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    if-eqz p1, :cond_4

    .line 2926
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->j(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->setSourceBounds(Landroid/graphics/Rect;)V

    .line 2929
    :cond_4
    :try_start_0
    sget-boolean p1, Lcom/android/launcher3/bf;->Jt:Z

    if-eqz p1, :cond_6

    instance-of p1, p3, Lcom/android/launcher3/bb;

    if-eqz p1, :cond_6

    iget p1, p3, Lcom/android/launcher3/aa;->ze:I

    if-eq p1, v0, :cond_5

    iget p1, p3, Lcom/android/launcher3/aa;->ze:I

    const/4 v4, 0x6

    if-ne p1, v4, :cond_6

    :cond_5
    move-object p1, p3

    check-cast p1, Lcom/android/launcher3/bb;

    .line 2933
    invoke-virtual {p1}, Lcom/android/launcher3/bb;->mr()Z

    move-result p1

    if-nez p1, :cond_6

    .line 2935
    invoke-direct {p0, p2, v2, p3}, Lcom/android/launcher3/Launcher;->a(Landroid/content/Intent;Landroid/os/Bundle;Lcom/android/launcher3/aa;)V

    goto :goto_3

    :cond_6
    if-nez v3, :cond_7

    .line 2938
    invoke-virtual {p0, p2, v2}, Lcom/android/launcher3/Launcher;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    goto :goto_3

    .line 2940
    :cond_7
    invoke-static {p0}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object p1

    .line 2941
    invoke-virtual {p2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {p2}, Landroid/content/Intent;->getSourceBounds()Landroid/graphics/Rect;

    move-result-object v5

    .line 2940
    invoke-virtual {p1, v4, v3, v5, v2}, Lcom/android/launcher3/compat/i;->a(Landroid/content/ComponentName;Landroid/os/UserHandle;Landroid/graphics/Rect;Landroid/os/Bundle;)V

    :goto_3
    const-string p1, "MimikkoLauncher"

    .line 2943
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "startActivitySafely tag="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", intent="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception p1

    .line 2949
    sget v0, Lcom/android/launcher3/ba$q;->activity_not_found:I

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const-string v0, "MimikkoLauncher"

    .line 2950
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "startActivitySafely Unable to launch. tag="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " intent="

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4

    :catch_1
    move-exception p1

    const-string v0, "MimikkoLauncher"

    .line 2946
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "startActivitySafely Unable to launch. tag="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " intent="

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string p1, "\u6743\u9650\u88ab\u62d2\u7edd!"

    .line 2947
    invoke-static {p0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    :goto_4
    return v1
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/aa;Z)Z
    .locals 4

    .line 2364
    instance-of v0, p2, Lcom/android/launcher3/bb;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 2366
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-wide v2, p2, Lcom/android/launcher3/aa;->tH:J

    invoke-virtual {v0, v2, v3}, Lcom/android/launcher3/Workspace;->x(J)Landroid/view/View;

    move-result-object v0

    .line 2367
    instance-of v2, v0, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz v2, :cond_0

    .line 2368
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/q;

    move-object v0, p2

    check-cast v0, Lcom/android/launcher3/bb;

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/q;->c(Lcom/android/launcher3/bb;Z)V

    goto :goto_0

    .line 2370
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->E(Landroid/view/View;)V

    :goto_0
    if-eqz p3, :cond_4

    .line 2373
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/launcher3/model/j;->n(Lcom/android/launcher3/aa;)V

    goto :goto_1

    .line 2375
    :cond_1
    instance-of v0, p2, Lcom/android/launcher3/q;

    if-eqz v0, :cond_3

    .line 2376
    check-cast p2, Lcom/android/launcher3/q;

    .line 2377
    instance-of v0, p1, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz v0, :cond_2

    .line 2378
    move-object v0, p1

    check-cast v0, Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderIcon;->removeListeners()V

    .line 2380
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->E(Landroid/view/View;)V

    if-eqz p3, :cond_4

    .line 2382
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/launcher3/model/j;->c(Lcom/android/launcher3/q;)V

    goto :goto_1

    .line 2384
    :cond_3
    instance-of v0, p2, Lcom/android/launcher3/af;

    if-eqz v0, :cond_5

    .line 2385
    check-cast p2, Lcom/android/launcher3/af;

    .line 2386
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->E(Landroid/view/View;)V

    if-eqz p3, :cond_4

    .line 2389
    invoke-virtual {p0, p2}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/af;)V

    :cond_4
    :goto_1
    return v1

    :cond_5
    const/4 p1, 0x0

    return p1
.end method

.method protected a(Lcom/android/launcher3/Launcher$State;Z)Z
    .locals 3

    .line 3205
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->APPS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WIDGETS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ac:Lcom/android/launcher3/allapps/d;

    .line 3208
    invoke-virtual {v0}, Lcom/android/launcher3/allapps/d;->nW()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    return v2

    .line 3211
    :cond_1
    sget-object v0, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    if-eq p1, v0, :cond_2

    sget-object v0, Lcom/android/launcher3/Launcher$State;->WIDGETS:Lcom/android/launcher3/Launcher$State;

    if-eq p1, v0, :cond_2

    return v2

    .line 3216
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AA:Ljava/lang/Runnable;

    if-eqz v0, :cond_3

    .line 3217
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->AA:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 3218
    iput-object v0, p0, Lcom/android/launcher3/Launcher;->AA:Ljava/lang/Runnable;

    .line 3221
    :cond_3
    sget-object v0, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    if-ne p1, v0, :cond_4

    .line 3222
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zI:Ldef/ayb;

    invoke-virtual {v0, p2}, Ldef/ayb;->al(Z)V

    goto :goto_0

    .line 3224
    :cond_4
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zI:Ldef/ayb;

    invoke-virtual {v0, p2}, Ldef/ayb;->am(Z)V

    .line 3228
    :goto_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/Launcher$State;)V

    .line 3229
    invoke-static {p0}, Lcom/android/launcher3/AbstractFloatingView;->a(Lcom/android/launcher3/Launcher;)V

    .line 3232
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x20

    .line 3233
    invoke-virtual {p1, p2}, Landroid/view/View;->sendAccessibilityEvent(I)V

    const/4 p1, 0x1

    return p1
.end method

.method public a(Lcom/android/launcher3/ag;)Z
    .locals 0

    .line 652
    iput-object p1, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    const/4 p1, 0x1

    return p1
.end method

.method public a(ZLjava/lang/Runnable;)Z
    .locals 9

    .line 3091
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    .line 3092
    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getState()Lcom/android/launcher3/Workspace$State;

    move-result-object v0

    sget-object v1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-nez v0, :cond_2

    .line 3093
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->Ac:Lcom/android/launcher3/allapps/d;

    invoke-virtual {v1}, Lcom/android/launcher3/allapps/d;->nW()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 3094
    :cond_2
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-eqz v1, :cond_3

    .line 3095
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1, v2}, Lcom/android/launcher3/Workspace;->setVisibility(I)V

    .line 3096
    iget-object v3, p0, Lcom/android/launcher3/Launcher;->zI:Ldef/ayb;

    iget-object v4, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->getState()Lcom/android/launcher3/Workspace$State;

    move-result-object v5

    sget-object v6, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    move v7, p1

    move-object v8, p2

    invoke-virtual/range {v3 .. v8}, Ldef/ayb;->a(Lcom/android/launcher3/Launcher$State;Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V

    .line 3100
    :cond_3
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zZ:Landroid/view/View;

    if-eqz p1, :cond_4

    .line 3101
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zZ:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 3106
    :cond_4
    sget-object p1, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/Launcher$State;)V

    if-eqz v0, :cond_5

    .line 3110
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x20

    .line 3111
    invoke-virtual {p1, p2}, Landroid/view/View;->sendAccessibilityEvent(I)V

    :cond_5
    return v0
.end method

.method public aa(I)V
    .locals 1

    .line 3819
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->At:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected ab(Z)V
    .locals 1

    .line 2265
    invoke-static {p0, p1}, Lcom/android/launcher3/AbstractFloatingView;->a(Lcom/android/launcher3/Launcher;Z)V

    .line 2266
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->ab(Z)V

    return-void
.end method

.method public ac(Z)Z
    .locals 1

    const/4 v0, 0x0

    .line 3087
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/Launcher;->a(ZLjava/lang/Runnable;)Z

    move-result p1

    return p1
.end method

.method public ad(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 3120
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/Launcher;->e(ZZ)V

    return-void
.end method

.method public ae(Z)V
    .locals 3

    .line 4170
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->AG:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    .line 4172
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->setRequestedOrientation(I)V

    goto :goto_0

    .line 4174
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/launcher3/Launcher$35;

    invoke-direct {v0, p0}, Lcom/android/launcher3/Launcher$35;-><init>(Lcom/android/launcher3/Launcher;)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method

.method protected af(Z)V
    .locals 0

    return-void
.end method

.method protected b(Landroid/view/View;I)Landroid/animation/ValueAnimator;
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    .line 3923
    invoke-static {p1, v0, v0, v0}, Lcom/android/launcher3/ac;->a(Landroid/view/View;FFF)Landroid/animation/ObjectAnimator;

    move-result-object p1

    const-wide/16 v0, 0x1c2

    .line 3924
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    mul-int/lit8 p2, p2, 0x55

    int-to-long v0, p2

    .line 3925
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 3926
    new-instance p2, Landroid/view/animation/OvershootInterpolator;

    const v0, 0x3fa66666    # 1.3f

    invoke-direct {p2, v0}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-object p1
.end method

.method public b(Lcom/android/launcher3/af;)V
    .locals 2

    .line 3666
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->c(Lcom/android/launcher3/af;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3668
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1, v0, p1}, Lcom/android/launcher3/Workspace;->b(Landroid/view/View;Lcom/android/launcher3/aa;)V

    .line 3669
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->requestLayout()V

    :cond_0
    return-void
.end method

.method public b(Lcom/android/launcher3/util/ah;)V
    .locals 1

    .line 3832
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ak:Lcom/android/launcher3/util/ah;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    .line 3833
    iput-object p1, p0, Lcom/android/launcher3/Launcher;->Ak:Lcom/android/launcher3/util/ah;

    :cond_0
    return-void
.end method

.method public b(Lcom/android/launcher3/util/r;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/r<",
            "Lcom/android/launcher3/model/l;",
            "Lcom/android/launcher3/model/p;",
            ">;)V"
        }
    .end annotation

    .line 4119
    new-instance v0, Lcom/android/launcher3/Launcher$33;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1, p1}, Lcom/android/launcher3/Launcher$33;-><init>(Lcom/android/launcher3/Launcher;ILcom/android/launcher3/util/r;)V

    .line 4125
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->f(Ljava/lang/Runnable;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 4129
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->Ad:Lcom/android/launcher3/widget/WidgetsContainerView;

    if-eqz v1, :cond_2

    if-eqz p1, :cond_2

    .line 4130
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->ke()Ljava/util/concurrent/Executor;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 4131
    iget-object v2, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v3, Lcom/android/launcher3/Launcher$State;->WIDGETS:Lcom/android/launcher3/Launcher$State;

    if-eq v2, v3, :cond_1

    .line 4132
    invoke-interface {v1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 4135
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ad:Lcom/android/launcher3/widget/WidgetsContainerView;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/widget/WidgetsContainerView;->setWidgets(Lcom/android/launcher3/util/r;)V

    .line 4138
    :cond_2
    invoke-static {p0}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 4140
    invoke-virtual {p1}, Lcom/android/launcher3/AbstractFloatingView;->gE()V

    :cond_3
    return-void
.end method

.method public b(Lcom/android/launcher3/util/u;)V
    .locals 1
    .param p1    # Lcom/android/launcher3/util/u;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 4160
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/LauncherModel;->c(Lcom/android/launcher3/util/u;)V

    return-void
.end method

.method public b(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 3460
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-nez v0, :cond_0

    return-void

    .line 3469
    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3471
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->mO()Z

    .line 3473
    :cond_1
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->c(Ljava/util/ArrayList;)V

    .line 3477
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jb()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 3478
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->mK()V

    .line 3479
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jc()V

    .line 3482
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jZ()V

    .line 3488
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->ne()V

    return-void
.end method

.method protected b(Landroid/content/Intent;Z)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method protected c(Lcom/android/launcher3/af;)Landroid/view/View;
    .locals 8

    .line 3674
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->zJ:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 3675
    new-instance v0, Lcom/android/launcher3/PendingAppWidgetHostView;

    iget-object v2, p0, Lcom/android/launcher3/Launcher;->pk:Lcom/android/launcher3/t;

    invoke-direct {v0, p0, p1, v2, v1}, Lcom/android/launcher3/PendingAppWidgetHostView;-><init>(Landroid/content/Context;Lcom/android/launcher3/af;Lcom/android/launcher3/t;Z)V

    .line 3677
    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/Launcher;->a(Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/af;)V

    return-object v0

    :cond_0
    const/4 v0, 0x2

    .line 3688
    invoke-virtual {p1, v0}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    move-object v2, v3

    goto :goto_0

    .line 3691
    :cond_1
    invoke-virtual {p1, v1}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 3693
    iget-object v2, p0, Lcom/android/launcher3/Launcher;->zU:Lcom/android/launcher3/compat/b;

    iget-object v4, p1, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    iget-object v5, p1, Lcom/android/launcher3/af;->yl:Landroid/os/UserHandle;

    invoke-virtual {v2, v4, v5}, Lcom/android/launcher3/compat/b;->c(Landroid/content/ComponentName;Landroid/os/UserHandle;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object v2

    goto :goto_0

    .line 3695
    :cond_2
    iget-object v2, p0, Lcom/android/launcher3/Launcher;->zU:Lcom/android/launcher3/compat/b;

    iget v4, p1, Lcom/android/launcher3/af;->Cl:I

    invoke-virtual {v2, v4}, Lcom/android/launcher3/compat/b;->aU(I)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object v2

    .line 3699
    :goto_0
    invoke-virtual {p1, v0}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v0

    const/4 v4, 0x0

    if-nez v0, :cond_a

    iget v0, p1, Lcom/android/launcher3/af;->Cn:I

    if-eqz v0, :cond_a

    if-nez v2, :cond_3

    .line 3707
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/launcher3/model/j;->n(Lcom/android/launcher3/aa;)V

    return-object v3

    .line 3712
    :cond_3
    invoke-virtual {p1, v1}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_9

    const/16 v0, 0x10

    .line 3713
    invoke-virtual {p1, v0}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v5

    if-nez v5, :cond_a

    .line 3715
    iget-object v5, p0, Lcom/android/launcher3/Launcher;->zV:Lcom/android/launcher3/ae;

    invoke-virtual {v5}, Lcom/android/launcher3/ae;->allocateAppWidgetId()I

    move-result v5

    iput v5, p1, Lcom/android/launcher3/af;->Cl:I

    .line 3716
    iget v5, p1, Lcom/android/launcher3/af;->Cn:I

    or-int/2addr v0, v5

    iput v0, p1, Lcom/android/launcher3/af;->Cn:I

    .line 3720
    new-instance v0, Lcom/android/launcher3/widget/b;

    invoke-direct {v0, v2}, Lcom/android/launcher3/widget/b;-><init>(Lcom/android/launcher3/LauncherAppWidgetProviderInfo;)V

    .line 3721
    iget v5, p1, Lcom/android/launcher3/af;->spanX:I

    iput v5, v0, Lcom/android/launcher3/widget/b;->spanX:I

    .line 3722
    iget v5, p1, Lcom/android/launcher3/af;->spanY:I

    iput v5, v0, Lcom/android/launcher3/widget/b;->spanY:I

    .line 3723
    iget v5, p1, Lcom/android/launcher3/af;->zf:I

    iput v5, v0, Lcom/android/launcher3/widget/b;->zf:I

    .line 3724
    iget v5, p1, Lcom/android/launcher3/af;->zg:I

    iput v5, v0, Lcom/android/launcher3/widget/b;->zg:I

    .line 3725
    invoke-static {p0, v0}, Lcom/android/launcher3/widget/d;->a(Landroid/content/Context;Lcom/android/launcher3/widget/b;)Landroid/os/Bundle;

    move-result-object v0

    const/16 v5, 0x20

    .line 3728
    invoke-virtual {p1, v5}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 3729
    iget-object v6, p1, Lcom/android/launcher3/af;->Cp:Landroid/content/Intent;

    if-eqz v6, :cond_5

    .line 3730
    iget-object v6, p1, Lcom/android/launcher3/af;->Cp:Landroid/content/Intent;

    invoke-virtual {v6}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v6

    if-eqz v0, :cond_4

    .line 3732
    invoke-virtual {v6, v0}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :cond_4
    move-object v0, v6

    .line 3736
    :cond_5
    iget-object v6, p0, Lcom/android/launcher3/Launcher;->zU:Lcom/android/launcher3/compat/b;

    iget v7, p1, Lcom/android/launcher3/af;->Cl:I

    invoke-virtual {v6, v7, v2, v0}, Lcom/android/launcher3/compat/b;->a(ILandroid/appwidget/AppWidgetProviderInfo;Landroid/os/Bundle;)Z

    move-result v0

    .line 3742
    iput-object v3, p1, Lcom/android/launcher3/af;->Cp:Landroid/content/Intent;

    .line 3743
    iget v6, p1, Lcom/android/launcher3/af;->Cn:I

    and-int/lit8 v6, v6, -0x21

    iput v6, p1, Lcom/android/launcher3/af;->Cn:I

    if-eqz v0, :cond_8

    .line 3749
    iget-object v0, v2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->configure:Landroid/content/ComponentName;

    if-eqz v0, :cond_6

    if-eqz v5, :cond_7

    :cond_6
    const/4 v1, 0x0

    :cond_7
    iput v1, p1, Lcom/android/launcher3/af;->Cn:I

    .line 3754
    :cond_8
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/launcher3/model/j;->m(Lcom/android/launcher3/aa;)V

    goto :goto_1

    .line 3756
    :cond_9
    invoke-virtual {p1, v1}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, v2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->configure:Landroid/content/ComponentName;

    if-nez v0, :cond_a

    .line 3760
    iput v4, p1, Lcom/android/launcher3/af;->Cn:I

    .line 3761
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/launcher3/model/j;->m(Lcom/android/launcher3/aa;)V

    .line 3766
    :cond_a
    :goto_1
    iget v0, p1, Lcom/android/launcher3/af;->Cn:I

    if-nez v0, :cond_c

    if-nez v2, :cond_b

    const-string v0, "MimikkoLauncher"

    .line 3774
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Removing invalid widget: id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/android/launcher3/af;->Cl:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/hc;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 3775
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/af;)V

    return-object v3

    .line 3779
    :cond_b
    iget v0, v2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zf:I

    iput v0, p1, Lcom/android/launcher3/af;->zf:I

    .line 3780
    iget v0, v2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zg:I

    iput v0, p1, Lcom/android/launcher3/af;->zg:I

    .line 3781
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zV:Lcom/android/launcher3/ae;

    iget v1, p1, Lcom/android/launcher3/af;->Cl:I

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/launcher3/ae;->a(Landroid/content/Context;ILcom/android/launcher3/LauncherAppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v0

    goto :goto_2

    .line 3783
    :cond_c
    new-instance v0, Lcom/android/launcher3/PendingAppWidgetHostView;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->pk:Lcom/android/launcher3/t;

    invoke-direct {v0, p0, p1, v1, v4}, Lcom/android/launcher3/PendingAppWidgetHostView;-><init>(Landroid/content/Context;Lcom/android/launcher3/af;Lcom/android/launcher3/t;Z)V

    .line 3785
    :goto_2
    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/Launcher;->a(Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/af;)V

    return-object v0
.end method

.method public c(Lcom/android/launcher3/bb;)Landroid/view/View;
    .locals 2

    .line 1540
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/Launcher;->a(Landroid/view/ViewGroup;Lcom/android/launcher3/bb;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public c(JJ)Lcom/android/launcher3/CellLayout;
    .locals 3

    const-wide/16 v0, -0x65

    cmp-long v2, p1, v0

    if-nez v2, :cond_1

    .line 3045
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    if-eqz p1, :cond_0

    .line 3046
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    invoke-virtual {p1}, Lcom/android/launcher3/Hotseat;->getLayout()Lcom/android/launcher3/CellLayout;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1

    .line 3051
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1, p3, p4}, Lcom/android/launcher3/Workspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object p1

    return-object p1
.end method

.method public c(Lcom/android/launcher3/util/ah;)V
    .locals 2

    .line 3839
    new-instance v0, Lcom/android/launcher3/Launcher$22;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/Launcher$22;-><init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/util/ah;)V

    .line 3844
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->f(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 3848
    :cond_0
    new-instance v0, Lcom/android/launcher3/Launcher$24;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/Launcher$24;-><init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/util/ah;)V

    .line 3856
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragLayer;->getAlpha()F

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float p1, p1, v1

    if-gez p1, :cond_1

    .line 3857
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragLayer;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 3859
    :cond_1
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method public c(Ljava/util/ArrayList;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 3496
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 3498
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 3501
    iget-object v4, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v4, v2, v3}, Lcom/android/launcher3/Workspace;->s(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public c(Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/android/launcher3/util/u;",
            ">;)V"
        }
    .end annotation

    .line 1719
    new-instance v0, Lcom/android/launcher3/Launcher$6;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/Launcher$6;-><init>(Lcom/android/launcher3/Launcher;Ljava/util/Set;)V

    .line 1731
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->f(Ljava/lang/Runnable;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1732
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method public d(Lcom/android/launcher3/aa;)I
    .locals 2

    .line 714
    iget-wide v0, p1, Lcom/android/launcher3/aa;->id:J

    long-to-int p1, v0

    return p1
.end method

.method public d(Ljava/util/ArrayList;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 3947
    new-instance v0, Lcom/android/launcher3/Launcher$26;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1, p1}, Lcom/android/launcher3/Launcher$26;-><init>(Lcom/android/launcher3/Launcher;ILjava/util/ArrayList;)V

    .line 3952
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->f(Ljava/lang/Runnable;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 3956
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    if-eqz v1, :cond_2

    .line 3957
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->ke()Ljava/util/concurrent/Executor;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 3958
    iget-object v2, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v3, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    if-eq v2, v3, :cond_1

    .line 3960
    invoke-interface {v1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 3964
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->setApps(Ljava/util/List;)V

    .line 3967
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_3

    .line 3968
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0, p1}, Lcom/android/launcher3/ag;->d(Ljava/util/ArrayList;)V

    :cond_3
    return-void
.end method

.method protected d(ZZ)V
    .locals 0

    if-eqz p1, :cond_0

    .line 564
    sget p1, Lcom/android/launcher3/ba$r;->LauncherThemeDark:I

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->setTheme(I)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 566
    sget p1, Lcom/android/launcher3/ba$r;->LauncherThemeDarkText:I

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->setTheme(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 2417
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    invoke-super {p0, p1}, Lcom/android/launcher3/BaseActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 3

    .line 3328
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseActivity;->dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result v0

    .line 3329
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object p1

    .line 3330
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 3332
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v2, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    if-ne v1, v2, :cond_0

    .line 3333
    sget v1, Lcom/android/launcher3/ba$q;->all_apps_button_label:I

    invoke-virtual {p0, v1}, Lcom/android/launcher3/Launcher;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3334
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v2, Lcom/android/launcher3/Launcher$State;->WIDGETS:Lcom/android/launcher3/Launcher$State;

    if-ne v1, v2, :cond_1

    .line 3335
    sget v1, Lcom/android/launcher3/ba$q;->widget_button_text:I

    invoke-virtual {p0, v1}, Lcom/android/launcher3/Launcher;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3336
    :cond_1
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-eqz v1, :cond_2

    .line 3337
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->getCurrentPageDescription()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3339
    :cond_2
    sget v1, Lcom/android/launcher3/ba$q;->all_apps_home_button_label:I

    invoke-virtual {p0, v1}, Lcom/android/launcher3/Launcher;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return v0
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 2957
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/Launcher;->AE:F

    .line 2958
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 7

    .line 4204
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/launcher3/BaseActivity;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 4206
    array-length v0, p4

    if-lez v0, :cond_5

    const/4 v0, 0x0

    aget-object v1, p4, v0

    const-string v2, "--all"

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 4207
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Workspace Items"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4208
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v1

    :goto_0
    iget-object v2, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v2}, Lcom/android/launcher3/Workspace;->getPageCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 4209
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  Homescreen "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4211
    iget-object v2, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v2, v1}, Lcom/android/launcher3/Workspace;->ah(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/CellLayout;

    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v2

    const/4 v3, 0x0

    .line 4212
    :goto_1
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 4213
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 4215
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "    "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 4220
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "  Hotseat"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4221
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    invoke-virtual {v1}, Lcom/android/launcher3/Hotseat;->getLayout()Lcom/android/launcher3/CellLayout;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v1

    .line 4222
    :goto_2
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 4223
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 4225
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "    "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 4230
    :cond_4
    :try_start_0
    invoke-static {p3}, Ldef/hc;->a(Ljava/io/PrintWriter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    nop

    .line 4236
    :cond_5
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "Misc:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\tmWorkspaceLoading="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/launcher3/Launcher;->Ag:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 4238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " mPendingRequestArgs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->AD:Lcom/android/launcher3/util/PendingRequestArgs;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 4239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " mPendingActivityResult="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->AC:Lcom/android/launcher3/util/ActivityResultInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4241
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/launcher3/LauncherModel;->a(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 4243
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_6

    .line 4244
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/android/launcher3/ag;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method protected e(Landroid/view/View;)V
    .locals 2

    .line 2574
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jM()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 2575
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ldef/he;->Q(II)V

    .line 2577
    invoke-virtual {p0, v0, v0}, Lcom/android/launcher3/Launcher;->f(ZZ)V

    goto :goto_0

    .line 2579
    :cond_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    :goto_0
    return-void
.end method

.method public e(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 3997
    new-instance v0, Lcom/android/launcher3/Launcher$27;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/Launcher$27;-><init>(Lcom/android/launcher3/Launcher;Ljava/util/ArrayList;)V

    .line 4002
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->f(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4006
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    if-eqz v0, :cond_1

    .line 4007
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->k(Ljava/util/List;)V

    :cond_1
    return-void
.end method

.method e(ZZ)V
    .locals 6

    if-eqz p2, :cond_0

    .line 3130
    new-instance p2, Lcom/android/launcher3/Launcher$15;

    invoke-direct {p2, p0}, Lcom/android/launcher3/Launcher$15;-><init>(Lcom/android/launcher3/Launcher;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    move-object v5, p2

    .line 3140
    iget-object p2, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lcom/android/launcher3/Workspace;->setVisibility(I)V

    .line 3141
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zI:Ldef/ayb;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    iget-object p2, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p2}, Lcom/android/launcher3/Workspace;->getState()Lcom/android/launcher3/Workspace$State;

    move-result-object v2

    sget-object v3, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    move v4, p1

    invoke-virtual/range {v0 .. v5}, Ldef/ayb;->a(Lcom/android/launcher3/Launcher$State;Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V

    .line 3143
    sget-object p2, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    invoke-virtual {p0, p2}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/Launcher$State;)V

    .line 3147
    iget-object p2, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/Workspace;->requestDisallowInterceptTouchEvent(Z)V

    return-void
.end method

.method public f(Landroid/graphics/Rect;)V
    .locals 1

    .line 635
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->ri:Lcom/android/launcher3/k;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/k;->d(Landroid/graphics/Rect;)V

    .line 636
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->ri:Lcom/android/launcher3/k;

    const/4 v0, 0x1

    invoke-virtual {p1, p0, v0}, Lcom/android/launcher3/k;->b(Lcom/android/launcher3/Launcher;Z)V

    return-void
.end method

.method protected f(Landroid/view/View;)V
    .locals 3

    .line 2627
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 2628
    instance-of v1, v0, Lcom/android/launcher3/bb;

    if-eqz v1, :cond_8

    .line 2633
    check-cast v0, Lcom/android/launcher3/bb;

    .line 2635
    iget v1, v0, Lcom/android/launcher3/bb;->pt:I

    if-eqz v1, :cond_5

    .line 2636
    iget v1, v0, Lcom/android/launcher3/bb;->pt:I

    and-int/lit8 v1, v1, -0x5

    and-int/lit8 v1, v1, -0x9

    if-nez v1, :cond_0

    goto :goto_1

    .line 2642
    :cond_0
    iget-object p1, v0, Lcom/android/launcher3/bb;->IE:Ljava/lang/CharSequence;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 2644
    iget-object p1, v0, Lcom/android/launcher3/bb;->IE:Ljava/lang/CharSequence;

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 2648
    :cond_1
    sget p1, Lcom/android/launcher3/ba$q;->activity_not_available:I

    .line 2649
    iget v2, v0, Lcom/android/launcher3/bb;->pt:I

    and-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_2

    .line 2650
    sget p1, Lcom/android/launcher3/ba$q;->safemode_shortcut_error:I

    goto :goto_0

    .line 2651
    :cond_2
    iget v2, v0, Lcom/android/launcher3/bb;->pt:I

    and-int/lit8 v2, v2, 0x10

    if-nez v2, :cond_3

    iget v0, v0, Lcom/android/launcher3/bb;->pt:I

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_4

    .line 2653
    :cond_3
    sget p1, Lcom/android/launcher3/ba$q;->shortcut_not_available:I

    .line 2655
    :cond_4
    :goto_0
    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 2661
    :cond_5
    :goto_1
    instance-of v1, p1, Lcom/android/launcher3/BubbleTextView;

    if-eqz v1, :cond_7

    invoke-virtual {v0}, Lcom/android/launcher3/bb;->ms()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 2662
    iget-object v1, v0, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_6

    iget-object v1, v0, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    .line 2663
    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_6
    iget-object v1, v0, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v1

    .line 2664
    :goto_2
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_7

    const/4 v2, 0x4

    .line 2666
    invoke-virtual {v0, v2}, Lcom/android/launcher3/bb;->av(I)Z

    move-result v0

    .line 2665
    invoke-direct {p0, p1, v1, v0}, Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Ljava/lang/String;Z)V

    return-void

    .line 2672
    :cond_7
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->g(Landroid/view/View;)V

    return-void

    .line 2629
    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Input must be a Shortcut"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public f(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/af;",
            ">;)V"
        }
    .end annotation

    .line 4029
    new-instance v0, Lcom/android/launcher3/Launcher$29;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/Launcher$29;-><init>(Lcom/android/launcher3/Launcher;Ljava/util/ArrayList;)V

    .line 4034
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->f(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4037
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->i(Ljava/util/ArrayList;)V

    return-void
.end method

.method public f(ZZ)V
    .locals 0

    .line 3171
    invoke-direct {p0}, Lcom/android/launcher3/Launcher;->kh()V

    if-eqz p2, :cond_0

    .line 3173
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jS()V

    .line 3175
    :cond_0
    sget-object p2, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    invoke-virtual {p0, p2, p1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/Launcher$State;Z)Z

    return-void
.end method

.method protected f(Ljava/lang/Runnable;)Z
    .locals 1

    .line 3359
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->mPaused:Z

    if-eqz v0, :cond_1

    .line 3362
    instance-of v0, p1, Lcom/android/launcher3/util/x;

    if-eqz v0, :cond_0

    .line 3364
    :goto_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ai:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3367
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ai:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public findViewById(I)Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(I)TT;"
        }
    .end annotation

    .line 572
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zR:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method protected g(Landroid/view/View;)V
    .locals 3

    .line 2676
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/aa;

    .line 2678
    instance-of v1, v0, Lcom/android/launcher3/az;

    if-eqz v1, :cond_0

    .line 2679
    move-object v1, v0

    check-cast v1, Lcom/android/launcher3/az;

    .line 2680
    invoke-virtual {v1}, Lcom/android/launcher3/az;->mo()Landroid/content/Intent;

    move-result-object v1

    goto :goto_0

    .line 2682
    :cond_0
    invoke-virtual {v0}, Lcom/android/launcher3/aa;->getIntent()Landroid/content/Intent;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_2

    .line 2687
    invoke-virtual {p0, p1, v1, v0}, Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Landroid/content/Intent;Lcom/android/launcher3/aa;)Z

    move-result v0

    .line 2688
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v2

    invoke-virtual {v2, p1, v1}, Ldef/he;->a(Landroid/view/View;Landroid/content/Intent;)V

    if-eqz v0, :cond_1

    .line 2690
    instance-of v0, p1, Lcom/android/launcher3/BubbleTextView;

    if-eqz v0, :cond_1

    .line 2691
    check-cast p1, Lcom/android/launcher3/BubbleTextView;

    iput-object p1, p0, Lcom/android/launcher3/Launcher;->Aw:Lcom/android/launcher3/BubbleTextView;

    .line 2692
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->Aw:Lcom/android/launcher3/BubbleTextView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setStayPressed(Z)V

    :cond_1
    return-void

    .line 2685
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Input must have a valid intent"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public g(Ljava/lang/Runnable;)V
    .locals 1

    .line 3375
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Aj:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public g(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 4101
    new-instance v0, Lcom/android/launcher3/Launcher$32;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/Launcher$32;-><init>(Lcom/android/launcher3/Launcher;Ljava/util/ArrayList;)V

    .line 4106
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->f(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4111
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    if-eqz v0, :cond_1

    .line 4112
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->l(Ljava/util/List;)V

    .line 4113
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jS()V

    :cond_1
    return-void
.end method

.method g(ZZ)V
    .locals 0

    if-eqz p2, :cond_0

    .line 3185
    iget-object p2, p0, Lcom/android/launcher3/Launcher;->Ad:Lcom/android/launcher3/widget/WidgetsContainerView;

    invoke-virtual {p2}, Lcom/android/launcher3/widget/WidgetsContainerView;->nR()V

    .line 3187
    :cond_0
    sget-object p2, Lcom/android/launcher3/Launcher$State;->WIDGETS:Lcom/android/launcher3/Launcher$State;

    invoke-virtual {p0, p2, p1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/Launcher$State;Z)Z

    .line 3189
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->Ad:Lcom/android/launcher3/widget/WidgetsContainerView;

    new-instance p2, Lcom/android/launcher3/Launcher$16;

    invoke-direct {p2, p0}, Lcom/android/launcher3/Launcher$16;-><init>(Lcom/android/launcher3/Launcher;)V

    invoke-virtual {p1, p2}, Lcom/android/launcher3/widget/WidgetsContainerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public synthetic gU()Landroid/view/View$AccessibilityDelegate;
    .locals 1

    .line 169
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    move-result-object v0

    return-object v0
.end method

.method public getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;
    .locals 1

    .line 2093
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->An:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    return-object v0
.end method

.method public getOrientation()I
    .locals 1

    .line 1851
    iget v0, p0, Lcom/android/launcher3/Launcher;->mOrientation:I

    return v0
.end method

.method protected h(Landroid/view/View;)V
    .locals 3

    .line 2704
    instance-of v0, p1, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz v0, :cond_1

    const-string v0, "MimikkoLauncher"

    .line 2707
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onClickFolderIcon: mState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2708
    check-cast p1, Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/FolderIcon;->getFolder()Lcom/android/launcher3/folder/Folder;

    move-result-object p1

    .line 2709
    invoke-virtual {p1}, Lcom/android/launcher3/folder/Folder;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/android/launcher3/folder/Folder;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    if-ne v0, v1, :cond_0

    .line 2711
    invoke-virtual {p1}, Lcom/android/launcher3/folder/Folder;->animateOpen()V

    :cond_0
    return-void

    .line 2705
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Input must be a FolderIcon"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public hasFocus()Z
    .locals 1

    .line 1311
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->Ao:Z

    return v0
.end method

.method public i(Landroid/view/View;)Landroid/os/Bundle;
    .locals 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    .line 2879
    sget-boolean v0, Lcom/android/launcher3/bf;->Jt:Z

    if-eqz v0, :cond_1

    .line 2881
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    .line 2882
    instance-of v2, p1, Lcom/android/launcher3/BubbleTextView;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 2884
    move-object v2, p1

    check-cast v2, Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v2}, Lcom/android/launcher3/BubbleTextView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2886
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 2887
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    sub-int/2addr v0, v2

    div-int/lit8 v3, v0, 0x2

    .line 2888
    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    .line 2889
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    .line 2890
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    goto :goto_0

    :cond_0
    move v2, v0

    const/4 v0, 0x0

    .line 2893
    :goto_0
    invoke-static {p1, v3, v0, v2, v1}, Landroid/app/ActivityOptions;->makeClipRevealAnimation(Landroid/view/View;IIII)Landroid/app/ActivityOptions;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    return-object p1

    .line 2894
    :cond_1
    sget-boolean p1, Lcom/android/launcher3/bf;->Ju:Z

    if-eqz p1, :cond_2

    .line 2898
    sget p1, Lcom/android/launcher3/ba$a;->task_open_enter:I

    sget v0, Lcom/android/launcher3/ba$a;->no_anim:I

    invoke-static {p0, p1, v0}, Landroid/app/ActivityOptions;->makeCustomAnimation(Landroid/content/Context;II)Landroid/app/ActivityOptions;

    move-result-object p1

    .line 2899
    invoke-virtual {p1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    return-object p1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method iR()V
    .locals 0

    return-void
.end method

.method public iS()V
    .locals 0

    .line 559
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->recreate()V

    return-void
.end method

.method public iT()V
    .locals 1

    .line 577
    invoke-direct {p0}, Lcom/android/launcher3/Launcher;->iZ()V

    .line 578
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zP:Lcom/android/launcher3/dynamicui/b;

    invoke-virtual {v0}, Lcom/android/launcher3/dynamicui/b;->pN()V

    return-void
.end method

.method public iU()Lcom/android/launcher3/dynamicui/b;
    .locals 1

    .line 582
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zP:Lcom/android/launcher3/dynamicui/b;

    return-object v0
.end method

.method public iV()V
    .locals 1

    .line 587
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zV:Lcom/android/launcher3/ae;

    if-eqz v0, :cond_0

    .line 588
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zV:Lcom/android/launcher3/ae;

    invoke-virtual {v0}, Lcom/android/launcher3/ae;->startListening()V

    :cond_0
    return-void
.end method

.method public iW()V
    .locals 1

    .line 594
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    if-eqz v0, :cond_0

    .line 595
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    invoke-virtual {v0}, Lcom/android/launcher3/Hotseat;->iz()V

    :cond_0
    return-void
.end method

.method public iX()V
    .locals 1

    .line 602
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-eqz v0, :cond_0

    .line 603
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->nc()V

    :cond_0
    return-void
.end method

.method public iY()V
    .locals 1

    .line 609
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->mPaused:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 610
    iput-boolean v0, p0, Lcom/android/launcher3/Launcher;->zG:Z

    goto :goto_0

    .line 612
    :cond_0
    invoke-static {p0}, Lcom/android/launcher3/bf;->aj(Landroid/content/Context;)V

    :goto_0
    return-void
.end method

.method public j(Landroid/view/View;)Landroid/graphics/Rect;
    .locals 7

    const/4 v0, 0x2

    .line 2905
    new-array v0, v0, [I

    .line 2906
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 2907
    new-instance v1, Landroid/graphics/Rect;

    const/4 v2, 0x0

    aget v3, v0, v2

    const/4 v4, 0x1

    aget v5, v0, v4

    aget v2, v0, v2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v6

    add-int/2addr v2, v6

    aget v0, v0, v4

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr v0, p1

    invoke-direct {v1, v3, v5, v2, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v1
.end method

.method public jA()Landroid/content/SharedPreferences;
    .locals 1

    .line 1843
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Au:Landroid/content/SharedPreferences;

    return-object v0
.end method

.method public jB()Landroid/view/View;
    .locals 1

    .line 1847
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zZ:Landroid/view/View;

    return-object v0
.end method

.method public jC()Lcom/android/launcher3/dragndrop/b;
    .locals 1

    .line 2097
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    return-object v0
.end method

.method public jD()Z
    .locals 1

    .line 2184
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->nk()Z

    move-result v0

    return v0
.end method

.method public jE()Z
    .locals 1

    .line 2188
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->nH()Z

    move-result v0

    return v0
.end method

.method public jF()Z
    .locals 1

    .line 2208
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->Ag:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AD:Lcom/android/launcher3/util/PendingRequestArgs;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public jG()Z
    .locals 1

    .line 2212
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->Ag:Z

    return v0
.end method

.method protected jH()V
    .locals 1

    .line 2232
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 2233
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->jH()V

    :cond_0
    return-void
.end method

.method public jI()V
    .locals 1

    .line 2785
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jD()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2788
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->kj()V

    .line 2790
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jE()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2791
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->kj()V

    :cond_1
    return-void
.end method

.method protected jJ()V
    .locals 1

    .line 2800
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 2801
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->jJ()V

    :cond_0
    return-void
.end method

.method protected jK()V
    .locals 1

    .line 2815
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 2816
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->jK()V

    :cond_0
    return-void
.end method

.method public jL()Z
    .locals 1

    .line 3059
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jM()Z

    move-result v0

    return v0
.end method

.method public jM()Z
    .locals 2

    .line 3063
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ae:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public jN()Z
    .locals 2

    .line 3067
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WIDGETS:Lcom/android/launcher3/Launcher$State;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ae:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WIDGETS:Lcom/android/launcher3/Launcher$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public jP()V
    .locals 7

    .line 3252
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jQ()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 3256
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zI:Ldef/ayb;

    iget-object v2, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getState()Lcom/android/launcher3/Workspace$State;

    move-result-object v3

    sget-object v4, Lcom/android/launcher3/Workspace$State;->SPRING_LOADED:Lcom/android/launcher3/Workspace$State;

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Ldef/ayb;->a(Lcom/android/launcher3/Launcher$State;Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V

    .line 3259
    sget-object v0, Lcom/android/launcher3/Launcher$State;->WORKSPACE_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/Launcher$State;)V

    return-void
.end method

.method public jQ()Z
    .locals 2

    .line 3291
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WORKSPACE_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->APPS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WIDGETS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public jR()V
    .locals 4

    .line 3296
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->APPS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    .line 3297
    invoke-virtual {p0, v3, v2}, Lcom/android/launcher3/Launcher;->f(ZZ)V

    goto :goto_0

    .line 3298
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WIDGETS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    if-ne v0, v1, :cond_1

    .line 3299
    invoke-virtual {p0, v3, v2}, Lcom/android/launcher3/Launcher;->g(ZZ)V

    goto :goto_0

    .line 3300
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WORKSPACE_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    if-ne v0, v1, :cond_2

    .line 3301
    invoke-virtual {p0, v3}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public jS()V
    .locals 2

    .line 3310
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 3311
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->kW()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3313
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->setPredictedApps(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method jT()V
    .locals 0

    return-void
.end method

.method jU()V
    .locals 0

    return-void
.end method

.method public jV()Z
    .locals 1

    .line 3394
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->mPaused:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 3397
    iput-boolean v0, p0, Lcom/android/launcher3/Launcher;->Ah:Z

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public jW()I
    .locals 1

    .line 3409
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-eqz v0, :cond_0

    .line 3410
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public jX()V
    .locals 1

    .line 3422
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ai:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 3423
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ak:Lcom/android/launcher3/util/ah;

    if-eqz v0, :cond_0

    .line 3424
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ak:Lcom/android/launcher3/util/ah;

    invoke-virtual {v0}, Lcom/android/launcher3/util/ah;->th()V

    const/4 v0, 0x0

    .line 3425
    iput-object v0, p0, Lcom/android/launcher3/Launcher;->Ak:Lcom/android/launcher3/util/ah;

    :cond_0
    return-void
.end method

.method public jY()V
    .locals 1

    .line 3439
    invoke-static {p0}, Lcom/android/launcher3/AbstractFloatingView;->a(Lcom/android/launcher3/Launcher;)V

    const/4 v0, 0x1

    .line 3441
    invoke-direct {p0, v0}, Lcom/android/launcher3/Launcher;->aa(Z)V

    .line 3443
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-nez v0, :cond_0

    return-void

    .line 3447
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->nD()V

    .line 3448
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->mI()V

    .line 3450
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    if-eqz v0, :cond_1

    .line 3451
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    invoke-virtual {v0}, Lcom/android/launcher3/Hotseat;->iy()V

    :cond_1
    return-void
.end method

.method protected jZ()V
    .locals 0

    return-void
.end method

.method public ja()V
    .locals 1

    .line 658
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 659
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->kS()V

    :cond_0
    return-void
.end method

.method protected jb()Z
    .locals 1

    .line 667
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 668
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->jb()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected jc()V
    .locals 1

    .line 679
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 680
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->jc()V

    :cond_0
    return-void
.end method

.method protected jd()V
    .locals 1

    .line 689
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getScreenOrder()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 694
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jb()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 696
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->mK()V

    .line 697
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jc()V

    goto :goto_0

    .line 698
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->ni()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jb()Z

    move-result v0

    if-nez v0, :cond_2

    .line 699
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->mL()V

    :cond_2
    :goto_0
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public je()Z
    .locals 1

    .line 706
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jG()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public jf()Lcom/android/launcher3/popup/a;
    .locals 1

    .line 718
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ar:Lcom/android/launcher3/popup/a;

    return-object v0
.end method

.method protected jh()Z
    .locals 2

    .line 1267
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 1268
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->jh()Z

    move-result v0

    return v0

    .line 1273
    :cond_0
    sget-boolean v0, Lcom/android/launcher3/bf;->Jq:Z

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$e;->allow_rotation:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public ji()I
    .locals 1

    .line 1284
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getPaddingTop()I

    move-result v0

    return v0
.end method

.method public jl()V
    .locals 2

    .line 1376
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Af:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->clear()V

    .line 1377
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Af:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->clearSpans()V

    .line 1378
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Af:Landroid/text/SpannableStringBuilder;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return-void
.end method

.method protected jm()V
    .locals 3

    .line 1411
    sget v0, Lcom/android/launcher3/ba$j;->drag_layer:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/dragndrop/DragLayer;

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    .line 1412
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragLayer;->getFocusIndicatorHelper()Ldef/ha;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->AF:Ldef/ha;

    .line 1413
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    sget v1, Lcom/android/launcher3/ba$j;->workspace:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/Workspace;

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    .line 1414
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->u(Landroid/view/View;)V

    .line 1416
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zR:Landroid/view/View;

    const/16 v1, 0x700

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 1421
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    iget-object v2, p0, Lcom/android/launcher3/Launcher;->Ac:Lcom/android/launcher3/allapps/d;

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/launcher3/dragndrop/DragLayer;->setup(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/dragndrop/b;Lcom/android/launcher3/allapps/d;)V

    .line 1424
    sget v0, Lcom/android/launcher3/ba$j;->hotseat:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/Hotseat;

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    .line 1425
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    if-eqz v0, :cond_0

    .line 1426
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/Hotseat;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1430
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jn()V

    .line 1433
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->setHapticFeedbackEnabled(Z)V

    .line 1434
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/Workspace;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1435
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->setup(Lcom/android/launcher3/dragndrop/b;)V

    .line 1438
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->nd()V

    .line 1439
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->B(Landroid/view/View;)V

    .line 1440
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/dragndrop/b$a;)V

    .line 1443
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    sget v1, Lcom/android/launcher3/ba$j;->drop_target_bar:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/DropTargetBar;

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->rU:Lcom/android/launcher3/DropTargetBar;

    .line 1449
    sget v0, Lcom/android/launcher3/ba$j;->mimikko_apps_view:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    .line 1453
    sget v0, Lcom/android/launcher3/ba$j;->widgets_view:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/widget/WidgetsContainerView;

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->Ad:Lcom/android/launcher3/widget/WidgetsContainerView;

    .line 1456
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/b;->I(Landroid/view/View;)V

    .line 1457
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/b;->b(Lcom/android/launcher3/m;)V

    .line 1458
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->rU:Lcom/android/launcher3/DropTargetBar;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/DropTargetBar;->setup(Lcom/android/launcher3/dragndrop/b;)V

    return-void
.end method

.method protected jn()V
    .locals 2

    .line 1466
    sget v0, Lcom/android/launcher3/ba$j;->overview_panel:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->zY:Landroid/view/ViewGroup;

    .line 1469
    sget v0, Lcom/android/launcher3/ba$j;->settings_button:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1470
    new-instance v1, Lcom/android/launcher3/Launcher$38;

    invoke-direct {v1, p0}, Lcom/android/launcher3/Launcher$38;-><init>(Lcom/android/launcher3/Launcher;)V

    .line 1476
    invoke-virtual {v1, v0}, Lcom/android/launcher3/Launcher$38;->m(Landroid/view/View;)V

    .line 1479
    sget v0, Lcom/android/launcher3/ba$j;->widget_button:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->Aa:Landroid/view/View;

    .line 1480
    new-instance v0, Lcom/android/launcher3/Launcher$39;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lcom/android/launcher3/Launcher$39;-><init>(Lcom/android/launcher3/Launcher;I)V

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->Aa:Landroid/view/View;

    .line 1485
    invoke-virtual {v0, v1}, Lcom/android/launcher3/Launcher$39;->m(Landroid/view/View;)V

    .line 1488
    sget v0, Lcom/android/launcher3/ba$j;->app_hide_button:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1489
    new-instance v1, Lcom/android/launcher3/Launcher$40;

    invoke-direct {v1, p0}, Lcom/android/launcher3/Launcher$40;-><init>(Lcom/android/launcher3/Launcher;)V

    .line 1495
    invoke-virtual {v1, v0}, Lcom/android/launcher3/Launcher$40;->m(Landroid/view/View;)V

    .line 1497
    sget v0, Lcom/android/launcher3/ba$j;->sign_button:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1498
    new-instance v1, Lcom/android/launcher3/Launcher$2;

    invoke-direct {v1, p0}, Lcom/android/launcher3/Launcher$2;-><init>(Lcom/android/launcher3/Launcher;)V

    .line 1504
    invoke-virtual {v1, v0}, Lcom/android/launcher3/Launcher$2;->m(Landroid/view/View;)V

    .line 1506
    sget v0, Lcom/android/launcher3/ba$j;->batch_add_button:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1507
    new-instance v1, Lcom/android/launcher3/Launcher$3;

    invoke-direct {v1, p0}, Lcom/android/launcher3/Launcher$3;-><init>(Lcom/android/launcher3/Launcher;)V

    .line 1512
    invoke-virtual {v1, v0}, Lcom/android/launcher3/Launcher$3;->m(Landroid/view/View;)V

    .line 1515
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zY:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setAlpha(F)V

    return-void
.end method

.method public jo()Landroid/view/View;
    .locals 1

    .line 1527
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zZ:Landroid/view/View;

    return-object v0
.end method

.method public jp()Landroid/view/View;
    .locals 1

    .line 1531
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Aa:Landroid/view/View;

    return-object v0
.end method

.method public jq()Lcom/android/launcher3/dragndrop/DragLayer;
    .locals 1

    .line 1799
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    return-object v0
.end method

.method public jr()Lcom/android/launcher3/BaseContainerView;
    .locals 1

    .line 1806
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    return-object v0
.end method

.method public js()Lcom/android/launcher3/widget/WidgetsContainerView;
    .locals 1

    .line 1811
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ad:Lcom/android/launcher3/widget/WidgetsContainerView;

    return-object v0
.end method

.method public jt()Lcom/android/launcher3/Workspace;
    .locals 1

    .line 1815
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    return-object v0
.end method

.method public ju()Lcom/android/launcher3/Hotseat;
    .locals 1

    .line 1819
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    return-object v0
.end method

.method public jv()Landroid/view/ViewGroup;
    .locals 1

    .line 1823
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zY:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public jw()Lcom/android/launcher3/DropTargetBar;
    .locals 1

    .line 1827
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->rU:Lcom/android/launcher3/DropTargetBar;

    return-object v0
.end method

.method public jx()Lcom/android/launcher3/ae;
    .locals 1

    .line 1831
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zV:Lcom/android/launcher3/ae;

    return-object v0
.end method

.method public jy()Lcom/android/launcher3/LauncherModel;
    .locals 1

    .line 1835
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    return-object v0
.end method

.method public jz()Lcom/android/launcher3/model/j;
    .locals 1

    .line 1839
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Am:Lcom/android/launcher3/model/j;

    return-object v0
.end method

.method public k(Landroid/view/View;)Z
    .locals 1

    .line 3036
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    instance-of v0, p1, Lcom/android/launcher3/CellLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    .line 3037
    invoke-virtual {v0}, Lcom/android/launcher3/Hotseat;->getLayout()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public ka()V
    .locals 4

    .line 3870
    new-instance v0, Lcom/android/launcher3/Launcher$25;

    invoke-direct {v0, p0}, Lcom/android/launcher3/Launcher$25;-><init>(Lcom/android/launcher3/Launcher;)V

    .line 3876
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->f(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 3882
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->nC()V

    const/4 v0, 0x0

    .line 3884
    invoke-direct {p0, v0}, Lcom/android/launcher3/Launcher;->aa(Z)V

    .line 3886
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->AC:Lcom/android/launcher3/util/ActivityResultInfo;

    if-eqz v1, :cond_1

    .line 3887
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->AC:Lcom/android/launcher3/util/ActivityResultInfo;

    iget v1, v1, Lcom/android/launcher3/util/ActivityResultInfo;->requestCode:I

    iget-object v2, p0, Lcom/android/launcher3/Launcher;->AC:Lcom/android/launcher3/util/ActivityResultInfo;

    iget v2, v2, Lcom/android/launcher3/util/ActivityResultInfo;->resultCode:I

    iget-object v3, p0, Lcom/android/launcher3/Launcher;->AC:Lcom/android/launcher3/util/ActivityResultInfo;

    iget-object v3, v3, Lcom/android/launcher3/util/ActivityResultInfo;->yq:Landroid/content/Intent;

    invoke-direct {p0, v1, v2, v3}, Lcom/android/launcher3/Launcher;->b(IILandroid/content/Intent;)V

    const/4 v1, 0x0

    .line 3889
    iput-object v1, p0, Lcom/android/launcher3/Launcher;->AC:Lcom/android/launcher3/util/ActivityResultInfo;

    :cond_1
    const/4 v1, 0x2

    .line 3892
    invoke-static {v1, p0}, Lcom/android/launcher3/InstallShortcutReceiver;->a(ILandroid/content/Context;)V

    .line 3906
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->Ar:Lcom/android/launcher3/popup/a;

    invoke-static {v1}, Lcom/android/launcher3/notification/NotificationListener;->a(Lcom/android/launcher3/notification/NotificationListener$b;)V

    .line 3908
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v1, :cond_2

    .line 3909
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v1, v0}, Lcom/android/launcher3/ag;->aj(Z)V

    :cond_2
    const-string v0, "Launcher3#init"

    .line 3914
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method

.method protected kb()Z
    .locals 5

    .line 3918
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v2}, Lcom/android/launcher3/dragndrop/b;->pm()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public kc()Z
    .locals 1

    .line 3931
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->ri:Lcom/android/launcher3/k;

    invoke-virtual {v0}, Lcom/android/launcher3/k;->ih()Z

    move-result v0

    return v0
.end method

.method public kd()I
    .locals 1

    .line 3935
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 3936
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->kd()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public ke()Ljava/util/concurrent/Executor;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 3978
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ak:Lcom/android/launcher3/util/ah;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ak:Lcom/android/launcher3/util/ah;

    invoke-virtual {v0}, Lcom/android/launcher3/util/ah;->tf()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ak:Lcom/android/launcher3/util/ah;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public kf()V
    .locals 1

    .line 4150
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getState()Lcom/android/launcher3/Workspace$State;

    move-result-object v0

    iget-boolean v0, v0, Lcom/android/launcher3/Workspace$State;->shouldUpdateWidget:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 4151
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->b(Lcom/android/launcher3/util/u;)V

    :cond_0
    return-void
.end method

.method public kg()V
    .locals 1

    .line 4164
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->AG:Z

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    .line 4165
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->setRequestedOrientation(I)V

    :cond_0
    return-void
.end method

.method protected kj()V
    .locals 2

    .line 4196
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->az(Z)V

    return-void
.end method

.method public kl()V
    .locals 1

    const/4 v0, 0x1

    .line 4343
    iput-boolean v0, p0, Lcom/android/launcher3/Launcher;->Ax:Z

    return-void
.end method

.method public km()V
    .locals 2

    .line 4362
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->Ax:Z

    if-eqz v0, :cond_0

    const-string v0, "MimikkoLauncher"

    const-string v1, "Launcher3 workWallpaperIfNecessary..."

    .line 4363
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 4364
    iput-boolean v0, p0, Lcom/android/launcher3/Launcher;->Ax:Z

    .line 4365
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-eqz v0, :cond_0

    .line 4366
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->na()V

    :cond_0
    return-void
.end method

.method public kn()V
    .locals 0

    return-void
.end method

.method public ko()V
    .locals 0

    return-void
.end method

.method public onAccessibilityStateChanged(Z)V
    .locals 1

    .line 2778
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    if-nez v0, :cond_0

    return-void

    .line 2781
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->onAccessibilityStateChanged(Z)V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 898
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/Launcher;->b(IILandroid/content/Intent;)V

    .line 899
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 900
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0, p1, p2, p3}, Lcom/android/launcher3/ag;->onActivityResult(IILandroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method public onAttachedToWindow()V
    .locals 1

    .line 1738
    invoke-super {p0}, Lcom/android/launcher3/BaseActivity;->onAttachedToWindow()V

    .line 1739
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/o;->d(Landroid/view/View;)V

    .line 1741
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 1742
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->onAttachedToWindow()V

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 5

    .line 2422
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->kR()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2426
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/b;->isDragging()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2427
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/b;->pk()V

    return-void

    .line 2433
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v0

    .line 2434
    invoke-static {p0}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_5

    .line 2436
    invoke-virtual {v1}, Lcom/android/launcher3/AbstractFloatingView;->getActiveTextView()Lcom/android/launcher3/ExtendedEditText;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 2437
    invoke-virtual {v1}, Lcom/android/launcher3/AbstractFloatingView;->getActiveTextView()Lcom/android/launcher3/ExtendedEditText;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/ExtendedEditText;->iu()V

    goto :goto_1

    .line 2439
    :cond_2
    instance-of v3, v1, Lcom/android/launcher3/popup/PopupContainerWithArrow;

    if-eqz v3, :cond_3

    .line 2441
    invoke-virtual {v1}, Lcom/android/launcher3/AbstractFloatingView;->getExtendedTouchView()Landroid/view/View;

    move-result-object v3

    const/16 v4, 0x9

    .line 2440
    invoke-virtual {v0, v2, v3, v4}, Ldef/he;->b(ILandroid/view/View;I)V

    goto :goto_0

    .line 2442
    :cond_3
    instance-of v3, v1, Lcom/android/launcher3/folder/Folder;

    if-eqz v3, :cond_4

    .line 2443
    move-object v3, v1

    check-cast v3, Lcom/android/launcher3/folder/Folder;

    .line 2444
    invoke-virtual {v3}, Lcom/android/launcher3/folder/Folder;->getFolderIcon()Lcom/android/launcher3/folder/FolderIcon;

    move-result-object v3

    const/4 v4, 0x3

    .line 2443
    invoke-virtual {v0, v2, v3, v4}, Ldef/he;->b(ILandroid/view/View;I)V

    .line 2446
    :cond_4
    :goto_0
    invoke-virtual {v1, v2}, Lcom/android/launcher3/AbstractFloatingView;->close(Z)V

    goto :goto_1

    .line 2448
    :cond_5
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jM()Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, 0x4

    .line 2449
    invoke-virtual {v0, v2, v1}, Ldef/he;->P(II)V

    .line 2450
    invoke-virtual {p0, v2}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    goto :goto_1

    .line 2451
    :cond_6
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jN()Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v1, 0x5

    .line 2452
    invoke-virtual {v0, v2, v1}, Ldef/he;->P(II)V

    .line 2453
    invoke-virtual {p0, v2}, Lcom/android/launcher3/Launcher;->ad(Z)V

    goto :goto_1

    .line 2454
    :cond_7
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v1, 0x6

    .line 2455
    invoke-virtual {v0, v2, v1}, Ldef/he;->P(II)V

    .line 2456
    invoke-virtual {p0, v2}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    goto :goto_1

    .line 2459
    :cond_8
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->nq()V

    .line 2462
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->ng()V

    :goto_1
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 2475
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 2479
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->mW()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 2483
    :cond_1
    instance-of v0, p1, Lcom/android/launcher3/Workspace;

    const/4 v1, 0x1

    const/4 v2, 0x6

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    .line 2484
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2485
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    .line 2487
    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v0

    .line 2485
    invoke-virtual {p1, v3, v3, v2, v0}, Ldef/he;->c(IIII)V

    .line 2488
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    :cond_2
    return-void

    .line 2493
    :cond_3
    instance-of v0, p1, Lcom/android/launcher3/CellLayout;

    if-eqz v0, :cond_5

    .line 2494
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2495
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->indexOfChild(Landroid/view/View;)I

    move-result p1

    .line 2496
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v0

    invoke-virtual {v0, v3, v3, v2, p1}, Ldef/he;->c(IIII)V

    .line 2499
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->ay(I)V

    .line 2500
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    :cond_4
    return-void

    .line 2505
    :cond_5
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 2506
    instance-of v1, v0, Lcom/android/launcher3/bb;

    if-eqz v1, :cond_6

    .line 2507
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->f(Landroid/view/View;)V

    goto :goto_1

    .line 2508
    :cond_6
    instance-of v1, v0, Lcom/android/launcher3/q;

    if-eqz v1, :cond_7

    .line 2509
    instance-of v0, p1, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz v0, :cond_b

    .line 2510
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->h(Landroid/view/View;)V

    goto :goto_1

    .line 2512
    :cond_7
    instance-of v1, p1, Lcom/android/launcher3/pageindicators/PageIndicator;

    if-nez v1, :cond_a

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zZ:Landroid/view/View;

    if-ne p1, v1, :cond_8

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zZ:Landroid/view/View;

    if-eqz v1, :cond_8

    goto :goto_0

    .line 2515
    :cond_8
    instance-of v1, v0, Lcom/android/launcher3/e;

    if-eqz v1, :cond_9

    .line 2516
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->g(Landroid/view/View;)V

    goto :goto_1

    .line 2517
    :cond_9
    instance-of v0, v0, Lcom/android/launcher3/af;

    if-eqz v0, :cond_b

    .line 2518
    instance-of v0, p1, Lcom/android/launcher3/PendingAppWidgetHostView;

    if-eqz v0, :cond_b

    .line 2519
    check-cast p1, Lcom/android/launcher3/PendingAppWidgetHostView;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/PendingAppWidgetHostView;)V

    goto :goto_1

    .line 2514
    :cond_a
    :goto_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->e(Landroid/view/View;)V

    :cond_b
    :goto_1
    return-void
.end method

.method public onClickAddWidgetButton(Landroid/view/View;)V
    .locals 1

    .line 2722
    iget-boolean p1, p0, Lcom/android/launcher3/Launcher;->zJ:Z

    if-eqz p1, :cond_0

    .line 2723
    sget p1, Lcom/android/launcher3/ba$q;->safemode_widget_error:I

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 2725
    invoke-virtual {p0, p1, p1}, Lcom/android/launcher3/Launcher;->g(ZZ)V

    :goto_0
    return-void
.end method

.method public onClickSettingsButton(Landroid/view/View;)V
    .locals 2

    .line 2769
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.APPLICATION_PREFERENCES"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2770
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 2771
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->j(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setSourceBounds(Landroid/graphics/Rect;)V

    const/high16 v1, 0x10000000

    .line 2772
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2773
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->i(Landroid/view/View;)Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/Launcher;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void
.end method

.method public onClickWallpaperPicker(Landroid/view/View;)V
    .locals 5

    .line 2734
    invoke-static {p0}, Lcom/android/launcher3/bf;->ah(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2735
    sget p1, Lcom/android/launcher3/ba$q;->msg_disabled_by_admin:I

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 2739
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v2, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v2}, Lcom/android/launcher3/Workspace;->getPageNearestToCenterOfScreen()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/launcher3/Workspace;->am(I)I

    move-result v0

    .line 2740
    iget-object v2, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v2, v2, Lcom/android/launcher3/Workspace;->Le:Lcom/android/launcher3/util/ai;

    invoke-virtual {v2, v0}, Lcom/android/launcher3/util/ai;->bJ(I)F

    move-result v0

    .line 2741
    new-instance v2, Lcom/android/launcher3/util/PendingRequestArgs;

    new-instance v3, Lcom/android/launcher3/aa;

    invoke-direct {v3}, Lcom/android/launcher3/aa;-><init>()V

    invoke-direct {v2, v3}, Lcom/android/launcher3/util/PendingRequestArgs;-><init>(Lcom/android/launcher3/aa;)V

    invoke-virtual {p0, v2}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/util/PendingRequestArgs;)V

    .line 2742
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SET_WALLPAPER"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "com.android.launcher3.WALLPAPER_OFFSET"

    .line 2743
    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    move-result-object v0

    .line 2745
    sget v2, Lcom/android/launcher3/ba$q;->wallpaper_picker_package:I

    invoke-virtual {p0, v2}, Lcom/android/launcher3/Launcher;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 2746
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_1

    .line 2748
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 2751
    :cond_1
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->j(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setSourceBounds(Landroid/graphics/Rect;)V

    const/16 v2, 0xa

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    .line 2755
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->i(Landroid/view/View;)Landroid/os/Bundle;

    move-result-object p1

    goto :goto_0

    :cond_2
    move-object p1, v4

    .line 2753
    :goto_0
    invoke-virtual {p0, v0, v2, p1}, Lcom/android/launcher3/Launcher;->startActivityForResult(Landroid/content/Intent;ILandroid/os/Bundle;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 2757
    :catch_0
    invoke-virtual {p0, v4}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/util/PendingRequestArgs;)V

    .line 2758
    sget p1, Lcom/android/launcher3/ba$q;->activity_not_found:I

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    const-string v0, "MimikkoLauncher"

    const-string v1, "in Launcher onCreate"

    .line 395
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 415
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->kO()V

    .line 424
    :cond_0
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 426
    invoke-static {p0}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v0

    .line 429
    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/android/launcher3/y;->R(Landroid/content/Context;)Lcom/android/launcher3/k;

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/Launcher;->ri:Lcom/android/launcher3/k;

    .line 430
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->gW()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 431
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 432
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    .line 433
    invoke-virtual {v1, v2}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 434
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->ri:Lcom/android/launcher3/k;

    invoke-virtual {v1, p0, v2}, Lcom/android/launcher3/k;->a(Landroid/content/Context;Landroid/graphics/Point;)Lcom/android/launcher3/k;

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/Launcher;->ri:Lcom/android/launcher3/k;

    :cond_1
    const/4 v1, 0x1

    .line 438
    iput v1, p0, Lcom/android/launcher3/Launcher;->mOrientation:I

    .line 439
    invoke-static {p0}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    iput-object v2, p0, Lcom/android/launcher3/Launcher;->Au:Landroid/content/SharedPreferences;

    .line 440
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/PackageManager;->isSafeMode()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/launcher3/Launcher;->zJ:Z

    .line 441
    invoke-virtual {v0, p0}, Lcom/android/launcher3/ad;->d(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/LauncherModel;

    move-result-object v2

    iput-object v2, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    .line 443
    iget-object v2, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {v2}, Lcom/android/launcher3/LauncherModel;->lg()V

    .line 445
    iget-object v2, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    iget-object v3, p0, Lcom/android/launcher3/Launcher;->ri:Lcom/android/launcher3/k;

    invoke-virtual {v3}, Lcom/android/launcher3/k;->ih()Z

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/launcher3/LauncherModel;->ak(Z)Lcom/android/launcher3/model/j;

    move-result-object v2

    iput-object v2, p0, Lcom/android/launcher3/Launcher;->Am:Lcom/android/launcher3/model/j;

    .line 446
    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->pk:Lcom/android/launcher3/t;

    .line 447
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    new-instance v0, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    invoke-direct {v0, p0}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;-><init>(Lcom/android/launcher3/Launcher;)V

    goto :goto_0

    :cond_2
    move-object v0, v2

    :goto_0
    iput-object v0, p0, Lcom/android/launcher3/Launcher;->An:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    .line 450
    new-instance v0, Lcom/android/launcher3/dragndrop/b;

    invoke-direct {v0, p0}, Lcom/android/launcher3/dragndrop/b;-><init>(Lcom/android/launcher3/Launcher;)V

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    .line 455
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/b;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/b;-><init>(Lcom/android/launcher3/Launcher;)V

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->Ac:Lcom/android/launcher3/allapps/d;

    .line 460
    new-instance v0, Ldef/ayb;

    iget-object v3, p0, Lcom/android/launcher3/Launcher;->Ac:Lcom/android/launcher3/allapps/d;

    invoke-direct {v0, p0, v3}, Ldef/ayb;-><init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/allapps/d;)V

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->zI:Ldef/ayb;

    .line 463
    invoke-static {p0}, Lcom/android/launcher3/compat/b;->am(Landroid/content/Context;)Lcom/android/launcher3/compat/b;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->zU:Lcom/android/launcher3/compat/b;

    .line 465
    new-instance v0, Lcom/android/launcher3/ae;

    invoke-direct {v0, p0}, Lcom/android/launcher3/ae;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->zV:Lcom/android/launcher3/ae;

    .line 466
    sget-boolean v0, Lcom/android/launcher3/bf;->Jt:Z

    if-eqz v0, :cond_3

    .line 467
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zV:Lcom/android/launcher3/ae;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/ae;->a(Lcom/android/launcher3/ae$a;)V

    .line 469
    :cond_3
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zV:Lcom/android/launcher3/ae;

    invoke-virtual {v0}, Lcom/android/launcher3/ae;->startListening()V

    const/4 v0, 0x0

    .line 474
    iput-boolean v0, p0, Lcom/android/launcher3/Launcher;->mPaused:Z

    .line 476
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    sget v4, Lcom/android/launcher3/ba$m;->launcher:I

    invoke-virtual {v3, v4, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lcom/android/launcher3/Launcher;->zR:Landroid/view/View;

    .line 478
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jm()V

    .line 479
    iget-object v3, p0, Lcom/android/launcher3/Launcher;->ri:Lcom/android/launcher3/k;

    invoke-virtual {v3, p0, v0}, Lcom/android/launcher3/k;->b(Lcom/android/launcher3/Launcher;Z)V

    .line 480
    invoke-direct {p0}, Lcom/android/launcher3/Launcher;->iZ()V

    .line 482
    new-instance v3, Lcom/android/launcher3/popup/a;

    invoke-direct {v3, p0}, Lcom/android/launcher3/popup/a;-><init>(Lcom/android/launcher3/Launcher;)V

    iput-object v3, p0, Lcom/android/launcher3/Launcher;->Ar:Lcom/android/launcher3/popup/a;

    const-string v3, "accessibility"

    .line 484
    invoke-virtual {p0, v3}, Lcom/android/launcher3/Launcher;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/accessibility/AccessibilityManager;

    .line 485
    invoke-virtual {v3, p0}, Landroid/view/accessibility/AccessibilityManager;->addAccessibilityStateChangeListener(Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;)Z

    .line 487
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jT()V

    .line 489
    invoke-direct {p0, p1}, Lcom/android/launcher3/Launcher;->d(Landroid/os/Bundle;)V

    const/16 v3, -0x3e9

    if-eqz p1, :cond_4

    const-string v4, "launcher.current_screen"

    .line 499
    invoke-virtual {p1, v4, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 501
    :cond_4
    iget-object v4, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {v4, v3}, Lcom/android/launcher3/LauncherModel;->ad(I)Z

    move-result v4

    if-nez v4, :cond_5

    .line 504
    iget-object v3, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/android/launcher3/dragndrop/DragLayer;->setAlpha(F)V

    goto :goto_1

    .line 507
    :cond_5
    iget-object v4, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v4, v3}, Lcom/android/launcher3/Workspace;->setCurrentPage(I)V

    .line 509
    invoke-direct {p0, v1}, Lcom/android/launcher3/Launcher;->aa(Z)V

    .line 513
    :goto_1
    new-instance v3, Landroid/text/SpannableStringBuilder;

    invoke-direct {v3}, Landroid/text/SpannableStringBuilder;-><init>()V

    iput-object v3, p0, Lcom/android/launcher3/Launcher;->Af:Landroid/text/SpannableStringBuilder;

    .line 514
    iget-object v3, p0, Lcom/android/launcher3/Launcher;->Af:Landroid/text/SpannableStringBuilder;

    invoke-static {v3, v0}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    .line 516
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/android/launcher3/ba$e;->allow_rotation:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/launcher3/Launcher;->AG:Z

    .line 519
    iget-boolean v3, p0, Lcom/android/launcher3/Launcher;->AG:Z

    if-nez v3, :cond_6

    .line 520
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/android/launcher3/bf;->ad(Landroid/content/Context;)Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/launcher3/Launcher;->AG:Z

    .line 521
    new-instance v3, Lcom/android/launcher3/Launcher$e;

    invoke-direct {v3, p0, v2}, Lcom/android/launcher3/Launcher$e;-><init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/Launcher$1;)V

    iput-object v3, p0, Lcom/android/launcher3/Launcher;->AH:Lcom/android/launcher3/Launcher$e;

    .line 522
    iget-object v2, p0, Lcom/android/launcher3/Launcher;->Au:Landroid/content/SharedPreferences;

    iget-object v3, p0, Lcom/android/launcher3/Launcher;->AH:Lcom/android/launcher3/Launcher$e;

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 525
    :cond_6
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/android/launcher3/dragndrop/PinItemDragListener;->a(Lcom/android/launcher3/Launcher;Landroid/content/Intent;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 527
    iput-boolean v1, p0, Lcom/android/launcher3/Launcher;->AG:Z

    .line 532
    :cond_7
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->iR()V

    .line 534
    iget-object v2, p0, Lcom/android/launcher3/Launcher;->zR:Landroid/view/View;

    invoke-virtual {p0, v2}, Lcom/android/launcher3/Launcher;->setContentView(Landroid/view/View;)V

    .line 537
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    const-string v3, "android.intent.action.SCREEN_OFF"

    .line 538
    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "android.intent.action.USER_PRESENT"

    .line 539
    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 540
    iget-object v3, p0, Lcom/android/launcher3/Launcher;->AJ:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v3, v2}, Lcom/android/launcher3/Launcher;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 541
    iput-boolean v1, p0, Lcom/android/launcher3/Launcher;->Aq:Z

    .line 543
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->gX()Lcom/android/launcher3/util/aa;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$d;->isWorkspaceDarkText:I

    .line 544
    invoke-static {p0, v2}, Lcom/android/launcher3/util/ac;->i(Landroid/content/Context;I)Z

    move-result v2

    .line 543
    invoke-virtual {v1, v0, v2}, Lcom/android/launcher3/util/aa;->e(IZ)V

    .line 546
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_8

    .line 547
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0, p1}, Lcom/android/launcher3/ag;->onCreate(Landroid/os/Bundle;)V

    .line 551
    :cond_8
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/LauncherModel;->X(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/launcher3/Launcher;->Ay:Z

    const-string p1, "MimikkoLauncher"

    const-string v0, "in Launcher onCreate end"

    .line 554
    invoke-static {p1, v0}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 4

    .line 2044
    invoke-super {p0}, Lcom/android/launcher3/BaseActivity;->onDestroy()V

    .line 2046
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AJ:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 2047
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->AB:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2048
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->nB()V

    .line 2053
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/LauncherModel;->b(Lcom/android/launcher3/LauncherModel$b;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2054
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {v0}, Lcom/android/launcher3/LauncherModel;->lc()V

    .line 2055
    invoke-static {p0}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ad;->d(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/LauncherModel;

    .line 2058
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AH:Lcom/android/launcher3/Launcher$e;

    if-eqz v0, :cond_1

    .line 2059
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Au:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/android/launcher3/Launcher;->AH:Lcom/android/launcher3/Launcher$e;

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 2063
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zV:Lcom/android/launcher3/ae;

    invoke-virtual {v0}, Lcom/android/launcher3/ae;->stopListening()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v2, "MimikkoLauncher"

    const-string v3, "problem while stopping AppWidgetHost during Launcher destruction"

    .line 2065
    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2067
    :goto_0
    iput-object v1, p0, Lcom/android/launcher3/Launcher;->zV:Lcom/android/launcher3/ae;

    .line 2069
    invoke-static {}, Landroid/text/method/TextKeyListener;->getInstance()Landroid/text/method/TextKeyListener;

    move-result-object v0

    invoke-virtual {v0}, Landroid/text/method/TextKeyListener;->release()V

    const-string v0, "accessibility"

    .line 2071
    invoke-virtual {p0, v0}, Lcom/android/launcher3/Launcher;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    .line 2072
    invoke-virtual {v0, p0}, Landroid/view/accessibility/AccessibilityManager;->removeAccessibilityStateChangeListener(Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;)Z

    .line 2082
    invoke-static {}, Lcom/android/launcher3/ac;->ks()V

    .line 2084
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jX()V

    .line 2086
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_2

    .line 2087
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->onDestroy()V

    :cond_2
    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 1

    .line 1748
    invoke-super {p0}, Lcom/android/launcher3/BaseActivity;->onDetachedFromWindow()V

    .line 1750
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 1751
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->onDetachedFromWindow()V

    :cond_0
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 5

    .line 1322
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result v0

    .line 1323
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/BaseActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v1

    const/4 v2, 0x1

    if-lez v0, :cond_0

    .line 1324
    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v1, :cond_1

    .line 1325
    invoke-direct {p0}, Lcom/android/launcher3/Launcher;->jj()Z

    move-result v3

    if-eqz v3, :cond_1

    if-eqz v0, :cond_1

    .line 1326
    invoke-static {}, Landroid/text/method/TextKeyListener;->getInstance()Landroid/text/method/TextKeyListener;

    move-result-object v0

    iget-object v3, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v4, p0, Lcom/android/launcher3/Launcher;->Af:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0, v3, v4, p1, p2}, Landroid/text/method/TextKeyListener;->onKeyDown(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1328
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Af:Landroid/text/SpannableStringBuilder;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Af:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 1335
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->onSearchRequested()Z

    move-result p1

    return p1

    :cond_1
    const/16 v0, 0x52

    if-ne p1, v0, :cond_2

    .line 1340
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isLongPress()Z

    move-result p1

    if-eqz p1, :cond_2

    return v2

    :cond_2
    return v1
.end method

.method public onKeyShortcut(ILandroid/view/KeyEvent;)Z
    .locals 4

    .line 4277
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/BaseActivity;->onKeyShortcut(ILandroid/view/KeyEvent;)Z

    move-result v0

    .line 4279
    sget-boolean v1, Lcom/android/launcher3/bf;->Jv:Z

    if-nez v1, :cond_0

    return v0

    :cond_0
    const/16 v1, 0x1000

    .line 4283
    invoke-virtual {p2, v1}, Landroid/view/KeyEvent;->hasModifiers(I)Z

    move-result p2

    if-eqz p2, :cond_4

    const/16 p2, 0x1d

    const/4 v1, 0x1

    if-eq p1, p2, :cond_3

    const/16 p2, 0x2b

    if-eq p1, p2, :cond_2

    const/16 p2, 0x2f

    if-eq p1, p2, :cond_1

    goto :goto_0

    .line 4292
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getCurrentFocus()Landroid/view/View;

    move-result-object p1

    .line 4293
    instance-of p2, p1, Lcom/android/launcher3/BubbleTextView;

    if-eqz p2, :cond_4

    .line 4294
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    instance-of p2, p2, Lcom/android/launcher3/aa;

    if-eqz p2, :cond_4

    iget-object p2, p0, Lcom/android/launcher3/Launcher;->An:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    .line 4296
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/aa;

    sget v3, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->Nl:I

    .line 4295
    invoke-virtual {p2, p1, v2, v3}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->a(Landroid/view/View;Lcom/android/launcher3/aa;I)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 4298
    invoke-static {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->h(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/popup/PopupContainerWithArrow;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->requestFocus()Z

    return v1

    .line 4304
    :cond_2
    new-instance p1, Ldef/gx;

    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getCurrentFocus()Landroid/view/View;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Ldef/gx;-><init>(Lcom/android/launcher3/Launcher;Landroid/view/View;)V

    invoke-virtual {p1}, Ldef/gx;->qU()Z

    move-result p1

    if-eqz p1, :cond_4

    return v1

    .line 4286
    :cond_3
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object p2, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    if-ne p1, p2, :cond_4

    .line 4287
    invoke-virtual {p0, v1, v1}, Lcom/android/launcher3/Launcher;->f(ZZ)V

    return v1

    :cond_4
    :goto_0
    return v0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/16 v0, 0x52

    if-ne p1, v0, :cond_1

    .line 1351
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jD()Z

    move-result p1

    const/4 p2, 0x1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/b;->isDragging()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1353
    invoke-static {p0}, Lcom/android/launcher3/AbstractFloatingView;->a(Lcom/android/launcher3/Launcher;)V

    .line 1356
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->nq()V

    .line 1359
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v0, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    .line 1360
    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->mV()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1361
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zY:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->requestFocus()Z

    .line 1362
    invoke-virtual {p0, p2, p2}, Lcom/android/launcher3/Launcher;->e(ZZ)V

    :cond_0
    return p2

    .line 1367
    :cond_1
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/BaseActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 7

    .line 2963
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->je()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2965
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jF()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 2967
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v2, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    if-eq v0, v2, :cond_2

    return v1

    .line 2970
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->ri:Lcom/android/launcher3/k;

    iget v2, p0, Lcom/android/launcher3/Launcher;->AE:F

    .line 2971
    invoke-virtual {v0, v2}, Lcom/android/launcher3/k;->n(F)Z

    move-result v0

    .line 2973
    instance-of v2, p1, Lcom/android/launcher3/Workspace;

    const/4 v3, 0x1

    if-eqz v2, :cond_5

    .line 2974
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result p1

    if-nez p1, :cond_4

    .line 2975
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->mH()Z

    move-result p1

    if-nez p1, :cond_3

    if-nez v0, :cond_3

    .line 2976
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    .line 2978
    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v0

    .line 2976
    invoke-virtual {p1, v3, v1, v3, v0}, Ldef/he;->c(IIII)V

    .line 2979
    invoke-virtual {p0, v3}, Lcom/android/launcher3/Launcher;->ad(Z)V

    .line 2980
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1, v1, v3}, Lcom/android/launcher3/Workspace;->performHapticFeedback(II)Z

    return v3

    :cond_3
    return v1

    :cond_4
    return v1

    .line 2993
    :cond_5
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/android/launcher3/aa;

    const/4 v4, 0x0

    if-eqz v2, :cond_6

    .line 2994
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/aa;

    .line 2995
    new-instance v5, Lcom/android/launcher3/CellLayout$a;

    invoke-direct {v5, p1, v2}, Lcom/android/launcher3/CellLayout$a;-><init>(Landroid/view/View;Lcom/android/launcher3/aa;)V

    .line 2996
    iget-object v2, v5, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    .line 2997
    iput-object v4, p0, Lcom/android/launcher3/Launcher;->AD:Lcom/android/launcher3/util/PendingRequestArgs;

    move-object v4, v5

    goto :goto_0

    :cond_6
    move-object v2, v4

    .line 3002
    :goto_0
    iget-object v5, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v5}, Lcom/android/launcher3/dragndrop/b;->isDragging()Z

    move-result v5

    if-nez v5, :cond_b

    if-nez v2, :cond_9

    .line 3005
    iget-object v2, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v2}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 3006
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->x(Landroid/view/View;)Z

    .line 3007
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object p1

    const/4 v0, 0x6

    invoke-virtual {p1, v3, v1, v0}, Ldef/he;->g(III)V

    goto :goto_1

    :cond_7
    if-eqz v0, :cond_8

    return v1

    .line 3013
    :cond_8
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    .line 3015
    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v0

    .line 3013
    invoke-virtual {p1, v3, v1, v3, v0}, Ldef/he;->c(IIII)V

    .line 3016
    invoke-virtual {p0, v3}, Lcom/android/launcher3/Launcher;->ad(Z)V

    .line 3018
    :goto_1
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1, v1, v3}, Lcom/android/launcher3/Workspace;->performHapticFeedback(II)Z

    goto :goto_2

    .line 3022
    :cond_9
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->k(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/android/launcher3/Launcher;->ri:Lcom/android/launcher3/k;

    iget-object p1, p1, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zX:Lcom/android/launcher3/Hotseat;

    iget v5, v4, Lcom/android/launcher3/CellLayout$a;->tN:I

    iget v6, v4, Lcom/android/launcher3/CellLayout$a;->tO:I

    .line 3023
    invoke-virtual {v0, v5, v6}, Lcom/android/launcher3/Hotseat;->p(II)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/y;->Z(I)Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 v1, 0x1

    .line 3025
    :cond_a
    instance-of p1, v2, Lcom/android/launcher3/folder/Folder;

    if-nez p1, :cond_b

    if-nez v1, :cond_b

    .line 3027
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    new-instance v0, Lcom/android/launcher3/dragndrop/d;

    invoke-direct {v0}, Lcom/android/launcher3/dragndrop/d;-><init>()V

    invoke-virtual {p1, v4, v0}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/CellLayout$a;Lcom/android/launcher3/dragndrop/d;)V

    :cond_b
    :goto_2
    return v3
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 9

    .line 1864
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 1866
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->Ao:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    const-string v0, "home_has_focus"

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_2

    .line 1868
    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v3, 0x400000

    and-int/2addr v0, v3

    if-eq v0, v3, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    .line 1871
    :goto_2
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/Launcher;->b(Landroid/content/Intent;Z)Z

    move-result v3

    if-eqz v3, :cond_3

    return-void

    :cond_3
    if-eqz v0, :cond_4

    .line 1876
    iget-object v3, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v4, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    if-ne v3, v4, :cond_4

    .line 1877
    invoke-static {p0}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object v3

    if-nez v3, :cond_4

    const/4 v3, 0x1

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    .line 1879
    :goto_3
    iget-object v4, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v4}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jL()Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_4

    :cond_5
    const/4 v4, 0x0

    goto :goto_5

    :cond_6
    :goto_4
    const/4 v4, 0x1

    :goto_5
    const-string v5, "android.intent.action.MAIN"

    .line 1880
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    .line 1882
    iget-object v6, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-nez v6, :cond_7

    return-void

    .line 1889
    :cond_7
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v6

    .line 1892
    iget-object v7, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v7}, Lcom/android/launcher3/Workspace;->nq()V

    .line 1894
    invoke-static {p0}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object v7

    .line 1895
    instance-of v8, v7, Lcom/android/launcher3/popup/PopupContainerWithArrow;

    if-eqz v8, :cond_8

    .line 1897
    invoke-virtual {v7}, Lcom/android/launcher3/AbstractFloatingView;->getExtendedTouchView()Landroid/view/View;

    move-result-object v7

    const/16 v8, 0x9

    .line 1896
    invoke-virtual {v6, v2, v7, v8}, Ldef/he;->b(ILandroid/view/View;I)V

    goto :goto_6

    .line 1898
    :cond_8
    instance-of v8, v7, Lcom/android/launcher3/folder/Folder;

    if-eqz v8, :cond_9

    .line 1899
    check-cast v7, Lcom/android/launcher3/folder/Folder;

    .line 1900
    invoke-virtual {v7}, Lcom/android/launcher3/folder/Folder;->getFolderIcon()Lcom/android/launcher3/folder/FolderIcon;

    move-result-object v7

    const/4 v8, 0x3

    .line 1899
    invoke-virtual {v6, v2, v7, v8}, Ldef/he;->b(ILandroid/view/View;I)V

    goto :goto_6

    :cond_9
    if-eqz v0, :cond_a

    .line 1902
    iget-object v7, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    .line 1903
    invoke-virtual {v7}, Lcom/android/launcher3/Workspace;->getState()Lcom/android/launcher3/Workspace$State;

    move-result-object v7

    iget v7, v7, Lcom/android/launcher3/Workspace$State;->containerType:I

    iget-object v8, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v8}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v8

    .line 1902
    invoke-virtual {v6, v2, v7, v8}, Ldef/he;->f(III)V

    .line 1907
    :cond_a
    :goto_6
    invoke-static {p0, v0}, Lcom/android/launcher3/AbstractFloatingView;->a(Lcom/android/launcher3/Launcher;Z)V

    .line 1908
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jR()V

    if-eqz v0, :cond_b

    .line 1913
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    goto :goto_7

    .line 1915
    :cond_b
    sget-object v6, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    iput-object v6, p0, Lcom/android/launcher3/Launcher;->Ae:Lcom/android/launcher3/Launcher$State;

    .line 1918
    :goto_7
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getWindow()Landroid/view/Window;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_c

    .line 1919
    invoke-virtual {v6}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v7

    if-eqz v7, :cond_c

    const-string v7, "input_method"

    .line 1920
    invoke-virtual {p0, v7}, Lcom/android/launcher3/Launcher;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/inputmethod/InputMethodManager;

    .line 1922
    invoke-virtual {v6}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v6

    invoke-virtual {v7, v6, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_c
    if-nez v0, :cond_d

    .line 1926
    iget-object v6, p0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    if-eqz v6, :cond_d

    .line 1927
    iget-object v6, p0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-virtual {v6}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->reset()V

    :cond_d
    if-nez v0, :cond_e

    .line 1931
    iget-object v6, p0, Lcom/android/launcher3/Launcher;->Ad:Lcom/android/launcher3/widget/WidgetsContainerView;

    if-eqz v6, :cond_e

    .line 1932
    iget-object v6, p0, Lcom/android/launcher3/Launcher;->Ad:Lcom/android/launcher3/widget/WidgetsContainerView;

    invoke-virtual {v6}, Lcom/android/launcher3/widget/WidgetsContainerView;->nR()V

    .line 1938
    :cond_e
    iget-object v6, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v6, :cond_f

    .line 1939
    iget-object v6, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v6}, Lcom/android/launcher3/ag;->kQ()V

    .line 1942
    :cond_f
    invoke-static {p0, p1}, Lcom/android/launcher3/dragndrop/PinItemDragListener;->a(Lcom/android/launcher3/Launcher;Landroid/content/Intent;)Z

    .line 1944
    iget-object v6, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v6, :cond_10

    .line 1945
    iget-object v6, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v6, p1}, Lcom/android/launcher3/ag;->onNewIntent(Landroid/content/Intent;)V

    :cond_10
    if-eqz v5, :cond_14

    const-string v5, "go_which_page"

    .line 1952
    invoke-virtual {p1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1953
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_11

    .line 1954
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    new-instance v2, Lcom/android/launcher3/Launcher$8;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/launcher3/Launcher$8;-><init>(Lcom/android/launcher3/Launcher;Ljava/lang/String;Z)V

    invoke-virtual {v1, v2}, Lcom/android/launcher3/Workspace;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 1971
    :cond_11
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz p1, :cond_12

    iget-object p1, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    .line 1973
    invoke-interface {p1}, Lcom/android/launcher3/ag;->kV()Z

    move-result p1

    if-eqz p1, :cond_13

    :cond_12
    const/4 v2, 0x1

    :cond_13
    if-eqz v3, :cond_14

    .line 1974
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->mH()Z

    move-result p1

    if-nez p1, :cond_14

    if-nez v4, :cond_14

    if-eqz v2, :cond_14

    .line 1979
    iput-boolean v1, p0, Lcom/android/launcher3/Launcher;->Av:Z

    .line 1980
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    new-instance v0, Lcom/android/launcher3/Launcher$9;

    invoke-direct {v0, p0}, Lcom/android/launcher3/Launcher$9;-><init>(Lcom/android/launcher3/Launcher;)V

    invoke-virtual {p1, v0}, Lcom/android/launcher3/Workspace;->post(Ljava/lang/Runnable;)Z

    :cond_14
    return-void
.end method

.method protected onPause()V
    .locals 1

    const/4 v0, 0x1

    .line 1194
    invoke-static {v0}, Lcom/android/launcher3/InstallShortcutReceiver;->W(I)V

    .line 1196
    invoke-super {p0}, Lcom/android/launcher3/BaseActivity;->onPause()V

    .line 1197
    iput-boolean v0, p0, Lcom/android/launcher3/Launcher;->mPaused:Z

    .line 1198
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/b;->pk()V

    .line 1199
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/b;->pn()V

    .line 1203
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getCustomContentCallbacks()Lcom/android/launcher3/Launcher$a;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1204
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getCustomContentCallbacks()Lcom/android/launcher3/Launcher$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/launcher3/Launcher$a;->onHide()V

    .line 1207
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_1

    .line 1208
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->onPause()V

    :cond_1
    return-void
.end method

.method public onPostCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 628
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseActivity;->onPostCreate(Landroid/os/Bundle;)V

    .line 629
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 630
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0, p1}, Lcom/android/launcher3/ag;->onPostCreate(Landroid/os/Bundle;)V

    :cond_0
    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 1

    .line 2193
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseActivity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    .line 2194
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 2195
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0, p1}, Lcom/android/launcher3/ag;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V
    .locals 6
    .annotation build Landroid/annotation/TargetApi;
        value = 0x18
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/KeyboardShortcutGroup;",
            ">;",
            "Landroid/view/Menu;",
            "I)V"
        }
    .end annotation

    .line 4253
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4254
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v2, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    const/16 v3, 0x1000

    if-ne v1, v2, :cond_0

    .line 4255
    new-instance v1, Landroid/view/KeyboardShortcutInfo;

    sget v2, Lcom/android/launcher3/ba$q;->all_apps_button_label:I

    invoke-virtual {p0, v2}, Lcom/android/launcher3/Launcher;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x1d

    invoke-direct {v1, v2, v4, v3}, Landroid/view/KeyboardShortcutInfo;-><init>(Ljava/lang/CharSequence;II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4258
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    .line 4259
    new-instance v2, Ldef/gx;

    invoke-direct {v2, p0, v1}, Ldef/gx;-><init>(Lcom/android/launcher3/Launcher;Landroid/view/View;)V

    invoke-virtual {v2}, Ldef/gx;->qT()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 4260
    new-instance v2, Landroid/view/KeyboardShortcutInfo;

    sget v4, Lcom/android/launcher3/ba$q;->custom_actions:I

    invoke-virtual {p0, v4}, Lcom/android/launcher3/Launcher;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x2b

    invoke-direct {v2, v4, v5, v3}, Landroid/view/KeyboardShortcutInfo;-><init>(Ljava/lang/CharSequence;II)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4263
    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/android/launcher3/aa;

    if-eqz v2, :cond_2

    .line 4264
    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/aa;

    invoke-static {v1}, Lcom/android/launcher3/shortcuts/a;->s(Lcom/android/launcher3/aa;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 4265
    new-instance v1, Landroid/view/KeyboardShortcutInfo;

    sget v2, Lcom/android/launcher3/ba$q;->action_deep_shortcut:I

    invoke-virtual {p0, v2}, Lcom/android/launcher3/Launcher;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x2f

    invoke-direct {v1, v2, v4, v3}, Landroid/view/KeyboardShortcutInfo;-><init>(Ljava/lang/CharSequence;II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4268
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 4269
    new-instance v1, Landroid/view/KeyboardShortcutGroup;

    sget v2, Lcom/android/launcher3/ba$q;->home_screen:I

    invoke-virtual {p0, v2}, Lcom/android/launcher3/Launcher;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Landroid/view/KeyboardShortcutGroup;-><init>(Ljava/lang/CharSequence;Ljava/util/List;)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4272
    :cond_3
    invoke-super {p0, p1, p2, p3}, Lcom/android/launcher3/BaseActivity;->onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 6

    .line 910
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AD:Lcom/android/launcher3/util/PendingRequestArgs;

    const/16 v1, 0xe

    if-ne p1, v1, :cond_2

    if-eqz v0, :cond_2

    .line 912
    invoke-virtual {v0}, Lcom/android/launcher3/util/PendingRequestArgs;->getRequestCode()I

    move-result v2

    if-ne v2, v1, :cond_2

    const/4 v1, 0x0

    .line 913
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/util/PendingRequestArgs;)V

    .line 916
    iget-wide v2, v0, Lcom/android/launcher3/util/PendingRequestArgs;->tH:J

    iget-wide v4, v0, Lcom/android/launcher3/util/PendingRequestArgs;->tG:J

    invoke-virtual {p0, v2, v3, v4, v5}, Lcom/android/launcher3/Launcher;->c(JJ)Lcom/android/launcher3/CellLayout;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 918
    iget v3, v0, Lcom/android/launcher3/util/PendingRequestArgs;->tN:I

    iget v4, v0, Lcom/android/launcher3/util/PendingRequestArgs;->tO:I

    invoke-virtual {v2, v3, v4}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    .line 920
    :goto_0
    invoke-virtual {v0}, Lcom/android/launcher3/util/PendingRequestArgs;->sY()Landroid/content/Intent;

    move-result-object v0

    .line 922
    array-length v3, p3

    const/4 v4, 0x0

    if-lez v3, :cond_1

    aget v3, p3, v4

    if-nez v3, :cond_1

    .line 924
    invoke-virtual {p0, v2, v0, v1}, Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Landroid/content/Intent;Lcom/android/launcher3/aa;)Z

    goto :goto_1

    .line 927
    :cond_1
    sget v0, Lcom/android/launcher3/ba$q;->msg_no_phone_permission:I

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    sget v2, Lcom/android/launcher3/ba$q;->derived_app_name:I

    .line 928
    invoke-virtual {p0, v2}, Lcom/android/launcher3/Launcher;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v4

    .line 927
    invoke-virtual {p0, v0, v1}, Lcom/android/launcher3/Launcher;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 928
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 931
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_3

    .line 932
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0, p1, p2, p3}, Lcom/android/launcher3/ag;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    :cond_3
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 2000
    :try_start_0
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseActivity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    .line 2001
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->At:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 2002
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/Workspace;->az(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2005
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 1072
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 1073
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->kP()V

    .line 1076
    :cond_0
    invoke-super {p0}, Lcom/android/launcher3/BaseActivity;->onResume()V

    .line 1078
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v0

    invoke-virtual {v0}, Ldef/he;->rh()V

    .line 1080
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->km()V

    .line 1083
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ae:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_1

    .line 1084
    invoke-virtual {p0, v3}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    goto :goto_1

    .line 1085
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ae:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    if-ne v0, v1, :cond_3

    .line 1086
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Aw:Lcom/android/launcher3/BubbleTextView;

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    xor-int/2addr v0, v2

    .line 1090
    invoke-virtual {p0, v3, v0}, Lcom/android/launcher3/Launcher;->f(ZZ)V

    goto :goto_1

    .line 1091
    :cond_3
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ae:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WIDGETS:Lcom/android/launcher3/Launcher$State;

    if-ne v0, v1, :cond_4

    .line 1092
    invoke-virtual {p0, v3, v3}, Lcom/android/launcher3/Launcher;->g(ZZ)V

    .line 1094
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ae:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    if-eq v0, v1, :cond_5

    .line 1095
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jS()V

    .line 1097
    :cond_5
    sget-object v0, Lcom/android/launcher3/Launcher$State;->NONE:Lcom/android/launcher3/Launcher$State;

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->Ae:Lcom/android/launcher3/Launcher$State;

    .line 1099
    iput-boolean v3, p0, Lcom/android/launcher3/Launcher;->mPaused:Z

    .line 1100
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->Ah:Z

    if-eqz v0, :cond_6

    .line 1101
    invoke-direct {p0, v2}, Lcom/android/launcher3/Launcher;->aa(Z)V

    .line 1102
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jW()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/LauncherModel;->ad(I)Z

    .line 1103
    iput-boolean v3, p0, Lcom/android/launcher3/Launcher;->Ah:Z

    .line 1105
    :cond_6
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ai:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_8

    const/4 v0, 0x0

    .line 1113
    :goto_2
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->Ai:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_7

    .line 1114
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->Ai:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 1116
    :cond_7
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ai:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1122
    :cond_8
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Aj:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_a

    const/4 v0, 0x0

    .line 1123
    :goto_3
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->Aj:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_9

    .line 1124
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->Aj:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 1126
    :cond_9
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Aj:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1131
    :cond_a
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Aw:Lcom/android/launcher3/BubbleTextView;

    if-eqz v0, :cond_b

    .line 1133
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Aw:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v0, v3}, Lcom/android/launcher3/BubbleTextView;->setStayPressed(Z)V

    .line 1140
    :cond_b
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jG()Z

    move-result v0

    if-nez v0, :cond_c

    .line 1141
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->mX()V

    .line 1153
    :cond_c
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getCustomContentCallbacks()Lcom/android/launcher3/Launcher$a;

    move-result-object v0

    if-eqz v0, :cond_d

    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->Av:Z

    if-nez v0, :cond_d

    .line 1158
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->nk()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1159
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getCustomContentCallbacks()Lcom/android/launcher3/Launcher$a;

    move-result-object v0

    invoke-interface {v0, v2}, Lcom/android/launcher3/Launcher$a;->ag(Z)V

    .line 1162
    :cond_d
    iput-boolean v3, p0, Lcom/android/launcher3/Launcher;->Av:Z

    .line 1163
    sget-object v0, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->getState()Lcom/android/launcher3/Workspace$State;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;)V

    .line 1164
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->onResume()V

    .line 1167
    invoke-static {v2, p0}, Lcom/android/launcher3/InstallShortcutReceiver;->a(ILandroid/content/Context;)V

    .line 1171
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {v0}, Lcom/android/launcher3/LauncherModel;->ld()V

    .line 1179
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_e

    .line 1180
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->onResume()V

    .line 1183
    :cond_e
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->zG:Z

    if-eqz v0, :cond_f

    .line 1184
    iput-boolean v3, p0, Lcom/android/launcher3/Launcher;->zG:Z

    .line 1185
    invoke-static {p0}, Lcom/android/launcher3/bf;->aj(Landroid/content/Context;)V

    :cond_f
    return-void
.end method

.method public onRetainNonConfigurationInstance()Ljava/lang/Object;
    .locals 1

    .line 1290
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/LauncherModel;->b(Lcom/android/launcher3/LauncherModel$b;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1291
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Al:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {v0}, Lcom/android/launcher3/LauncherModel;->lc()V

    .line 1295
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 2011
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    const-string v0, "launcher.current_screen"

    .line 2012
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    .line 2013
    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->getCurrentPageOffsetFromCustomContent()I

    move-result v1

    .line 2012
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2016
    :cond_0
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 2020
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 2021
    sget-object v0, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    :cond_1
    const-string v0, "launcher.state"

    .line 2023
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher$State;->ordinal()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v0, 0x0

    .line 2028
    invoke-static {p0, v0}, Lcom/android/launcher3/AbstractFloatingView;->a(Lcom/android/launcher3/Launcher;Z)V

    .line 2030
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AD:Lcom/android/launcher3/util/PendingRequestArgs;

    if-eqz v0, :cond_2

    const-string v0, "launcher.request_args"

    .line 2031
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->AD:Lcom/android/launcher3/util/PendingRequestArgs;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2033
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AC:Lcom/android/launcher3/util/ActivityResultInfo;

    if-eqz v0, :cond_3

    const-string v0, "launcher.activity_result"

    .line 2034
    iget-object v1, p0, Lcom/android/launcher3/Launcher;->AC:Lcom/android/launcher3/util/ActivityResultInfo;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2037
    :cond_3
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_4

    .line 2038
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0, p1}, Lcom/android/launcher3/ag;->onSaveInstanceState(Landroid/os/Bundle;)V

    :cond_4
    return-void
.end method

.method public onSearchRequested()Z
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 2202
    invoke-virtual {p0, v1, v2, v1, v0}, Lcom/android/launcher3/Launcher;->startSearch(Ljava/lang/String;ZLandroid/os/Bundle;Z)V

    return v0
.end method

.method protected onStart()V
    .locals 4

    .line 1008
    invoke-super {p0}, Lcom/android/launcher3/BaseActivity;->onStart()V

    const/4 v0, 0x1

    .line 1009
    invoke-static {v0}, Lcom/android/launcher3/o;->Y(Z)V

    .line 1011
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 1012
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->onStart()V

    .line 1015
    :cond_0
    sget-boolean v0, Lcom/android/launcher3/bf;->Jr:Z

    if-eqz v0, :cond_1

    .line 1016
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zV:Lcom/android/launcher3/ae;

    invoke-virtual {v0}, Lcom/android/launcher3/ae;->startListening()V

    .line 1019
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jG()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1020
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ar:Lcom/android/launcher3/popup/a;

    invoke-static {v0}, Lcom/android/launcher3/notification/NotificationListener;->a(Lcom/android/launcher3/notification/NotificationListener$b;)V

    .line 1023
    :cond_2
    iget-boolean v0, p0, Lcom/android/launcher3/Launcher;->Aq:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragLayer;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 1024
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ap:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_3

    .line 1025
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ap:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    .line 1027
    :cond_3
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragLayer;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 1028
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragLayer;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    sget-object v2, Lcom/android/launcher3/ac;->Bz:Landroid/util/Property;

    const/4 v3, 0x2

    new-array v3, v3, [I

    fill-array-data v3, :array_0

    invoke-static {v0, v2, v3}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Landroid/util/Property;[I)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/Launcher;->Ap:Landroid/animation/ObjectAnimator;

    .line 1030
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ap:Landroid/animation/ObjectAnimator;

    new-instance v2, Lcom/android/launcher3/Launcher$37;

    invoke-direct {v2, p0}, Lcom/android/launcher3/Launcher$37;-><init>(Lcom/android/launcher3/Launcher;)V

    invoke-virtual {v0, v2}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1036
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ap:Landroid/animation/ObjectAnimator;

    const-wide/16 v2, 0x258

    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1037
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ap:Landroid/animation/ObjectAnimator;

    sget-boolean v2, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v2, :cond_4

    .line 1038
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getTransitionBackgroundFadeDuration()J

    move-result-wide v2

    goto :goto_0

    :cond_4
    const-wide/16 v2, 0x0

    .line 1037
    :goto_0
    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 1039
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->Ap:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 1041
    :cond_5
    iput-boolean v1, p0, Lcom/android/launcher3/Launcher;->Aq:Z

    .line 1044
    invoke-direct {p0}, Lcom/android/launcher3/Launcher;->jg()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0xff
    .end array-data
.end method

.method protected onStop()V
    .locals 1

    .line 992
    invoke-super {p0}, Lcom/android/launcher3/BaseActivity;->onStop()V

    const/4 v0, 0x0

    .line 993
    invoke-static {v0}, Lcom/android/launcher3/o;->Y(Z)V

    .line 995
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 996
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->onStop()V

    .line 999
    :cond_0
    sget-boolean v0, Lcom/android/launcher3/bf;->Jr:Z

    if-eqz v0, :cond_1

    .line 1000
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zV:Lcom/android/launcher3/ae;

    invoke-virtual {v0}, Lcom/android/launcher3/ae;->stopListening()V

    .line 1003
    :cond_1
    invoke-static {}, Lcom/android/launcher3/notification/NotificationListener;->rR()V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public onTrimMemory(I)V
    .locals 1

    .line 3072
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseActivity;->onTrimMemory(I)V

    const/16 v0, 0x14

    if-lt p1, v0, :cond_0

    .line 3076
    invoke-static {}, Landroid/database/sqlite/SQLiteDatabase;->releaseMemory()I

    .line 3081
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_1

    .line 3082
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0, p1}, Lcom/android/launcher3/ag;->onTrimMemory(I)V

    :cond_1
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 1301
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseActivity;->onWindowFocusChanged(Z)V

    .line 1302
    iput-boolean p1, p0, Lcom/android/launcher3/Launcher;->Ao:Z

    .line 1304
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_0

    .line 1305
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0, p1}, Lcom/android/launcher3/ag;->onWindowFocusChanged(Z)V

    :cond_0
    return-void
.end method

.method public onWindowVisibilityChanged(I)V
    .locals 1

    if-nez p1, :cond_1

    .line 1760
    iget-boolean p1, p0, Lcom/android/launcher3/Launcher;->Ag:Z

    if-nez p1, :cond_0

    .line 1761
    iget-object p1, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    .line 1765
    new-instance v0, Lcom/android/launcher3/Launcher$7;

    invoke-direct {v0, p0}, Lcom/android/launcher3/Launcher$7;-><init>(Lcom/android/launcher3/Launcher;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    .line 1794
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/Launcher;->jl()V

    :cond_1
    return-void
.end method

.method public q(J)Lcom/android/launcher3/folder/FolderIcon;
    .locals 2

    .line 1641
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    new-instance v1, Lcom/android/launcher3/Launcher$4;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/launcher3/Launcher$4;-><init>(Lcom/android/launcher3/Launcher;J)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/Workspace$c;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/folder/FolderIcon;

    return-object p1
.end method

.method public setAllAppsButton(Landroid/view/View;)V
    .locals 0

    .line 1523
    iput-object p1, p0, Lcom/android/launcher3/Launcher;->zZ:Landroid/view/View;

    return-void
.end method

.method public setLauncherOverlay(Lcom/android/launcher3/Launcher$b;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 645
    new-instance v0, Lcom/android/launcher3/Launcher$d;

    invoke-direct {v0, p0}, Lcom/android/launcher3/Launcher$d;-><init>(Lcom/android/launcher3/Launcher;)V

    invoke-interface {p1, v0}, Lcom/android/launcher3/Launcher$b;->a(Lcom/android/launcher3/Launcher$c;)V

    .line 647
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->setLauncherOverlay(Lcom/android/launcher3/Launcher$b;)V

    return-void
.end method

.method public startActivityForResult(Landroid/content/Intent;ILandroid/os/Bundle;)V
    .locals 0

    .line 2102
    invoke-super {p0, p1, p2, p3}, Lcom/android/launcher3/BaseActivity;->startActivityForResult(Landroid/content/Intent;ILandroid/os/Bundle;)V

    return-void
.end method

.method public startIntentSenderForResult(Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V
    .locals 0

    .line 2109
    :try_start_0
    invoke-super/range {p0 .. p7}, Lcom/android/launcher3/BaseActivity;->startIntentSenderForResult(Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V
    :try_end_0
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 2112
    :catch_0
    new-instance p1, Landroid/content/ActivityNotFoundException;

    invoke-direct {p1}, Landroid/content/ActivityNotFoundException;-><init>()V

    throw p1
.end method

.method public startSearch(Ljava/lang/String;ZLandroid/os/Bundle;Z)V
    .locals 1

    if-nez p1, :cond_0

    .line 2126
    invoke-direct {p0}, Lcom/android/launcher3/Launcher;->jk()Ljava/lang/String;

    move-result-object p1

    :cond_0
    if-nez p3, :cond_1

    .line 2129
    new-instance p3, Landroid/os/Bundle;

    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    const-string p4, "source"

    const-string v0, "launcher-search"

    .line 2130
    invoke-virtual {p3, p4, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2133
    :cond_1
    iget-object p4, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    if-eqz p4, :cond_2

    iget-object p4, p0, Lcom/android/launcher3/Launcher;->AI:Lcom/android/launcher3/ag;

    .line 2134
    invoke-interface {p4, p1, p2, p3}, Lcom/android/launcher3/ag;->a(Ljava/lang/String;ZLandroid/os/Bundle;)Z

    move-result p4

    if-nez p4, :cond_3

    :cond_2
    const/4 p4, 0x0

    .line 2136
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/launcher3/Launcher;->a(Ljava/lang/String;ZLandroid/os/Bundle;Landroid/graphics/Rect;)V

    :cond_3
    const/4 p1, 0x1

    .line 2140
    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    return-void
.end method
