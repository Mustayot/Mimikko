.class public Lcom/android/launcher3/ax;
.super Ljava/lang/Object;
.source "PinchThresholdManager.java"


# static fields
.field public static final HK:F = 0.0f

.field public static final HL:F = 0.4f

.field public static final HM:F = 0.7f

.field public static final HN:F = 0.95f


# instance fields
.field private HO:F

.field private zQ:Lcom/android/launcher3/Workspace;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Workspace;)V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput v0, p0, Lcom/android/launcher3/ax;->HO:F

    .line 37
    iput-object p1, p0, Lcom/android/launcher3/ax;->zQ:Lcom/android/launcher3/Workspace;

    return-void
.end method


# virtual methods
.method public a(FLcom/android/launcher3/aw;)F
    .locals 4

    .line 53
    iget-object v0, p0, Lcom/android/launcher3/ax;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p1, v0, p1

    .line 58
    :cond_0
    iget v0, p0, Lcom/android/launcher3/ax;->HO:F

    const v1, 0x3ecccccd    # 0.4f

    cmpg-float v2, p1, v1

    if-gez v2, :cond_1

    const/4 p1, 0x0

    .line 61
    iput p1, p0, Lcom/android/launcher3/ax;->HO:F

    goto :goto_0

    :cond_1
    const v2, 0x3f333333    # 0.7f

    cmpg-float v3, p1, v2

    if-gez v3, :cond_2

    .line 63
    iput v1, p0, Lcom/android/launcher3/ax;->HO:F

    goto :goto_0

    :cond_2
    const v1, 0x3f733333    # 0.95f

    cmpg-float p1, p1, v1

    if-gez p1, :cond_3

    .line 65
    iput v2, p0, Lcom/android/launcher3/ax;->HO:F

    goto :goto_0

    .line 67
    :cond_3
    iput v1, p0, Lcom/android/launcher3/ax;->HO:F

    .line 70
    :goto_0
    iget p1, p0, Lcom/android/launcher3/ax;->HO:F

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_7

    .line 71
    iget-object p1, p0, Lcom/android/launcher3/ax;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result p1

    if-eqz p1, :cond_4

    sget-object p1, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    goto :goto_1

    :cond_4
    sget-object p1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    .line 73
    :goto_1
    iget-object v1, p0, Lcom/android/launcher3/ax;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v1

    if-eqz v1, :cond_5

    sget-object v1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    goto :goto_2

    :cond_5
    sget-object v1, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    .line 75
    :goto_2
    iget v2, p0, Lcom/android/launcher3/ax;->HO:F

    .line 76
    iget v3, p0, Lcom/android/launcher3/ax;->HO:F

    cmpg-float v3, v3, v0

    if-gez v3, :cond_6

    move-object v1, p1

    goto :goto_3

    :cond_6
    move v0, v2

    .line 81
    :goto_3
    invoke-virtual {p2, v0, p1, v1}, Lcom/android/launcher3/aw;->a(FLcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;)V

    .line 83
    :cond_7
    iget p1, p0, Lcom/android/launcher3/ax;->HO:F

    return p1
.end method

.method public mn()F
    .locals 1

    .line 87
    iget v0, p0, Lcom/android/launcher3/ax;->HO:F

    return v0
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 91
    iput v0, p0, Lcom/android/launcher3/ax;->HO:F

    return-void
.end method
