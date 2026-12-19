.class public Ldev/verlari/relapse/RootService;
.super Landroid/app/Service;
.source "RootService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/verlari/relapse/RootService$Watch;
    }
.end annotation


# static fields
.field static final ACTION_RUN:Ljava/lang/String; = "dev.verlari.relapse.action.ROOT"

.field static final ACTION_STATE:Ljava/lang/String; = "dev.verlari.relapse.action.ROOT_STATE"

.field static final CHANNEL:Ljava/lang/String; = "relapse-boot"

.field static final NOTE_ID:I = 0x29

.field static final WINDOW_MS:J = 0x16e360L

.field static volatile active:Z


# instance fields
.field adb:Ldev/verlari/relapse/Adb;

.field final io:Ljava/util/concurrent/ExecutorService;

.field volatile lastRecoverAt:J

.field volatile lastWirelessKick:J

.field volatile lastWirelessToggleAt:J

.field mdns:Ldev/verlari/relapse/Mdns;

.field multicastLock:Landroid/net/wifi/WifiManager$MulticastLock;

.field prefs:Landroid/content/SharedPreferences;

.field volatile serial:Ljava/lang/String;

.field volatile stop:Z

.field final ui:Landroid/os/Handler;

.field wake:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 45
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 56
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Ldev/verlari/relapse/RootService;->ui:Landroid/os/Handler;

    .line 57
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Ldev/verlari/relapse/RootService;->io:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method static compact(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 870
    const/16 v0, 0xd

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xa

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 871
    :goto_0
    const-string v0, "  "

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 872
    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 874
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xb4

    if-le v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/16 v2, 0xb1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method static exploitGone(Ldev/verlari/relapse/Adb;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 680
    invoke-static {p0, p1, p2}, Ldev/verlari/relapse/RootService;->watch(Ldev/verlari/relapse/Adb;Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/RootService$Watch;

    move-result-object p0

    iget-boolean p0, p0, Ldev/verlari/relapse/RootService$Watch;->gone:Z

    return p0
.end method

.method static firstWord(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 858
    if-nez p0, :cond_0

    .line 859
    const-string p0, ""

    return-object p0

    .line 861
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 862
    const/4 v0, 0x0

    move v1, v0

    .line 863
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-nez v2, :cond_1

    .line 864
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 866
    :cond_1
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$onCreate$0()V
    .locals 0

    .line 81
    return-void
.end method

.method static parseUid(Ljava/lang/String;)I
    .locals 6

    .line 612
    const/4 v0, -0x1

    if-nez p0, :cond_0

    .line 613
    return v0

    .line 615
    :cond_0
    const-string v1, "uid="

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 616
    :goto_0
    if-ltz v2, :cond_3

    .line 617
    add-int/lit8 v2, v2, 0x4

    .line 618
    move v3, v2

    .line 619
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x30

    if-lt v4, v5, :cond_1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x39

    if-gt v4, v5, :cond_1

    .line 620
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 622
    :cond_1
    if-le v3, v2, :cond_2

    .line 624
    :try_start_0
    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 625
    :catchall_0
    move-exception v3

    .line 628
    :cond_2
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    .line 629
    goto :goto_0

    .line 630
    :cond_3
    return v0
.end method

.method static sha([B)Ljava/lang/String;
    .locals 7

    .line 845
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 846
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 847
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 848
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-byte v4, p0, v3

    .line 849
    const-string v5, "%02x"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    aput-object v4, v6, v2

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 848
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 851
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 852
    :catchall_0
    move-exception p0

    .line 853
    const-string p0, ""

    return-object p0
.end method

.method static watch(Ldev/verlari/relapse/Adb;Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/RootService$Watch;
    .locals 3

    .line 587
    new-instance v0, Ldev/verlari/relapse/RootService$Watch;

    invoke-direct {v0}, Ldev/verlari/relapse/RootService$Watch;-><init>()V

    .line 588
    if-nez p2, :cond_0

    const-string p2, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 591
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "u=; if grep -q \'SU_READY\' /data/local/tmp/one_root.log 2>/dev/null; then u=$(/system/bin/timeout 8 /data/local/tmp/su -c \'id -u\' 2>/dev/null); fi; echo \"uid=$u\"; if [ -n \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\' ] && [ -d /proc/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " ]; then echo run; elif pgrep -f \'[r]ebalance shell\' >/dev/null 2>&1; then echo run; elif pgrep -f \'[o]ne.sh\' >/dev/null 2>&1; then echo run; else echo gone; fi"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 599
    const/16 v1, 0x14

    :try_start_0
    invoke-virtual {p0, p1, p2, v1}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;I)Ldev/verlari/relapse/Adb$Res;

    move-result-object p0

    iget-object p0, p0, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    .line 600
    const-string p1, "uid="

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    iput-boolean p1, v0, Ldev/verlari/relapse/RootService$Watch;->reply:Z

    .line 601
    iget-boolean p1, v0, Ldev/verlari/relapse/RootService$Watch;->reply:Z

    if-eqz p1, :cond_1

    const-string p1, "gone"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    iput-boolean p1, v0, Ldev/verlari/relapse/RootService$Watch;->gone:Z

    .line 602
    iget-boolean p1, v0, Ldev/verlari/relapse/RootService$Watch;->reply:Z

    if-eqz p1, :cond_2

    .line 603
    invoke-static {p0}, Ldev/verlari/relapse/RootService;->parseUid(Ljava/lang/String;)I

    move-result p0

    iput p0, v0, Ldev/verlari/relapse/RootService$Watch;->uid:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 606
    :cond_2
    goto :goto_2

    .line 605
    :catchall_0
    move-exception p0

    .line 607
    :goto_2
    return-object v0
.end method

.method static write(Ljava/io/File;[B)Z
    .locals 2

    .line 825
    nop

    .line 827
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 828
    :try_start_1
    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 829
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 830
    nop

    .line 834
    nop

    .line 836
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 838
    goto :goto_0

    .line 837
    :catchall_0
    move-exception p0

    .line 830
    :goto_0
    const/4 p0, 0x1

    return p0

    .line 831
    :catchall_1
    move-exception p0

    move-object v0, v1

    goto :goto_1

    :catchall_2
    move-exception p0

    .line 832
    :goto_1
    nop

    .line 834
    if-eqz v0, :cond_0

    .line 836
    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 838
    goto :goto_2

    .line 837
    :catchall_3
    move-exception p0

    .line 832
    :cond_0
    :goto_2
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method asset(Ljava/lang/String;)[B
    .locals 5

    .line 802
    nop

    .line 804
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 805
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 806
    const/high16 v2, 0x10000

    new-array v2, v2, [B

    .line 808
    :goto_0
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    .line 809
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 811
    :cond_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 815
    if-eqz p1, :cond_1

    .line 817
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 819
    goto :goto_1

    .line 818
    :catchall_0
    move-exception p1

    .line 811
    :cond_1
    :goto_1
    return-object v0

    .line 812
    :catchall_1
    move-exception v1

    goto :goto_2

    :catchall_2
    move-exception p1

    move-object p1, v0

    .line 813
    :goto_2
    nop

    .line 815
    if-eqz p1, :cond_2

    .line 817
    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 819
    goto :goto_3

    .line 818
    :catchall_3
    move-exception p1

    .line 813
    :cond_2
    :goto_3
    return-object v0
.end method

.method bzNote()Ljava/lang/String;
    .locals 2

    .line 400
    :try_start_0
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    iget-object v1, p0, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Ldev/verlari/relapse/ByteZuku;->auto(Landroid/content/Context;Ldev/verlari/relapse/Adb;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 403
    goto :goto_0

    .line 401
    :catchall_0
    move-exception v0

    .line 402
    const/4 v0, 0x0

    .line 404
    :goto_0
    if-nez v0, :cond_0

    const-string v0, "open Sh4pe"

    goto :goto_1

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 open Sh4pe"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0
.end method

.method channel()V
    .locals 5

    .line 708
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    .line 709
    return-void

    .line 712
    :cond_0
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Ldev/verlari/relapse/RootService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 713
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "relapse-boot"

    const-string v3, "root on boot"

    const/4 v4, 0x2

    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 715
    const-string v2, "one exploit run per boot"

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 716
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 717
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 718
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 720
    goto :goto_0

    .line 719
    :catchall_0
    move-exception v0

    .line 721
    :goto_0
    return-void
.end method

.method connect(I)Z
    .locals 14

    .line 463
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v2, p1

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 464
    nop

    .line 465
    nop

    .line 466
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    const-wide/16 v2, 0x0

    move-wide v4, v2

    .line 467
    :goto_0
    iget-boolean v6, p0, Ldev/verlari/relapse/RootService;->stop:Z

    const/4 v7, 0x0

    if-nez v6, :cond_9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    cmp-long v6, v8, v0

    if-gez v6, :cond_9

    .line 468
    iget-object v6, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {v6}, Ldev/verlari/relapse/Adb;->devices()Ldev/verlari/relapse/Adb$Res;

    move-result-object v6

    iget-object v6, v6, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    invoke-static {v6}, Ldev/verlari/relapse/Adb;->firstSerial(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 469
    const/4 v8, 0x1

    if-eqz v6, :cond_0

    .line 470
    iput-object v6, p0, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    .line 471
    return v8

    .line 473
    :cond_0
    new-instance v6, Ljava/util/LinkedHashSet;

    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    .line 474
    iget-object v9, p0, Ldev/verlari/relapse/RootService;->mdns:Ldev/verlari/relapse/Mdns;

    if-eqz v9, :cond_2

    .line 475
    invoke-virtual {v9}, Ldev/verlari/relapse/Mdns;->connectAll()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ldev/verlari/relapse/Mdns$Svc;

    .line 476
    iget v11, v10, Ldev/verlari/relapse/Mdns$Svc;->port:I

    if-lez v11, :cond_1

    .line 477
    iget v10, v10, Ldev/verlari/relapse/Mdns$Svc;->port:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 479
    :cond_1
    goto :goto_1

    .line 481
    :cond_2
    iget-object v9, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {v9}, Ldev/verlari/relapse/Adb;->mdnsConnectPorts()Ljava/util/Set;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    .line 482
    nop

    .line 483
    invoke-virtual {v6}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 484
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {p1, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 485
    goto :goto_2

    .line 487
    :cond_3
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {p1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 488
    nop

    .line 489
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "localhost:"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v11, "connecting"

    invoke-virtual {p0, v11, v7}, Ldev/verlari/relapse/RootService;->progress(Ljava/lang/String;Ljava/lang/String;)V

    .line 490
    iget-object v7, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ldev/verlari/relapse/Adb;->connect(Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    .line 491
    iget-object v7, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {v7}, Ldev/verlari/relapse/Adb;->devices()Ldev/verlari/relapse/Adb$Res;

    move-result-object v7

    iget-object v7, v7, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    invoke-static {v7}, Ldev/verlari/relapse/Adb;->firstSerial(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 492
    if-eqz v7, :cond_4

    .line 493
    iput-object v7, p0, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    .line 494
    return v8

    .line 496
    :cond_4
    move v7, v8

    goto :goto_2

    .line 497
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 498
    if-nez v7, :cond_7

    .line 499
    sub-long v10, v8, v2

    const-wide/16 v12, 0x2710

    cmp-long v6, v10, v12

    if-lez v6, :cond_6

    .line 500
    nop

    .line 501
    iget-object v2, p0, Ldev/verlari/relapse/RootService;->ui:Landroid/os/Handler;

    new-instance v3, Ldev/verlari/relapse/RootService$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Ldev/verlari/relapse/RootService$$ExternalSyntheticLambda1;-><init>(Ldev/verlari/relapse/RootService;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-wide v2, v8

    .line 507
    :cond_6
    sub-long v10, v8, v4

    const-wide/16 v12, 0x2328

    cmp-long v6, v10, v12

    if-lez v6, :cond_7

    .line 508
    nop

    .line 510
    :try_start_0
    iget-object v4, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {v4}, Ldev/verlari/relapse/Adb;->killServer()Ldev/verlari/relapse/Adb$Res;

    .line 511
    iget-object v4, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {v4}, Ldev/verlari/relapse/Adb;->startServer()Ldev/verlari/relapse/Adb$Res;

    .line 512
    iget-object v4, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {v4}, Ldev/verlari/relapse/Adb;->clearMdnsCache()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 514
    goto :goto_3

    .line 513
    :catchall_0
    move-exception v4

    .line 517
    :goto_3
    move-wide v4, v8

    :cond_7
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->kickWireless()V

    .line 518
    if-eqz v7, :cond_8

    const-wide/16 v6, 0x190

    goto :goto_4

    :cond_8
    const-wide/16 v6, 0x4b0

    :goto_4
    invoke-virtual {p0, v6, v7}, Ldev/verlari/relapse/RootService;->sleep(J)V

    .line 519
    goto/16 :goto_0

    .line 520
    :cond_9
    return v7
.end method

.method enableWireless()V
    .locals 3

    .line 410
    const-string v0, "adb_wifi_enabled"

    :try_start_0
    const-string v1, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {p0, v1}, Ldev/verlari/relapse/RootService;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 412
    return-void

    .line 414
    :cond_0
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 415
    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    .line 416
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, v0, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 417
    const-wide/16 v0, 0x9c4

    invoke-virtual {p0, v0, v1}, Ldev/verlari/relapse/RootService;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 420
    :cond_1
    goto :goto_0

    .line 419
    :catchall_0
    move-exception v0

    .line 421
    :goto_0
    return-void
.end method

.method finish(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 4

    .line 783
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p3, :cond_0

    const-string v2, "root active \u00b7 "

    goto :goto_0

    :cond_0
    const-string v2, ""

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "boot_status"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 784
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "boot_status_at"

    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 786
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Ldev/verlari/relapse/RootService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 787
    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v1}, Ldev/verlari/relapse/RootService;->note(Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;

    move-result-object p1

    const/16 p2, 0x29

    invoke-virtual {v0, p2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 789
    goto :goto_1

    .line 788
    :catchall_0
    move-exception p1

    .line 791
    :goto_1
    :try_start_1
    new-instance p1, Landroid/content/Intent;

    const-string p2, "dev.verlari.relapse.action.ROOT_STATE"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 792
    const-string p2, "ok"

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 793
    invoke-virtual {p0, p1}, Ldev/verlari/relapse/RootService;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 795
    goto :goto_2

    .line 794
    :catchall_1
    move-exception p1

    .line 796
    :goto_2
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Ldev/verlari/relapse/RootService;->stopForeground(I)V

    .line 797
    iget-object p1, p0, Ldev/verlari/relapse/RootService;->ui:Landroid/os/Handler;

    new-instance p2, Ldev/verlari/relapse/RootService$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Ldev/verlari/relapse/RootService$$ExternalSyntheticLambda2;-><init>(Ldev/verlari/relapse/RootService;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 798
    return-void
.end method

.method forceReconnect()Z
    .locals 2

    .line 524
    const-string v0, "Sh4peBoot"

    const-string v1, "restarting private adb server / rediscovering"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    :try_start_0
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {v0}, Ldev/verlari/relapse/Adb;->killServer()Ldev/verlari/relapse/Adb$Res;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 528
    goto :goto_0

    .line 527
    :catchall_0
    move-exception v0

    .line 529
    :goto_0
    const-wide/16 v0, 0x15e

    invoke-virtual {p0, v0, v1}, Ldev/verlari/relapse/RootService;->sleep(J)V

    .line 531
    :try_start_1
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {v0}, Ldev/verlari/relapse/Adb;->startServer()Ldev/verlari/relapse/Adb$Res;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 533
    goto :goto_1

    .line 532
    :catchall_1
    move-exception v0

    .line 534
    :goto_1
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {v0}, Ldev/verlari/relapse/Adb;->clearMdnsCache()V

    .line 535
    const-wide/16 v0, 0xfa

    invoke-virtual {p0, v0, v1}, Ldev/verlari/relapse/RootService;->sleep(J)V

    .line 536
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    .line 537
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->mdns:Ldev/verlari/relapse/Mdns;

    if-eqz v0, :cond_0

    .line 538
    invoke-virtual {v0}, Ldev/verlari/relapse/Mdns;->restart()V

    .line 540
    :cond_0
    const/16 v0, 0x14

    invoke-virtual {p0, v0}, Ldev/verlari/relapse/RootService;->connect(I)Z

    move-result v0

    return v0
.end method

.method kickWireless()V
    .locals 12

    .line 430
    const-string v0, "Sh4peBoot"

    const-string v1, "adb_wifi_enabled"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 431
    iget-wide v4, p0, Ldev/verlari/relapse/RootService;->lastWirelessKick:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0xfa0

    cmp-long v4, v4, v6

    if-gez v4, :cond_0

    .line 432
    return-void

    .line 435
    :cond_0
    :try_start_0
    const-string v4, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {p0, v4}, Ldev/verlari/relapse/RootService;->checkSelfPermission(Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_1

    .line 437
    return-void

    .line 439
    :cond_1
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v4, v1, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v4

    .line 440
    const/4 v6, -0x1

    const/4 v7, 0x1

    if-eq v4, v7, :cond_2

    .line 441
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-static {v5, v1, v7}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 442
    iput-wide v2, p0, Ldev/verlari/relapse/RootService;->lastWirelessKick:J

    .line 443
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "wireless set 1 was="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " now="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 444
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, v1, v6}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 443
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    return-void

    .line 447
    :cond_2
    iget-wide v8, p0, Ldev/verlari/relapse/RootService;->lastWirelessToggleAt:J

    sub-long v8, v2, v8

    const-wide/16 v10, 0x3a98

    cmp-long v4, v8, v10

    if-gez v4, :cond_3

    .line 448
    return-void

    .line 450
    :cond_3
    iput-wide v2, p0, Ldev/verlari/relapse/RootService;->lastWirelessToggleAt:J

    .line 451
    iput-wide v2, p0, Ldev/verlari/relapse/RootService;->lastWirelessKick:J

    .line 452
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v1, v5}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 453
    const-wide/16 v2, 0x15e

    invoke-virtual {p0, v2, v3}, Ldev/verlari/relapse/RootService;->sleep(J)V

    .line 454
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v1, v7}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 455
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "wireless toggled 0->1 now="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 456
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, v1, v6}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 455
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 459
    goto :goto_0

    .line 457
    :catchall_0
    move-exception v1

    .line 458
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "wireless kick failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    :goto_0
    return-void
.end method

.method synthetic lambda$connect$3$dev-verlari-relapse-RootService()V
    .locals 1

    .line 502
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->mdns:Ldev/verlari/relapse/Mdns;

    if-eqz v0, :cond_0

    .line 503
    invoke-virtual {v0}, Ldev/verlari/relapse/Mdns;->restart()V

    .line 505
    :cond_0
    return-void
.end method

.method synthetic lambda$run$1$dev-verlari-relapse-RootService()V
    .locals 1

    .line 171
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->mdns:Ldev/verlari/relapse/Mdns;

    if-eqz v0, :cond_0

    .line 172
    invoke-virtual {v0}, Ldev/verlari/relapse/Mdns;->start()V

    .line 174
    :cond_0
    return-void
.end method

.method synthetic lambda$undo$2$dev-verlari-relapse-RootService()V
    .locals 1

    .line 381
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->mdns:Ldev/verlari/relapse/Mdns;

    if-eqz v0, :cond_0

    .line 382
    invoke-virtual {v0}, Ldev/verlari/relapse/Mdns;->stop()V

    .line 384
    :cond_0
    return-void
.end method

.method launchUi()V
    .locals 3

    .line 691
    :try_start_0
    const-string v0, "am start -n root.sh4pe.exploit/root.sh4pe.exploit.Sh4peActivity 2>&1"

    invoke-virtual {p0, v0}, Ldev/verlari/relapse/RootService;->sh(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 692
    const-string v1, "Starting: Intent"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 693
    return-void

    .line 696
    :cond_0
    goto :goto_0

    .line 695
    :catchall_0
    move-exception v0

    .line 698
    :goto_0
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ldev/verlari/relapse/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 699
    const/high16 v1, 0x30000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 700
    const-string v1, "auto"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 701
    invoke-virtual {p0, v0}, Ldev/verlari/relapse/RootService;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 703
    goto :goto_1

    .line 702
    :catchall_1
    move-exception v0

    .line 704
    :goto_1
    return-void
.end method

.method note(Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;
    .locals 6

    .line 724
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ldev/verlari/relapse/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 725
    const/high16 v1, 0x30000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 726
    nop

    .line 727
    nop

    .line 728
    nop

    .line 730
    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 732
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_0

    .line 733
    new-instance v2, Landroid/app/Notification$Builder;

    const-string v3, "relapse-boot"

    invoke-direct {v2, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 734
    :cond_0
    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 735
    :goto_0
    const v3, 0x108007c

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Sh4pe \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 736
    invoke-virtual {v3, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 737
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance v3, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v3}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 738
    invoke-virtual {v3, p2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 739
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 740
    invoke-virtual {p1, p3}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 741
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 742
    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 743
    const p2, -0xd09401

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    .line 744
    invoke-virtual {v2}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 72
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 3

    .line 77
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 78
    const-string v0, "relapse"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Ldev/verlari/relapse/RootService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Ldev/verlari/relapse/RootService;->prefs:Landroid/content/SharedPreferences;

    .line 79
    new-instance v0, Ldev/verlari/relapse/Adb;

    invoke-direct {v0, p0}, Ldev/verlari/relapse/Adb;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    .line 80
    new-instance v0, Ldev/verlari/relapse/Mdns;

    iget-object v1, p0, Ldev/verlari/relapse/RootService;->ui:Landroid/os/Handler;

    new-instance v2, Ldev/verlari/relapse/RootService$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Ldev/verlari/relapse/RootService$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v0, p0, v1, v2}, Ldev/verlari/relapse/Mdns;-><init>(Landroid/content/Context;Landroid/os/Handler;Ldev/verlari/relapse/Mdns$Listener;)V

    iput-object v0, p0, Ldev/verlari/relapse/RootService;->mdns:Ldev/verlari/relapse/Mdns;

    .line 82
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->channel()V

    .line 83
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 134
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/verlari/relapse/RootService;->stop:Z

    .line 135
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->wake:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 137
    :try_start_0
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->wake:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 139
    goto :goto_0

    .line 138
    :catchall_0
    move-exception v0

    .line 141
    :cond_0
    :goto_0
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->multicastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 143
    :try_start_1
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->multicastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 145
    goto :goto_1

    .line 144
    :catchall_1
    move-exception v0

    .line 147
    :cond_1
    :goto_1
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 148
    const/4 v0, 0x0

    sput-boolean v0, Ldev/verlari/relapse/RootService;->active:Z

    .line 149
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 150
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    .line 87
    const/4 p2, 0x2

    if-eqz p1, :cond_4

    const-string p3, "dev.verlari.relapse.action.ROOT"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 91
    :cond_0
    iget-object p1, p0, Ldev/verlari/relapse/RootService;->prefs:Landroid/content/SharedPreferences;

    const-string p3, "boot_root"

    const/4 v0, 0x0

    invoke-interface {p1, p3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_1

    .line 92
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->stopSelf()V

    .line 93
    return p2

    .line 95
    :cond_1
    sget-boolean p1, Ldev/verlari/relapse/RootService;->active:Z

    const-string p3, "root on boot"

    const/16 v1, 0x29

    const/4 v2, 0x1

    if-eqz p1, :cond_2

    .line 97
    :try_start_0
    const-string p1, "run already active"

    invoke-virtual {p0, p3, p1, v2}, Ldev/verlari/relapse/RootService;->note(Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Ldev/verlari/relapse/RootService;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    goto :goto_0

    .line 98
    :catchall_0
    move-exception p1

    .line 100
    :goto_0
    return p2

    .line 102
    :cond_2
    sput-boolean v2, Ldev/verlari/relapse/RootService;->active:Z

    .line 104
    :try_start_1
    const-string p1, "preparing this boot\'s single run"

    invoke-virtual {p0, p3, p1, v2}, Ldev/verlari/relapse/RootService;->note(Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Ldev/verlari/relapse/RootService;->startForeground(ILandroid/app/Notification;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 110
    nop

    .line 112
    :try_start_2
    const-string p1, "power"

    invoke-virtual {p0, p1}, Ldev/verlari/relapse/RootService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    .line 113
    const-string p3, "Sh4pe:boot"

    invoke-virtual {p1, v2, p3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    iput-object p1, p0, Ldev/verlari/relapse/RootService;->wake:Landroid/os/PowerManager$WakeLock;

    .line 114
    invoke-virtual {p1, v0}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 115
    iget-object p1, p0, Ldev/verlari/relapse/RootService;->wake:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v1, 0x1b7740

    invoke-virtual {p1, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 117
    goto :goto_1

    .line 116
    :catchall_1
    move-exception p1

    .line 119
    :goto_1
    :try_start_3
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string p3, "wifi"

    .line 120
    invoke-virtual {p1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    .line 121
    if-eqz p1, :cond_3

    .line 122
    const-string p3, "relapse-boot-mdns"

    invoke-virtual {p1, p3}, Landroid/net/wifi/WifiManager;->createMulticastLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$MulticastLock;

    move-result-object p1

    iput-object p1, p0, Ldev/verlari/relapse/RootService;->multicastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    .line 123
    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiManager$MulticastLock;->setReferenceCounted(Z)V

    .line 124
    iget-object p1, p0, Ldev/verlari/relapse/RootService;->multicastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$MulticastLock;->acquire()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 127
    :cond_3
    goto :goto_2

    .line 126
    :catchall_2
    move-exception p1

    .line 128
    :goto_2
    iget-object p1, p0, Ldev/verlari/relapse/RootService;->io:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Ldev/verlari/relapse/RootService$$ExternalSyntheticLambda4;

    invoke-direct {p3, p0}, Ldev/verlari/relapse/RootService$$ExternalSyntheticLambda4;-><init>(Ldev/verlari/relapse/RootService;)V

    invoke-interface {p1, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 129
    return p2

    .line 105
    :catchall_3
    move-exception p1

    .line 107
    sput-boolean v0, Ldev/verlari/relapse/RootService;->active:Z

    .line 108
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->stopSelf()V

    .line 109
    return p2

    .line 88
    :cond_4
    :goto_3
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->stopSelf()V

    .line 89
    return p2
.end method

.method preflight()V
    .locals 5

    .line 362
    const-string v0, "cmd power set-fixed-performance-mode-enabled true 2>&1"

    invoke-virtual {p0, v0}, Ldev/verlari/relapse/RootService;->sh(Ljava/lang/String;)Ljava/lang/String;

    .line 365
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0xc

    if-ge v0, v1, :cond_2

    iget-boolean v1, p0, Ldev/verlari/relapse/RootService;->stop:Z

    if-nez v1, :cond_2

    .line 366
    const-string v1, "cat /proc/loadavg 2>/dev/null"

    invoke-virtual {p0, v1}, Ldev/verlari/relapse/RootService;->sh(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/verlari/relapse/RootService;->firstWord(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 368
    :try_start_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/high16 v3, 0x3ff8000000000000L    # 1.5

    cmpg-double v1, v1, v3

    if-gtz v1, :cond_0

    goto :goto_1

    .line 373
    :cond_0
    nop

    .line 374
    const-wide/16 v1, 0x2bc

    invoke-virtual {p0, v1, v2}, Ldev/verlari/relapse/RootService;->sleep(J)V

    .line 365
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 369
    :cond_1
    :goto_1
    goto :goto_2

    .line 371
    :catchall_0
    move-exception v0

    .line 372
    nop

    .line 376
    :cond_2
    :goto_2
    return-void
.end method

.method progress(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 749
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Ldev/verlari/relapse/RootService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 750
    const/4 v1, 0x1

    invoke-virtual {p0, p1, p2, v1}, Ldev/verlari/relapse/RootService;->note(Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;

    move-result-object p1

    const/16 p2, 0x29

    invoke-virtual {v0, p2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 752
    goto :goto_0

    .line 751
    :catchall_0
    move-exception p1

    .line 753
    :goto_0
    return-void
.end method

.method quick(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 569
    const/16 v0, 0xf

    invoke-virtual {p0, p1, v0}, Ldev/verlari/relapse/RootService;->sh(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method recoverAdb(Z)Z
    .locals 7

    .line 642
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 643
    const/4 v2, 0x0

    if-nez p1, :cond_0

    iget-wide v3, p0, Ldev/verlari/relapse/RootService;->lastRecoverAt:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0x3a98

    cmp-long p1, v3, v5

    if-gez p1, :cond_0

    .line 644
    return v2

    .line 646
    :cond_0
    iput-wide v0, p0, Ldev/verlari/relapse/RootService;->lastRecoverAt:J

    .line 647
    iget-object p1, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {p1}, Ldev/verlari/relapse/Adb;->devices()Ldev/verlari/relapse/Adb$Res;

    move-result-object p1

    iget-object p1, p1, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    invoke-static {p1}, Ldev/verlari/relapse/Adb;->firstSerial(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 648
    if-nez p1, :cond_3

    iget-object v0, p0, Ldev/verlari/relapse/RootService;->mdns:Ldev/verlari/relapse/Mdns;

    if-eqz v0, :cond_3

    .line 649
    invoke-virtual {v0}, Ldev/verlari/relapse/Mdns;->connectAll()Ljava/util/List;

    move-result-object v0

    .line 650
    nop

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_3

    const/4 v1, 0x3

    if-ge v2, v1, :cond_3

    .line 651
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/verlari/relapse/Mdns$Svc;

    .line 652
    iget v3, v1, Ldev/verlari/relapse/Mdns$Svc;->port:I

    if-gtz v3, :cond_1

    .line 653
    goto :goto_1

    .line 655
    :cond_1
    iget-object p1, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "localhost:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v1, v1, Ldev/verlari/relapse/Mdns$Svc;->port:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ldev/verlari/relapse/Adb;->connect(Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    .line 656
    iget-object p1, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {p1}, Ldev/verlari/relapse/Adb;->devices()Ldev/verlari/relapse/Adb$Res;

    move-result-object p1

    iget-object p1, p1, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    invoke-static {p1}, Ldev/verlari/relapse/Adb;->firstSerial(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 657
    if-eqz p1, :cond_2

    .line 658
    goto :goto_2

    .line 650
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 662
    :cond_3
    :goto_2
    if-nez p1, :cond_4

    iget-object v0, p0, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p0, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 664
    iget-object p1, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    iget-object v0, p0, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ldev/verlari/relapse/Adb;->connect(Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    .line 665
    iget-object p1, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {p1}, Ldev/verlari/relapse/Adb;->devices()Ldev/verlari/relapse/Adb$Res;

    move-result-object p1

    iget-object p1, p1, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    invoke-static {p1}, Ldev/verlari/relapse/Adb;->firstSerial(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 667
    :cond_4
    if-nez p1, :cond_5

    .line 668
    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->forceReconnect()Z

    move-result p1

    return p1

    .line 670
    :cond_5
    iput-object p1, p0, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    .line 671
    const/4 p1, 0x1

    return p1
.end method

.method run()V
    .locals 25

    .line 154
    move-object/from16 v1, p0

    const-string v0, "/data/local/tmp/one.sh"

    const-string v2, "41414bfe0f880fb26769b18f2277b71e71f805e06c9d38f8cda7eccf88382a2e"

    const-string v3, "one.sh"

    const-string v4, "getprop ro.product.device"

    const-string v5, "0"

    const-string v6, "soft_reboot"

    const-string v7, "Sh4peBoot"

    const-string v8, "root on boot"

    .line 155
    nop

    .line 156
    nop

    .line 157
    nop

    .line 159
    const/4 v9, 0x1

    const/4 v10, 0x0

    :try_start_0
    iget-object v11, v1, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {v11}, Ldev/verlari/relapse/Adb;->present()Z

    move-result v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    if-nez v11, :cond_0

    .line 160
    :try_start_1
    const-string v0, "libadb.so is missing from the apk"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 348
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->undo()V

    .line 349
    nop

    .line 352
    invoke-virtual {v1, v8, v0, v10}, Ldev/verlari/relapse/RootService;->finish(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 161
    return-void

    .line 345
    :catchall_0
    move-exception v0

    goto/16 :goto_e

    .line 164
    :cond_0
    :try_start_2
    const-string v11, "connecting"

    const-string v12, "starting the private adb server"

    invoke-virtual {v1, v11, v12}, Ldev/verlari/relapse/RootService;->progress(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    const-string v11, "run started"

    invoke-static {v7, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->enableWireless()V

    .line 167
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    iput-wide v11, v1, Ldev/verlari/relapse/RootService;->lastWirelessKick:J

    .line 168
    iget-wide v11, v1, Ldev/verlari/relapse/RootService;->lastWirelessKick:J

    iput-wide v11, v1, Ldev/verlari/relapse/RootService;->lastWirelessToggleAt:J

    .line 169
    iget-object v11, v1, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {v11}, Ldev/verlari/relapse/Adb;->startServer()Ldev/verlari/relapse/Adb$Res;

    .line 170
    iget-object v11, v1, Ldev/verlari/relapse/RootService;->ui:Landroid/os/Handler;

    new-instance v12, Ldev/verlari/relapse/RootService$$ExternalSyntheticLambda5;

    invoke-direct {v12, v1}, Ldev/verlari/relapse/RootService$$ExternalSyntheticLambda5;-><init>(Ldev/verlari/relapse/RootService;)V

    invoke-virtual {v11, v12}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 176
    const/16 v11, 0xb4

    invoke-virtual {v1, v11}, Ldev/verlari/relapse/RootService;->connect(I)Z

    move-result v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_a

    if-nez v11, :cond_1

    .line 177
    :try_start_3
    const-string v0, "wireless debugging did not appear in 3 min \u2014 open Sh4pe once and leave it on screen"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 348
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->undo()V

    .line 349
    nop

    .line 352
    invoke-virtual {v1, v8, v0, v10}, Ldev/verlari/relapse/RootService;->finish(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 178
    return-void

    .line 181
    :cond_1
    :try_start_4
    invoke-virtual {v1, v4}, Ldev/verlari/relapse/RootService;->sh(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 182
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_a

    if-eqz v12, :cond_2

    .line 183
    :try_start_5
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->forceReconnect()Z

    .line 184
    invoke-virtual {v1, v4}, Ldev/verlari/relapse/RootService;->sh(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 186
    :cond_2
    :try_start_6
    const-string v4, "uname -r"

    invoke-virtual {v1, v4}, Ldev/verlari/relapse/RootService;->sh(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 187
    const-string v12, "[ -x /data/local/tmp/su ] && /data/local/tmp/su -c \'id -u\' 2>/dev/null"

    invoke-virtual {v1, v12}, Ldev/verlari/relapse/RootService;->quick(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 190
    invoke-static {v11}, Ldev/verlari/relapse/MainActivity;->questDevice(Ljava/lang/String;)Z

    move-result v13
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_a

    if-nez v13, :cond_4

    .line 191
    :try_start_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "not a Quest 3 / 3S ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v11, "unknown"

    :cond_3
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 348
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->undo()V

    .line 349
    nop

    .line 352
    invoke-virtual {v1, v8, v0, v10}, Ldev/verlari/relapse/RootService;->finish(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 192
    return-void

    .line 194
    :cond_4
    :try_start_8
    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_a

    const-string v12, "root is live (uid 0) \u00b7 "

    const-string v13, "root active"

    if-eqz v11, :cond_5

    .line 195
    nop

    .line 196
    nop

    .line 197
    :try_start_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->bzNote()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 348
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->undo()V

    .line 349
    nop

    .line 352
    invoke-virtual {v1, v13, v0, v9}, Ldev/verlari/relapse/RootService;->finish(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 198
    return-void

    .line 345
    :catchall_1
    move-exception v0

    move v14, v10

    move-object v8, v13

    move v10, v9

    goto/16 :goto_f

    .line 200
    :cond_5
    :try_start_a
    const-string v11, "5.10.252"

    invoke-virtual {v4, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_a

    const-string v14, "kernel "

    if-nez v11, :cond_6

    .line 201
    :try_start_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " is not the 5.10.252 tree"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 348
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->undo()V

    .line 349
    nop

    .line 352
    invoke-virtual {v1, v8, v0, v10}, Ldev/verlari/relapse/RootService;->finish(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 202
    return-void

    .line 204
    :cond_6
    :try_start_c
    invoke-static {v4}, Ldev/verlari/relapse/MainActivity;->knownKernel(Ljava/lang/String;)Z

    move-result v11
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_a

    const-string v15, "rooting"

    if-nez v11, :cond_7

    .line 209
    :try_start_d
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v11, " is newer than the app table \u2014 one.sh will verify"

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v15, v4}, Ldev/verlari/relapse/RootService;->progress(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 212
    :cond_7
    :try_start_e
    const-string v4, "cat /proc/sys/kernel/random/boot_id 2>/dev/null"

    invoke-virtual {v1, v4}, Ldev/verlari/relapse/RootService;->sh(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 213
    const-string v11, "cat /data/local/tmp/.relapse.boot 2>/dev/null"

    invoke-virtual {v1, v11}, Ldev/verlari/relapse/RootService;->sh(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 214
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v14
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_a

    if-nez v14, :cond_8

    :try_start_f
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 215
    const-string v0, "this boot already spent its one exploit run"
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    .line 348
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->undo()V

    .line 349
    nop

    .line 352
    invoke-virtual {v1, v8, v0, v10}, Ldev/verlari/relapse/RootService;->finish(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 216
    return-void

    .line 219
    :cond_8
    :try_start_10
    const-string v4, "loading image"

    const-string v11, "pushing one.sh"

    invoke-virtual {v1, v4, v11}, Ldev/verlari/relapse/RootService;->progress(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    invoke-virtual {v1, v3}, Ldev/verlari/relapse/RootService;->asset(Ljava/lang/String;)[B

    move-result-object v4
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_a

    .line 221
    if-eqz v4, :cond_1d

    :try_start_11
    array-length v11, v4

    const v14, 0xbde1e9

    if-ne v11, v14, :cond_1d

    .line 222
    invoke-static {v4}, Ldev/verlari/relapse/RootService;->sha([B)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_9

    goto/16 :goto_d

    .line 226
    :cond_9
    new-instance v11, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->getCacheDir()Ljava/io/File;

    move-result-object v14

    invoke-direct {v11, v14, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 227
    invoke-static {v11, v4}, Ldev/verlari/relapse/RootService;->write(Ljava/io/File;[B)Z

    move-result v3
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    if-nez v3, :cond_a

    .line 228
    :try_start_12
    const-string v0, "cannot write the image to the app cache"
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    .line 348
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->undo()V

    .line 349
    nop

    .line 352
    invoke-virtual {v1, v8, v0, v10}, Ldev/verlari/relapse/RootService;->finish(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 229
    return-void

    .line 232
    :cond_a
    :try_start_13
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->launchUi()V

    .line 234
    iget-object v3, v1, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    iget-object v4, v1, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    invoke-virtual {v3, v4, v11, v0}, Ldev/verlari/relapse/Adb;->push(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object v3

    .line 235
    iget v3, v3, Ldev/verlari/relapse/Adb$Res;->code:I
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_8

    if-eqz v3, :cond_b

    .line 236
    :try_start_14
    const-string v0, "adb push failed"
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_0

    .line 348
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->undo()V

    .line 349
    nop

    .line 352
    invoke-virtual {v1, v8, v0, v10}, Ldev/verlari/relapse/RootService;->finish(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 237
    return-void

    .line 239
    :cond_b
    :try_start_15
    const-string v3, "chmod 755 /data/local/tmp/one.sh; sha256sum /data/local/tmp/one.sh"

    invoke-virtual {v1, v3}, Ldev/verlari/relapse/RootService;->sh(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/verlari/relapse/RootService;->firstWord(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 241
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_8

    if-nez v2, :cond_c

    .line 242
    :try_start_16
    const-string v0, "device copy hash mismatch"
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_0

    .line 348
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->undo()V

    .line 349
    nop

    .line 352
    invoke-virtual {v1, v8, v0, v10}, Ldev/verlari/relapse/RootService;->finish(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 243
    return-void

    .line 246
    :cond_c
    nop

    .line 247
    :try_start_17
    const-string v2, "preparing"

    const-string v3, "fixed performance mode + quiet background"

    invoke-virtual {v1, v2, v3}, Ldev/verlari/relapse/RootService;->progress(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->preflight()V

    .line 250
    const-string v2, "starting the kernel race (one run this boot)"

    invoke-virtual {v1, v15, v2}, Ldev/verlari/relapse/RootService;->progress(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    const-string v2, "/data/local/tmp/.relapse.pid"

    .line 255
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "rm -f /data/local/tmp/one.log "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/data/local/tmp/su"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " 2>/dev/null; nohup setsid /system/bin/sh -c \'echo $$ >"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "; exec /system/bin/sh "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\' </dev/null >"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/data/local/tmp/one.log"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " 2>&1 & echo LAUNCHED"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 260
    const-string v3, ""
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_7

    .line 261
    move v4, v10

    :goto_0
    const/4 v8, 0x2

    if-ge v4, v8, :cond_e

    :try_start_18
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_e

    iget-boolean v8, v1, Ldev/verlari/relapse/RootService;->stop:Z

    if-nez v8, :cond_e

    .line 262
    iget-object v8, v1, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    iget-object v11, v1, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    const/16 v14, 0x14

    invoke-virtual {v8, v11, v0, v14}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;I)Ldev/verlari/relapse/Adb$Res;

    move-result-object v8

    .line 263
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "launch attempt="

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, " code="

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v14, v8, Ldev/verlari/relapse/Adb$Res;->code:I

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, " out="

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 264
    invoke-virtual {v8}, Ldev/verlari/relapse/Adb$Res;->oneLine()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 263
    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    move v8, v10

    :goto_1
    const/16 v11, 0xa

    if-ge v8, v11, :cond_d

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_d

    iget-boolean v11, v1, Ldev/verlari/relapse/RootService;->stop:Z

    if-nez v11, :cond_d

    .line 266
    const-wide/16 v10, 0x12c

    invoke-virtual {v1, v10, v11}, Ldev/verlari/relapse/RootService;->sleep(J)V

    .line 267
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "cat "

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v10, " 2>/dev/null"

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ldev/verlari/relapse/RootService;->sh(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/verlari/relapse/RootService;->firstWord(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_2

    .line 265
    add-int/lit8 v8, v8, 0x1

    const/4 v10, 0x0

    goto :goto_1

    .line 261
    :cond_d
    add-int/lit8 v4, v4, 0x1

    const/4 v10, 0x0

    goto/16 :goto_0

    .line 345
    :catchall_2
    move-exception v0

    move-object v8, v15

    goto/16 :goto_c

    .line 270
    :cond_e
    :try_start_19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "exploitPid="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    .line 273
    nop

    .line 274
    const-wide/16 v16, 0x0

    const/4 v0, 0x0

    .line 275
    :goto_2
    iget-boolean v2, v1, Ldev/verlari/relapse/RootService;->stop:Z
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_7

    const-string v4, "/data/local/tmp/su -c \'id -u\' 2>/dev/null"

    if-nez v2, :cond_18

    :try_start_1a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v18

    sub-long v18, v18, v10

    const-wide/32 v20, 0x16e360

    cmp-long v2, v18, v20

    if-gez v2, :cond_18

    .line 276
    iget-object v2, v1, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    iget-object v8, v1, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    invoke-static {v2, v8, v3}, Ldev/verlari/relapse/RootService;->watch(Ldev/verlari/relapse/Adb;Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/RootService$Watch;

    move-result-object v2

    .line 277
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "watch serial="

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v14, v1, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v14, " reply="

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-boolean v14, v2, Ldev/verlari/relapse/RootService$Watch;->reply:Z

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v14, " uid="

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v14, v2, Ldev/verlari/relapse/RootService$Watch;->uid:I

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v14, " gone="

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-boolean v14, v2, Ldev/verlari/relapse/RootService$Watch;->gone:Z

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    iget-boolean v8, v2, Ldev/verlari/relapse/RootService$Watch;->reply:Z
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_7

    if-eqz v8, :cond_10

    .line 280
    nop

    .line 281
    :try_start_1b
    iget v0, v2, Ldev/verlari/relapse/RootService$Watch;->uid:I

    if-nez v0, :cond_f

    .line 282
    nop

    .line 283
    nop

    .line 284
    move v10, v9

    move-object v2, v15

    goto/16 :goto_6

    .line 281
    :cond_f
    const/4 v0, 0x0

    goto :goto_3

    .line 289
    :cond_10
    add-int/2addr v0, v9

    .line 290
    const/4 v8, 0x3

    if-lt v0, v8, :cond_12

    .line 291
    nop

    .line 292
    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Ldev/verlari/relapse/RootService;->recoverAdb(Z)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 293
    const-string v0, "adb reconnected after the race restarted adbd"

    invoke-virtual {v1, v15, v0}, Ldev/verlari/relapse/RootService;->progress(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_2

    .line 297
    :cond_11
    const/4 v0, 0x0

    :cond_12
    :goto_3
    :try_start_1c
    iget-boolean v2, v2, Ldev/verlari/relapse/RootService$Watch;->gone:Z
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_7

    if-eqz v2, :cond_15

    .line 300
    move-object v2, v15

    const-wide/16 v14, 0x4b0

    :try_start_1d
    invoke-virtual {v1, v14, v15}, Ldev/verlari/relapse/RootService;->sleep(J)V

    .line 301
    iget-object v14, v1, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    iget-object v15, v1, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    invoke-static {v14, v15, v3}, Ldev/verlari/relapse/RootService;->watch(Ldev/verlari/relapse/Adb;Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/RootService$Watch;

    move-result-object v14

    .line 302
    iget-boolean v15, v14, Ldev/verlari/relapse/RootService$Watch;->reply:Z

    if-eqz v15, :cond_14

    .line 303
    iget v15, v14, Ldev/verlari/relapse/RootService$Watch;->uid:I

    if-nez v15, :cond_13

    .line 304
    nop

    .line 305
    nop

    .line 306
    move v10, v9

    goto/16 :goto_6

    .line 308
    :cond_13
    iget-boolean v14, v14, Ldev/verlari/relapse/RootService$Watch;->gone:Z

    if-eqz v14, :cond_16

    .line 309
    goto/16 :goto_5

    .line 311
    :cond_14
    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Ldev/verlari/relapse/RootService;->recoverAdb(Z)Z

    move-result v15

    if-eqz v15, :cond_16

    .line 312
    invoke-virtual {v1, v4}, Ldev/verlari/relapse/RootService;->quick(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_16

    .line 313
    nop

    .line 314
    move v10, v9

    const/4 v9, 0x0

    goto :goto_6

    .line 297
    :cond_15
    move-object v2, v15

    .line 318
    :cond_16
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v18

    .line 319
    sub-long v20, v18, v16

    const-wide/16 v22, 0x7530

    cmp-long v4, v20, v22

    if-lez v4, :cond_17

    .line 320
    nop

    .line 321
    sub-long v15, v18, v10

    const-wide/16 v20, 0x3e8

    div-long v15, v15, v20

    .line 322
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "kernel race "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-wide/16 v20, 0x3c

    move-wide/from16 v23, v10

    div-long v9, v15, v20

    invoke-virtual {v4, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "m "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    rem-long v8, v15, v20

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "s \u2014 about 3m typical; keep the headset awake"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ldev/verlari/relapse/RootService;->progress(Ljava/lang/String;Ljava/lang/String;)V

    move-wide/from16 v16, v18

    goto :goto_4

    .line 319
    :cond_17
    move-wide/from16 v23, v10

    .line 327
    :goto_4
    const-wide/16 v8, 0x1d4c

    invoke-virtual {v1, v8, v9}, Ldev/verlari/relapse/RootService;->sleep(J)V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_3

    .line 328
    move-object v15, v2

    move-wide/from16 v10, v23

    const/4 v9, 0x1

    goto/16 :goto_2

    .line 345
    :catchall_3
    move-exception v0

    goto/16 :goto_b

    .line 275
    :cond_18
    move-object v2, v15

    .line 330
    :goto_5
    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_6
    if-nez v10, :cond_19

    .line 332
    const/4 v3, 0x1

    :try_start_1e
    invoke-virtual {v1, v3}, Ldev/verlari/relapse/RootService;->recoverAdb(Z)Z

    .line 333
    invoke-virtual {v1, v4}, Ldev/verlari/relapse/RootService;->quick(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_4

    move v10, v0

    goto :goto_8

    .line 345
    :catchall_4
    move-exception v0

    move-object v8, v2

    :goto_7
    move v14, v9

    goto/16 :goto_f

    .line 335
    :cond_19
    :goto_8
    if-eqz v10, :cond_1a

    .line 336
    nop

    .line 337
    :try_start_1f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->bzNote()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_5

    goto :goto_a

    .line 345
    :catchall_5
    move-exception v0

    move v14, v9

    move-object v8, v13

    goto :goto_f

    .line 339
    :cond_1a
    :try_start_20
    const-string v8, "no root this boot"
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_4

    .line 340
    :try_start_21
    const-string v0, "tail -n 3 /data/local/tmp/one.log 2>/dev/null"

    invoke-virtual {v1, v0}, Ldev/verlari/relapse/RootService;->sh(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 341
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 342
    const-string v0, "the exploit exited before root \u2014 reboot to try again"

    goto :goto_9

    .line 343
    :cond_1b
    invoke-static {v0}, Ldev/verlari/relapse/RootService;->compact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_6

    :goto_9
    move-object v13, v8

    .line 348
    :goto_a
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->undo()V

    .line 349
    if-eqz v10, :cond_1c

    if-eqz v9, :cond_1c

    iget-object v2, v1, Ldev/verlari/relapse/RootService;->prefs:Landroid/content/SharedPreferences;

    const/4 v3, 0x1

    invoke-interface {v2, v6, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 350
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->softReboot()V

    .line 352
    :cond_1c
    invoke-virtual {v1, v13, v0, v10}, Ldev/verlari/relapse/RootService;->finish(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_10

    .line 345
    :catchall_6
    move-exception v0

    goto :goto_7

    :catchall_7
    move-exception v0

    move-object v2, v15

    :goto_b
    move-object v8, v2

    goto :goto_c

    :catchall_8
    move-exception v0

    :goto_c
    const/4 v10, 0x0

    const/4 v14, 0x0

    goto :goto_f

    .line 223
    :cond_1d
    :goto_d
    :try_start_22
    const-string v0, "embedded one.sh does not match its build hash"
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_9

    .line 348
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->undo()V

    .line 349
    nop

    .line 352
    const/4 v2, 0x0

    invoke-virtual {v1, v8, v0, v2}, Ldev/verlari/relapse/RootService;->finish(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 224
    return-void

    .line 345
    :catchall_9
    move-exception v0

    const/4 v2, 0x0

    move v10, v2

    goto :goto_e

    :catchall_a
    move-exception v0

    move v2, v10

    :goto_e
    move v14, v10

    .line 346
    :goto_f
    :try_start_23
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_b

    .line 348
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->undo()V

    .line 349
    if-eqz v10, :cond_1e

    if-eqz v14, :cond_1e

    iget-object v2, v1, Ldev/verlari/relapse/RootService;->prefs:Landroid/content/SharedPreferences;

    const/4 v3, 0x1

    invoke-interface {v2, v6, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 350
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->softReboot()V

    .line 352
    :cond_1e
    invoke-virtual {v1, v8, v0, v10}, Ldev/verlari/relapse/RootService;->finish(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 353
    :goto_10
    nop

    .line 354
    return-void

    .line 348
    :catchall_b
    move-exception v0

    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->undo()V

    .line 349
    if-eqz v10, :cond_1f

    if-eqz v14, :cond_1f

    iget-object v2, v1, Ldev/verlari/relapse/RootService;->prefs:Landroid/content/SharedPreferences;

    const/4 v3, 0x1

    invoke-interface {v2, v6, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 350
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/RootService;->softReboot()V

    .line 352
    :cond_1f
    const-string v2, "did not start"

    invoke-virtual {v1, v8, v2, v10}, Ldev/verlari/relapse/RootService;->finish(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 353
    throw v0
.end method

.method sh(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 544
    const/16 v0, 0x3c

    invoke-virtual {p0, p1, v0}, Ldev/verlari/relapse/RootService;->sh(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method sh(Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    .line 548
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    .line 549
    const-string v1, ""

    if-nez v0, :cond_0

    .line 550
    return-object v1

    .line 553
    :cond_0
    :try_start_0
    iget-object v2, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {v2, v0, p1, p2}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;I)Ldev/verlari/relapse/Adb$Res;

    move-result-object v0

    .line 554
    iget-object v2, v0, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    invoke-static {v2}, Ldev/verlari/relapse/MainActivity;->isAdbError(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Ldev/verlari/relapse/RootService;->forceReconnect()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 555
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    .line 556
    if-nez v0, :cond_1

    .line 557
    return-object v1

    .line 559
    :cond_1
    iget-object v2, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    invoke-virtual {v2, v0, p1, p2}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;I)Ldev/verlari/relapse/Adb$Res;

    move-result-object v0

    .line 561
    :cond_2
    iget-object p1, v0, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    invoke-static {p1}, Ldev/verlari/relapse/MainActivity;->isAdbError(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    iget-object p1, v0, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    return-object v1

    .line 562
    :catchall_0
    move-exception p1

    .line 563
    return-object v1
.end method

.method sleep(J)V
    .locals 0

    .line 879
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 882
    goto :goto_0

    .line 880
    :catch_0
    move-exception p1

    .line 881
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 883
    :goto_0
    return-void
.end method

.method softReboot()V
    .locals 5

    .line 756
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 757
    return-void

    .line 759
    :cond_0
    const-string v0, "/system/bin/magiskpolicy --live --magisk \"allow shell ctl_start_prop property_service set\" \"allow shell ctl_stop_prop property_service set\" \"allow shell ctl_restart_prop property_service set\" >/dev/null 2>&1; M=$(command -v magisk 2>/dev/null); [ -z \"$M\" ] && M=/system/bin/magisk; \"$M\" resetprop -n ro.dalvik.vm.native.bridge libzygisk.so >/dev/null 2>&1; setprop ctl.stop zygote_secondary 2>/dev/null; setprop ctl.stop zygote 2>/dev/null; setprop ctl.stop audioserver 2>/dev/null; setprop ctl.stop surfaceflinger 2>/dev/null; setprop ctl.stop netd 2>/dev/null; sleep 3; setprop ctl.start netd 2>/dev/null; setprop ctl.start surfaceflinger 2>/dev/null; setprop ctl.start audioserver 2>/dev/null; setprop ctl.start zygote 2>/dev/null; setprop ctl.start zygote_secondary 2>/dev/null"

    .line 777
    :try_start_0
    iget-object v1, p0, Ldev/verlari/relapse/RootService;->adb:Ldev/verlari/relapse/Adb;

    iget-object v2, p0, Ldev/verlari/relapse/RootService;->serial:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/data/local/tmp/su -c "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Ldev/verlari/relapse/MainActivity;->shellQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x14

    invoke-virtual {v1, v2, v0, v3}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;I)Ldev/verlari/relapse/Adb$Res;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 779
    goto :goto_0

    .line 778
    :catchall_0
    move-exception v0

    .line 780
    :goto_0
    return-void
.end method

.method undo()V
    .locals 2

    .line 380
    :try_start_0
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->ui:Landroid/os/Handler;

    new-instance v1, Ldev/verlari/relapse/RootService$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Ldev/verlari/relapse/RootService$$ExternalSyntheticLambda3;-><init>(Ldev/verlari/relapse/RootService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 385
    const-string v0, "cmd power set-fixed-performance-mode-enabled false 2>/dev/null"

    invoke-virtual {p0, v0}, Ldev/verlari/relapse/RootService;->sh(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 387
    goto :goto_0

    .line 386
    :catchall_0
    move-exception v0

    .line 388
    :goto_0
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->wake:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 390
    :try_start_1
    iget-object v0, p0, Ldev/verlari/relapse/RootService;->wake:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 392
    goto :goto_1

    .line 391
    :catchall_1
    move-exception v0

    .line 394
    :cond_0
    :goto_1
    return-void
.end method
