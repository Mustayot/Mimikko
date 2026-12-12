.class public Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;
.super Lcom/android/launcher3/Hotseat;
.source "MimikkoHotSeat.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;


# instance fields
.field private cqE:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lcom/android/launcher3/Hotseat;-><init>(Landroid/content/Context;)V

    .line 21
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/Hotseat;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 26
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/Hotseat;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 31
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;->init()V

    return-void
.end method

.method private Qz()V
    .locals 0

    return-void
.end method

.method private ZQ()V
    .locals 2

    .line 46
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;->cqE:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;

    .line 47
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;->cqE:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->aln()V

    return-void
.end method

.method private ZR()V
    .locals 0

    return-void
.end method

.method private init()V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;->Qz()V

    .line 37
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;->ZQ()V

    .line 38
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;->ZR()V

    return-void
.end method


# virtual methods
.method public getHotSeatHeight()I
    .locals 1

    .line 64
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;->getHeight()I

    move-result v0

    return v0
.end method

.method public getPresenter()Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;->cqE:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;

    return-object v0
.end method

.method public getWorkspace()Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    return-object v0
.end method

.method public onDestroy()V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;->cqE:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->alo()V

    return-void
.end method
