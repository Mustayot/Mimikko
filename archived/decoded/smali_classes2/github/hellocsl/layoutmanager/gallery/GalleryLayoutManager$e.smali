.class Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;
.super Ljava/lang/Object;
.source "GalleryLayoutManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "e"
.end annotation


# instance fields
.field final synthetic dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

.field dCP:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field

.field dCQ:I


# direct methods
.method public constructor <init>(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)V
    .locals 0

    .line 728
    iput-object p1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 729
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCP:Landroid/util/SparseArray;

    const/4 p1, 0x0

    .line 730
    iput p1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$e;->dCQ:I

    return-void
.end method
