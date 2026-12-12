.class public Lcom/android/launcher3/be;
.super Ljava/lang/Object;
.source "TransitionStates.java"


# instance fields
.field public final IJ:Z

.field public final IK:Z

.field public final IL:Z

.field public final IM:Z

.field public final IP:Z

.field public final IQ:Z

.field public final IR:Z

.field public final IT:Z

.field public final IU:Z

.field public final IV:Z

.field public final IW:Z

.field public final IX:Z

.field public final IY:Z

.field public final IZ:Z

.field public final Ja:Z

.field public final Jb:Z

.field public final Jc:Z

.field public final Jd:Z

.field public final Je:Z


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;)V
    .locals 3

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    sget-object v0, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/android/launcher3/be;->IJ:Z

    .line 38
    sget-object v0, Lcom/android/launcher3/Workspace$State;->SPRING_LOADED:Lcom/android/launcher3/Workspace$State;

    if-ne p1, v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Lcom/android/launcher3/be;->IK:Z

    .line 39
    sget-object v0, Lcom/android/launcher3/Workspace$State;->NORMAL_HIDDEN:Lcom/android/launcher3/Workspace$State;

    if-ne p1, v0, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    iput-boolean v0, p0, Lcom/android/launcher3/be;->IL:Z

    .line 40
    sget-object v0, Lcom/android/launcher3/Workspace$State;->OVERVIEW_HIDDEN:Lcom/android/launcher3/Workspace$State;

    if-ne p1, v0, :cond_3

    const/4 v0, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    iput-boolean v0, p0, Lcom/android/launcher3/be;->IM:Z

    .line 41
    sget-object v0, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    if-ne p1, v0, :cond_4

    const/4 v0, 0x1

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    :goto_4
    iput-boolean v0, p0, Lcom/android/launcher3/be;->IP:Z

    .line 42
    sget-object v0, Lcom/android/launcher3/Workspace$State;->NORMAL_REALLY_HIDDEN:Lcom/android/launcher3/Workspace$State;

    if-ne p1, v0, :cond_5

    const/4 p1, 0x1

    goto :goto_5

    :cond_5
    const/4 p1, 0x0

    :goto_5
    iput-boolean p1, p0, Lcom/android/launcher3/be;->IQ:Z

    .line 44
    sget-object p1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-ne p2, p1, :cond_6

    const/4 p1, 0x1

    goto :goto_6

    :cond_6
    const/4 p1, 0x0

    :goto_6
    iput-boolean p1, p0, Lcom/android/launcher3/be;->IR:Z

    .line 45
    sget-object p1, Lcom/android/launcher3/Workspace$State;->SPRING_LOADED:Lcom/android/launcher3/Workspace$State;

    if-ne p2, p1, :cond_7

    const/4 p1, 0x1

    goto :goto_7

    :cond_7
    const/4 p1, 0x0

    :goto_7
    iput-boolean p1, p0, Lcom/android/launcher3/be;->IT:Z

    .line 46
    sget-object p1, Lcom/android/launcher3/Workspace$State;->NORMAL_HIDDEN:Lcom/android/launcher3/Workspace$State;

    if-ne p2, p1, :cond_8

    const/4 p1, 0x1

    goto :goto_8

    :cond_8
    const/4 p1, 0x0

    :goto_8
    iput-boolean p1, p0, Lcom/android/launcher3/be;->IU:Z

    .line 47
    sget-object p1, Lcom/android/launcher3/Workspace$State;->OVERVIEW_HIDDEN:Lcom/android/launcher3/Workspace$State;

    if-ne p2, p1, :cond_9

    const/4 p1, 0x1

    goto :goto_9

    :cond_9
    const/4 p1, 0x0

    :goto_9
    iput-boolean p1, p0, Lcom/android/launcher3/be;->IV:Z

    .line 48
    sget-object p1, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    if-ne p2, p1, :cond_a

    const/4 p1, 0x1

    goto :goto_a

    :cond_a
    const/4 p1, 0x0

    :goto_a
    iput-boolean p1, p0, Lcom/android/launcher3/be;->IW:Z

    .line 49
    sget-object p1, Lcom/android/launcher3/Workspace$State;->NORMAL_REALLY_HIDDEN:Lcom/android/launcher3/Workspace$State;

    if-ne p2, p1, :cond_b

    const/4 p1, 0x1

    goto :goto_b

    :cond_b
    const/4 p1, 0x0

    :goto_b
    iput-boolean p1, p0, Lcom/android/launcher3/be;->IX:Z

    .line 51
    iget-boolean p1, p0, Lcom/android/launcher3/be;->IJ:Z

    if-eqz p1, :cond_c

    iget-boolean p1, p0, Lcom/android/launcher3/be;->IW:Z

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    goto :goto_c

    :cond_c
    const/4 p1, 0x0

    :goto_c
    iput-boolean p1, p0, Lcom/android/launcher3/be;->Jb:Z

    .line 52
    iget-boolean p1, p0, Lcom/android/launcher3/be;->IJ:Z

    if-eqz p1, :cond_d

    iget-boolean p1, p0, Lcom/android/launcher3/be;->IU:Z

    if-eqz p1, :cond_d

    const/4 p1, 0x1

    goto :goto_d

    :cond_d
    const/4 p1, 0x0

    :goto_d
    iput-boolean p1, p0, Lcom/android/launcher3/be;->IY:Z

    .line 53
    iget-boolean p1, p0, Lcom/android/launcher3/be;->IP:Z

    if-eqz p1, :cond_e

    iget-boolean p1, p0, Lcom/android/launcher3/be;->IR:Z

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    goto :goto_e

    :cond_e
    const/4 p1, 0x0

    :goto_e
    iput-boolean p1, p0, Lcom/android/launcher3/be;->Jc:Z

    .line 54
    iget-boolean p1, p0, Lcom/android/launcher3/be;->IP:Z

    if-eqz p1, :cond_f

    iget-boolean p1, p0, Lcom/android/launcher3/be;->IV:Z

    if-eqz p1, :cond_f

    const/4 p1, 0x1

    goto :goto_f

    :cond_f
    const/4 p1, 0x0

    :goto_f
    iput-boolean p1, p0, Lcom/android/launcher3/be;->IZ:Z

    .line 55
    iget-boolean p1, p0, Lcom/android/launcher3/be;->IL:Z

    if-eqz p1, :cond_10

    iget-boolean p1, p0, Lcom/android/launcher3/be;->IR:Z

    if-eqz p1, :cond_10

    const/4 p1, 0x1

    goto :goto_10

    :cond_10
    const/4 p1, 0x0

    :goto_10
    iput-boolean p1, p0, Lcom/android/launcher3/be;->Ja:Z

    .line 56
    iget-boolean p1, p0, Lcom/android/launcher3/be;->IK:Z

    if-eqz p1, :cond_11

    iget-boolean p1, p0, Lcom/android/launcher3/be;->IX:Z

    if-eqz p1, :cond_11

    const/4 p1, 0x1

    goto :goto_11

    :cond_11
    const/4 p1, 0x0

    :goto_11
    iput-boolean p1, p0, Lcom/android/launcher3/be;->Jd:Z

    .line 57
    iget-boolean p1, p0, Lcom/android/launcher3/be;->IQ:Z

    if-eqz p1, :cond_12

    iget-boolean p1, p0, Lcom/android/launcher3/be;->IT:Z

    if-eqz p1, :cond_12

    const/4 v1, 0x1

    :cond_12
    iput-boolean v1, p0, Lcom/android/launcher3/be;->Je:Z

    return-void
.end method
