.class public Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;
.super Ljava/lang/Object;
.source "H264TrackImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field beA:Ldef/agm;

.field final synthetic bee:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;

.field beh:I

.field bei:I

.field bej:Z

.field bek:I

.field bel:I

.field bem:Z

.field ben:I

.field beo:I

.field bep:I

.field beq:I

.field ber:I

.field bes:I

.field bet:I

.field beu:I

.field bev:I

.field bew:I

.field bex:I

.field bey:I

.field bez:I


# direct methods
.method public constructor <init>(Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;Ljava/io/InputStream;Ldef/agm;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 663
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bee:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 639
    iput p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beh:I

    .line 640
    iput p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bei:I

    .line 664
    iput-object p3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beA:Ldef/agm;

    .line 665
    invoke-virtual {p2}, Ljava/io/InputStream;->read()I

    .line 666
    invoke-virtual {p2}, Ljava/io/InputStream;->available()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-lt v1, v0, :cond_0

    return-void

    .line 669
    :cond_0
    iput p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beh:I

    .line 670
    iput p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bei:I

    .line 671
    invoke-virtual {p2}, Ljava/io/InputStream;->read()I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    :goto_1
    const/16 v3, 0xff

    if-eq v2, v3, :cond_11

    .line 678
    iget v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beh:I

    add-int/2addr v4, v2

    iput v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beh:I

    .line 679
    invoke-virtual {p2}, Ljava/io/InputStream;->read()I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    :goto_2
    if-eq v2, v3, :cond_10

    .line 687
    iget v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bei:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bei:I

    sub-int v2, v0, v1

    .line 688
    iget v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bei:I

    if-lt v2, v3, :cond_e

    .line 689
    iget v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beh:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_c

    .line 690
    iget-object v2, p3, Ldef/agm;->bnW:Ldef/agn;

    if-eqz v2, :cond_a

    iget-object v2, p3, Ldef/agm;->bnW:Ldef/agn;

    iget-object v2, v2, Ldef/agn;->bou:Ldef/agi;

    if-nez v2, :cond_1

    iget-object v2, p3, Ldef/agm;->bnW:Ldef/agn;

    iget-object v2, v2, Ldef/agn;->bov:Ldef/agi;

    if-nez v2, :cond_1

    iget-object v2, p3, Ldef/agm;->bnW:Ldef/agn;

    iget-boolean v2, v2, Ldef/agn;->bot:Z

    if-eqz v2, :cond_a

    .line 691
    :cond_1
    iget v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bei:I

    new-array v2, v2, [B

    .line 692
    invoke-virtual {p2, v2}, Ljava/io/InputStream;->read([B)I

    .line 693
    iget v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bei:I

    add-int/2addr v1, v4

    .line 694
    new-instance v4, Ldef/agp;

    new-instance v5, Ljava/io/ByteArrayInputStream;

    invoke-direct {v5, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v4, v5}, Ldef/agp;-><init>(Ljava/io/InputStream;)V

    .line 695
    iget-object v2, p3, Ldef/agm;->bnW:Ldef/agn;

    iget-object v2, v2, Ldef/agn;->bou:Ldef/agi;

    if-nez v2, :cond_3

    iget-object v2, p3, Ldef/agm;->bnW:Ldef/agn;

    iget-object v2, v2, Ldef/agn;->bov:Ldef/agi;

    if-eqz v2, :cond_2

    goto :goto_3

    .line 700
    :cond_2
    iput-boolean p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bej:Z

    goto :goto_4

    .line 696
    :cond_3
    :goto_3
    iput-boolean v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bej:Z

    .line 697
    iget-object v2, p3, Ldef/agm;->bnW:Ldef/agn;

    iget-object v2, v2, Ldef/agn;->bou:Ldef/agi;

    iget v2, v2, Ldef/agi;->bmK:I

    add-int/2addr v2, v3

    const-string v5, "SEI: cpb_removal_delay"

    invoke-virtual {v4, v2, v5}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bek:I

    .line 698
    iget-object v2, p3, Ldef/agm;->bnW:Ldef/agn;

    iget-object v2, v2, Ldef/agn;->bou:Ldef/agi;

    iget v2, v2, Ldef/agi;->bmL:I

    add-int/2addr v2, v3

    const-string v5, "SEI: dpb_removal_delay"

    invoke-virtual {v4, v2, v5}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bel:I

    .line 702
    :goto_4
    iget-object v2, p3, Ldef/agm;->bnW:Ldef/agn;

    iget-boolean v2, v2, Ldef/agn;->bot:Z

    if-eqz v2, :cond_f

    const/4 v2, 0x4

    const-string v5, "SEI: pic_struct"

    .line 703
    invoke-virtual {v4, v2, v5}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->ben:I

    .line 705
    iget v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->ben:I

    const/4 v5, 0x2

    packed-switch v2, :pswitch_data_0

    const/4 v2, 0x1

    goto :goto_5

    :pswitch_0
    const/4 v2, 0x3

    goto :goto_5

    :pswitch_1
    const/4 v2, 0x2

    :goto_5
    const/4 v6, 0x0

    :goto_6
    if-lt v6, v2, :cond_4

    goto/16 :goto_c

    .line 726
    :cond_4
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "pic_timing SEI: clock_timestamp_flag["

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "]"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ldef/agp;->de(Ljava/lang/String;)Z

    move-result v7

    iput-boolean v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bem:Z

    .line 727
    iget-boolean v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bem:Z

    if-eqz v7, :cond_9

    const-string v7, "pic_timing SEI: ct_type"

    .line 728
    invoke-virtual {v4, v5, v7}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beo:I

    const-string v7, "pic_timing SEI: nuit_field_based_flag"

    .line 729
    invoke-virtual {v4, v3, v7}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bep:I

    const-string v7, "pic_timing SEI: counting_type"

    const/4 v8, 0x5

    .line 730
    invoke-virtual {v4, v8, v7}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beq:I

    const-string v7, "pic_timing SEI: full_timestamp_flag"

    .line 731
    invoke-virtual {v4, v3, v7}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->ber:I

    const-string v7, "pic_timing SEI: discontinuity_flag"

    .line 732
    invoke-virtual {v4, v3, v7}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bes:I

    const-string v7, "pic_timing SEI: cnt_dropped_flag"

    .line 733
    invoke-virtual {v4, v3, v7}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bet:I

    const/16 v7, 0x8

    const-string v9, "pic_timing SEI: n_frames"

    .line 734
    invoke-virtual {v4, v7, v9}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beu:I

    .line 735
    iget v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->ber:I

    const/4 v9, 0x6

    if-ne v7, v3, :cond_5

    const-string v7, "pic_timing SEI: seconds_value"

    .line 736
    invoke-virtual {v4, v9, v7}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bev:I

    const-string v7, "pic_timing SEI: minutes_value"

    .line 737
    invoke-virtual {v4, v9, v7}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bew:I

    const-string v7, "pic_timing SEI: hours_value"

    .line 738
    invoke-virtual {v4, v8, v7}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bex:I

    goto :goto_7

    :cond_5
    const-string v7, "pic_timing SEI: seconds_flag"

    .line 740
    invoke-virtual {v4, v7}, Ldef/agp;->de(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    const-string v7, "pic_timing SEI: seconds_value"

    .line 741
    invoke-virtual {v4, v9, v7}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bev:I

    const-string v7, "pic_timing SEI: minutes_flag"

    .line 742
    invoke-virtual {v4, v7}, Ldef/agp;->de(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    const-string v7, "pic_timing SEI: minutes_value"

    .line 743
    invoke-virtual {v4, v9, v7}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bew:I

    const-string v7, "pic_timing SEI: hours_flag"

    .line 744
    invoke-virtual {v4, v7}, Ldef/agp;->de(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    const-string v7, "pic_timing SEI: hours_value"

    .line 745
    invoke-virtual {v4, v8, v7}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bex:I

    .line 751
    :cond_6
    :goto_7
    iget-object v7, p3, Ldef/agm;->bnW:Ldef/agn;

    iget-object v7, v7, Ldef/agn;->bou:Ldef/agi;

    const/16 v8, 0x18

    if-eqz v7, :cond_7

    .line 752
    iget-object v7, p3, Ldef/agm;->bnW:Ldef/agn;

    iget-object v7, v7, Ldef/agn;->bou:Ldef/agi;

    iget v7, v7, Ldef/agi;->bey:I

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bey:I

    goto :goto_8

    .line 753
    :cond_7
    iget-object v7, p3, Ldef/agm;->bnW:Ldef/agn;

    iget-object v7, v7, Ldef/agn;->bov:Ldef/agi;

    if-eqz v7, :cond_8

    .line 754
    iget-object v7, p3, Ldef/agm;->bnW:Ldef/agn;

    iget-object v7, v7, Ldef/agn;->bov:Ldef/agi;

    iget v7, v7, Ldef/agi;->bey:I

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bey:I

    goto :goto_8

    .line 756
    :cond_8
    iput v8, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bey:I

    :goto_8
    const-string v7, "pic_timing SEI: time_offset"

    .line 758
    invoke-virtual {v4, v8, v7}, Ldef/agp;->j(ILjava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bez:I

    :cond_9
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_6

    :cond_a
    move v2, v1

    const/4 v1, 0x0

    .line 765
    :goto_9
    iget v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bei:I

    if-lt v1, v3, :cond_b

    goto :goto_b

    .line 766
    :cond_b
    invoke-virtual {p2}, Ljava/io/InputStream;->read()I

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_c
    move v2, v1

    const/4 v1, 0x0

    .line 771
    :goto_a
    iget v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bei:I

    if-lt v1, v3, :cond_d

    :goto_b
    move v1, v2

    goto :goto_c

    .line 772
    :cond_d
    invoke-virtual {p2}, Ljava/io/InputStream;->read()I

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_e
    move v1, v0

    .line 779
    :cond_f
    :goto_c
    invoke-static {}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->KA()Ljava/util/logging/Logger;

    move-result-object v2

    invoke-virtual {p0}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 683
    :cond_10
    iget v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bei:I

    add-int/2addr v4, v2

    iput v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bei:I

    .line 684
    invoke-virtual {p2}, Ljava/io/InputStream;->read()I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    .line 674
    :cond_11
    iget v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beh:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beh:I

    .line 675
    invoke-virtual {p2}, Ljava/io/InputStream;->read()I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 785
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SEIMessage{payloadType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 786
    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beh:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", payloadSize="

    .line 787
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bei:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 785
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 788
    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beh:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    .line 789
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beA:Ldef/agm;

    iget-object v1, v1, Ldef/agm;->bnW:Ldef/agn;

    iget-object v1, v1, Ldef/agn;->bou:Ldef/agi;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beA:Ldef/agm;

    iget-object v1, v1, Ldef/agm;->bnW:Ldef/agn;

    iget-object v1, v1, Ldef/agn;->bov:Ldef/agi;

    if-eqz v1, :cond_1

    .line 791
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, ", cpb_removal_delay="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bek:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", dpb_removal_delay="

    .line 792
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bel:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 791
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 794
    :cond_1
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beA:Ldef/agm;

    iget-object v1, v1, Ldef/agm;->bnW:Ldef/agn;

    iget-boolean v1, v1, Ldef/agn;->bot:Z

    if-eqz v1, :cond_2

    .line 795
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, ", pic_struct="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->ben:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 796
    iget-boolean v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bem:Z

    if-eqz v1, :cond_2

    .line 797
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, ", ct_type="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beo:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", nuit_field_based_flag="

    .line 798
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bep:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", counting_type="

    .line 799
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beq:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", full_timestamp_flag="

    .line 800
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->ber:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", discontinuity_flag="

    .line 801
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bes:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", cnt_dropped_flag="

    .line 802
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bet:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", n_frames="

    .line 803
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beu:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", seconds_value="

    .line 804
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bev:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", minutes_value="

    .line 805
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bew:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", hours_value="

    .line 806
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bex:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", time_offset_length="

    .line 807
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bey:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", time_offset="

    .line 808
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bez:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 797
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 812
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x7d

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
