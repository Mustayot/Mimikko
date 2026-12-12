.class Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;
.super Ljava/lang/Object;
.source "CompatActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "FragmentStackEntity"
.end annotation


# instance fields
.field private isSticky:Z

.field private requestCode:I

.field result:Landroid/os/Bundle;

.field resultCode:I


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->isSticky:Z

    const/4 v1, -0x1

    .line 50
    iput v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->requestCode:I

    .line 51
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->resultCode:I

    const/4 v0, 0x0

    .line 53
    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->result:Landroid/os/Bundle;

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$1;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;)Z
    .locals 0

    .line 45
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->isSticky:Z

    return p0
.end method

.method static synthetic access$102(Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;Z)Z
    .locals 0

    .line 45
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->isSticky:Z

    return p1
.end method

.method static synthetic access$200(Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;)I
    .locals 0

    .line 45
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->requestCode:I

    return p0
.end method

.method static synthetic access$202(Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;I)I
    .locals 0

    .line 45
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->requestCode:I

    return p1
.end method
