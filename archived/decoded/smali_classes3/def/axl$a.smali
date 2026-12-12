.class Ldef/axl$a;
.super Ljava/lang/Object;
.source "BackupImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/axl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private ceC:Z

.field private ceD:Z

.field private mFile:Ljava/io/File;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/io/File;Z)V
    .locals 0

    .line 661
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 662
    iput-object p1, p0, Ldef/axl$a;->mFile:Ljava/io/File;

    .line 663
    iput-boolean p2, p0, Ldef/axl$a;->ceC:Z

    const/4 p1, 0x0

    .line 664
    iput-boolean p1, p0, Ldef/axl$a;->ceD:Z

    return-void
.end method

.method static synthetic a(Ldef/axl$a;)Ljava/io/File;
    .locals 0

    .line 652
    iget-object p0, p0, Ldef/axl$a;->mFile:Ljava/io/File;

    return-object p0
.end method


# virtual methods
.method public agq()Z
    .locals 1

    .line 684
    iget-boolean v0, p0, Ldef/axl$a;->ceD:Z

    return v0
.end method

.method public dm(Z)V
    .locals 0

    .line 680
    iput-boolean p1, p0, Ldef/axl$a;->ceC:Z

    return-void
.end method

.method public dn(Z)V
    .locals 0

    .line 688
    iput-boolean p1, p0, Ldef/axl$a;->ceD:Z

    return-void
.end method

.method public getFile()Ljava/io/File;
    .locals 1

    .line 668
    iget-object v0, p0, Ldef/axl$a;->mFile:Ljava/io/File;

    return-object v0
.end method

.method public isUsable()Z
    .locals 1

    .line 676
    iget-boolean v0, p0, Ldef/axl$a;->ceC:Z

    return v0
.end method

.method public setFile(Ljava/io/File;)V
    .locals 0

    .line 672
    iput-object p1, p0, Ldef/axl$a;->mFile:Ljava/io/File;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 693
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MarkableFile{mFile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/axl$a;->mFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mUseable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ldef/axl$a;->ceC:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsRestored="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ldef/axl$a;->ceD:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
