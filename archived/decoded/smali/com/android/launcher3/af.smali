.class public Lcom/android/launcher3/af;
.super Lcom/android/launcher3/aa;
.source "LauncherAppWidgetInfo.java"


# static fields
.field public static final Cc:I = 0x0

.field public static final Cd:I = 0x1

.field public static final Ce:I = 0x2

.field public static final Cf:I = 0x4

.field public static final Cg:I = 0x8

.field public static final Ch:I = 0x10

.field public static final Ci:I = 0x20

.field static final Cj:I = -0x64

.field public static final Ck:I = 0x0

.field public static final NO_ID:I = -0x1


# instance fields
.field public Cl:I

.field public Cm:Landroid/content/ComponentName;

.field public Cn:I

.field public Co:I

.field public Cp:Landroid/content/Intent;

.field public Cq:Lcom/android/launcher3/model/l;

.field private Cr:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 131
    invoke-direct {p0}, Lcom/android/launcher3/aa;-><init>()V

    const/4 v0, -0x1

    .line 85
    iput v0, p0, Lcom/android/launcher3/af;->Cl:I

    .line 97
    iput v0, p0, Lcom/android/launcher3/af;->Co:I

    const/4 v0, 0x4

    .line 132
    iput v0, p0, Lcom/android/launcher3/af;->ze:I

    return-void
.end method

.method public constructor <init>(ILandroid/content/ComponentName;)V
    .locals 2

    .line 111
    invoke-direct {p0}, Lcom/android/launcher3/aa;-><init>()V

    const/4 v0, -0x1

    .line 85
    iput v0, p0, Lcom/android/launcher3/af;->Cl:I

    .line 97
    iput v0, p0, Lcom/android/launcher3/af;->Co:I

    const/16 v1, -0x64

    if-ne p1, v1, :cond_0

    const/4 v1, 0x5

    .line 113
    iput v1, p0, Lcom/android/launcher3/af;->ze:I

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    .line 115
    iput v1, p0, Lcom/android/launcher3/af;->ze:I

    .line 118
    :goto_0
    iput p1, p0, Lcom/android/launcher3/af;->Cl:I

    .line 119
    iput-object p2, p0, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    .line 123
    iput v0, p0, Lcom/android/launcher3/af;->spanX:I

    .line 124
    iput v0, p0, Lcom/android/launcher3/af;->spanY:I

    .line 126
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/af;->yl:Landroid/os/UserHandle;

    const/4 p1, 0x0

    .line 127
    iput p1, p0, Lcom/android/launcher3/af;->Cn:I

    return-void
.end method


# virtual methods
.method a(Lcom/android/launcher3/Launcher;Landroid/appwidget/AppWidgetHostView;)V
    .locals 2

    .line 153
    iget-boolean v0, p0, Lcom/android/launcher3/af;->Cr:Z

    if-nez v0, :cond_0

    .line 154
    iget v0, p0, Lcom/android/launcher3/af;->spanX:I

    iget v1, p0, Lcom/android/launcher3/af;->spanY:I

    invoke-static {p2, p1, v0, v1}, Lcom/android/launcher3/AppWidgetResizeFrame;->a(Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/Launcher;II)V

    const/4 p1, 0x1

    .line 155
    iput-boolean p1, p0, Lcom/android/launcher3/af;->Cr:Z

    :cond_0
    return-void
.end method

.method public a(Lcom/android/launcher3/util/d;)V
    .locals 2

    .line 141
    invoke-super {p0, p1}, Lcom/android/launcher3/aa;->a(Lcom/android/launcher3/util/d;)V

    const-string v0, "appWidgetId"

    .line 142
    iget v1, p0, Lcom/android/launcher3/af;->Cl:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object p1

    const-string v0, "appWidgetProvider"

    iget-object v1, p0, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    .line 143
    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->y(Ljava/lang/String;Ljava/lang/String;)Lcom/android/launcher3/util/d;

    move-result-object p1

    const-string v0, "restored"

    iget v1, p0, Lcom/android/launcher3/af;->Cn:I

    .line 144
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object p1

    const-string v0, "intent"

    iget-object v1, p0, Lcom/android/launcher3/af;->Cp:Landroid/content/Intent;

    .line 145
    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Landroid/content/Intent;)Lcom/android/launcher3/util/d;

    return-void
.end method

.method public final ac(I)Z
    .locals 1

    .line 170
    iget v0, p0, Lcom/android/launcher3/af;->Cn:I

    and-int/2addr v0, p1

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected gH()Ljava/lang/String;
    .locals 2

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lcom/android/launcher3/aa;->gH()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " appWidgetId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/af;->Cl:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public kM()Z
    .locals 2

    .line 136
    iget v0, p0, Lcom/android/launcher3/af;->Cl:I

    const/16 v1, -0x64

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final kN()Z
    .locals 3

    .line 165
    iget v0, p0, Lcom/android/launcher3/af;->Cn:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/android/launcher3/af;->Cn:I

    const/16 v2, 0x10

    and-int/2addr v0, v2

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method
