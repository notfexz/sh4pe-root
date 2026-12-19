.class public Ldev/verlari/relapse/RunGuard;
.super Landroid/app/Service;
.source "RunGuard.java"


# static fields
.field static final ACTION_START:Ljava/lang/String; = "dev.verlari.relapse.action.RUN_GUARD"

.field static final CHANNEL:Ljava/lang/String; = "relapse-run"

.field static final NOTE_ID:I = 0x52a2

.field static volatile active:Z


# instance fields
.field private final expire:Ljava/lang/Runnable;

.field private final ui:Landroid/os/Handler;

.field private wake:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 29
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Ldev/verlari/relapse/RunGuard;->ui:Landroid/os/Handler;

    .line 40
    new-instance v0, Ldev/verlari/relapse/RunGuard$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Ldev/verlari/relapse/RunGuard$$ExternalSyntheticLambda0;-><init>(Ldev/verlari/relapse/RunGuard;)V

    iput-object v0, p0, Ldev/verlari/relapse/RunGuard;->expire:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method channel()V
    .locals 5

    .line 101
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    .line 102
    return-void

    .line 105
    :cond_0
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Ldev/verlari/relapse/RunGuard;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 106
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "relapse-run"

    const-string v3, "exploit run"

    const/4 v4, 0x2

    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 108
    const-string v2, "keeps Sh4pe alive while the kernel race runs"

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 109
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 110
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 111
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 113
    goto :goto_0

    .line 112
    :catchall_0
    move-exception v0

    .line 114
    :goto_0
    return-void
.end method

.method note()Landroid/app/Notification;
    .locals 5

    .line 117
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ldev/verlari/relapse/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 118
    const/high16 v1, 0x30000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 119
    nop

    .line 120
    nop

    .line 121
    nop

    .line 123
    const/4 v1, 0x1

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 125
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_0

    .line 126
    new-instance v2, Landroid/app/Notification$Builder;

    const-string v3, "relapse-run"

    invoke-direct {v2, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 127
    :cond_0
    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 128
    :goto_0
    const v3, 0x108007c

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 129
    const-string v3, "Sh4pe \u00b7 root in progress"

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 130
    const-string v3, "the kernel race is running \u2014 do not close Sh4pe"

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    new-instance v3, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v3}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 131
    const-string v4, "the kernel race is running. The app is protected from the memory manager for the whole run."

    invoke-virtual {v3, v4}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 134
    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 135
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 136
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 137
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 138
    const v1, -0xd09401

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 139
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 128
    return-object v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 44
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 0

    .line 49
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 50
    invoke-virtual {p0}, Ldev/verlari/relapse/RunGuard;->channel()V

    .line 51
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 89
    const/4 v0, 0x0

    sput-boolean v0, Ldev/verlari/relapse/RunGuard;->active:Z

    .line 90
    iget-object v0, p0, Ldev/verlari/relapse/RunGuard;->ui:Landroid/os/Handler;

    iget-object v1, p0, Ldev/verlari/relapse/RunGuard;->expire:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 91
    iget-object v0, p0, Ldev/verlari/relapse/RunGuard;->wake:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 93
    :try_start_0
    iget-object v0, p0, Ldev/verlari/relapse/RunGuard;->wake:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 95
    goto :goto_0

    .line 94
    :catchall_0
    move-exception v0

    .line 97
    :cond_0
    :goto_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 98
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    .line 55
    const/4 p2, 0x2

    if-eqz p1, :cond_2

    const-string p3, "dev.verlari.relapse.action.RUN_GUARD"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_2

    .line 59
    :cond_0
    sget-boolean p1, Ldev/verlari/relapse/RunGuard;->active:Z

    const/16 p3, 0x52a2

    if-eqz p1, :cond_1

    .line 61
    :try_start_0
    invoke-virtual {p0}, Ldev/verlari/relapse/RunGuard;->note()Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {p0, p3, p1}, Ldev/verlari/relapse/RunGuard;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    goto :goto_0

    .line 62
    :catchall_0
    move-exception p1

    .line 64
    :goto_0
    return p2

    .line 67
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Ldev/verlari/relapse/RunGuard;->note()Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {p0, p3, p1}, Ldev/verlari/relapse/RunGuard;->startForeground(ILandroid/app/Notification;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 73
    nop

    .line 74
    const/4 p1, 0x1

    sput-boolean p1, Ldev/verlari/relapse/RunGuard;->active:Z

    .line 75
    iget-object p3, p0, Ldev/verlari/relapse/RunGuard;->ui:Landroid/os/Handler;

    iget-object v0, p0, Ldev/verlari/relapse/RunGuard;->expire:Ljava/lang/Runnable;

    invoke-virtual {p3, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 76
    iget-object p3, p0, Ldev/verlari/relapse/RunGuard;->ui:Landroid/os/Handler;

    iget-object v0, p0, Ldev/verlari/relapse/RunGuard;->expire:Ljava/lang/Runnable;

    const-wide/32 v1, 0x200b20

    invoke-virtual {p3, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 78
    :try_start_2
    const-string p3, "power"

    invoke-virtual {p0, p3}, Ldev/verlari/relapse/RunGuard;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/os/PowerManager;

    .line 79
    const-string v0, "Sh4pe:run"

    invoke-virtual {p3, p1, v0}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    iput-object p1, p0, Ldev/verlari/relapse/RunGuard;->wake:Landroid/os/PowerManager$WakeLock;

    .line 80
    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 81
    iget-object p1, p0, Ldev/verlari/relapse/RunGuard;->wake:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p1, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 83
    goto :goto_1

    .line 82
    :catchall_1
    move-exception p1

    .line 84
    :goto_1
    return p2

    .line 68
    :catchall_2
    move-exception p1

    .line 71
    invoke-virtual {p0}, Ldev/verlari/relapse/RunGuard;->stopSelf()V

    .line 72
    return p2

    .line 56
    :cond_2
    :goto_2
    invoke-virtual {p0}, Ldev/verlari/relapse/RunGuard;->stopSelf()V

    .line 57
    return p2
.end method
