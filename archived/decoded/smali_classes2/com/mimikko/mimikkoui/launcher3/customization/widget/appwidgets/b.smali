.class public Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;
.super Lcom/android/launcher3/af;
.source "MimikkoSpecLauncherAppWidgetInfo.java"


# static fields
.field public static final css:I = 0x1

.field private static final cst:I = -0x3e9

.field public static final csu:I = 0x3e9

.field public static final csv:I = 0x3ea


# instance fields
.field public csw:I

.field public csx:Ljava/lang/String;

.field public csy:Z


# direct methods
.method public constructor <init>(Landroid/content/ComponentName;)V
    .locals 1

    const/16 v0, -0x3e9

    .line 27
    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/af;-><init>(ILandroid/content/ComponentName;)V

    const/16 p1, 0x2016

    .line 28
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->ze:I

    return-void
.end method

.method public constructor <init>(Landroid/content/ComponentName;I)V
    .locals 1

    const/16 v0, -0x3e9

    .line 34
    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/af;-><init>(ILandroid/content/ComponentName;)V

    .line 35
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->ze:I

    .line 36
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->alW()Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->c(Landroid/content/ComponentName;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->csy:Z

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/util/d;)V
    .locals 2

    .line 42
    invoke-super {p0, p1}, Lcom/android/launcher3/af;->a(Lcom/android/launcher3/util/d;)V

    const-string v0, "mimikkoUUID"

    .line 43
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->csx:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->y(Ljava/lang/String;Ljava/lang/String;)Lcom/android/launcher3/util/d;

    return-void
.end method
