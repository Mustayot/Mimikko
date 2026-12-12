.class Lcom/mimikko/schedule/utils/audiopicker/f;
.super Ljava/lang/Object;
.source "FileFilter.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(Landroid/support/v4/app/FragmentActivity;Lcom/mimikko/schedule/utils/audiopicker/h;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/app/FragmentActivity;",
            "Lcom/mimikko/schedule/utils/audiopicker/h<",
            "Lcom/mimikko/schedule/utils/audiopicker/AudioFile;",
            ">;)V"
        }
    .end annotation

    .line 17
    invoke-virtual {p0}, Landroid/support/v4/app/FragmentActivity;->getSupportLoaderManager()Landroid/support/v4/app/LoaderManager;

    move-result-object v0

    new-instance v1, Lcom/mimikko/schedule/utils/audiopicker/g;

    const/4 v2, 0x2

    invoke-direct {v1, p0, p1, v2}, Lcom/mimikko/schedule/utils/audiopicker/g;-><init>(Landroid/content/Context;Lcom/mimikko/schedule/utils/audiopicker/h;I)V

    const/4 p0, 0x0

    invoke-virtual {v0, v2, p0, v1}, Landroid/support/v4/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroid/support/v4/app/LoaderManager$LoaderCallbacks;)Landroid/support/v4/content/Loader;

    return-void
.end method
