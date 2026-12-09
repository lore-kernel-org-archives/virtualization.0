Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797617;
	b=j1SfC4RIsci/eOIW2xAN4NiLyzu8V+9xyZ7uxDtw5uxrr83wvzJ6OAzkWMDfqGGk+sS/
	 BEjs/ND5FPqzAhgHAcjQL1XPuCx7dpKpFQnSqELE2vWvHUKBBrlaIMMvEWeFfLYW0Htz8
	 B2InDVoqdXuwyVbmGo0YmmmkSUlqCgbOSOXiLYFMO4u754uFiISNjp8Yseo1HatIQQbxG
	 rlQvPJWvsb9vLv7CMYsdtThiG0iP1ccYWRD+9+Zg7MKm5SrD5SGJcmn+3UH89+3XEwzPI
	 sm0d+h24kaP3YbJnJyqgD08acuauEypQfOrQ7giVJ6ZQlTm8GqimF3CbQHvlfJJFkfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pt7hm5PBYXgTtOYhr9uVWm5k3S2iZZkRUiAdeNecwGA=;
	b=V0kIgdkJsqskPCJ/azTerjOBhwxu1QbCDa4ntA3pfgpazb4xifsCddv/YKfjZkW5Enfe
	 tGxmM3j2K13IOdGveg+jVGCPaQFDgxbi83YIeqfCb4GiEjC0xqz3cBNLLcYtOhe4Ihxqv
	 StJxNHbAvfJwtp9/8sfX88hNd7XsjODltp/YT6uE2qXKkbJjBeaLalhznlh9ZGPbWzgRK
	 Pb7IA7A1urMddbQQjRmHdSvcDSmmFNVXvyZk/MbeXugvWGYyrc6wA5sfWdlJXUaRJjyhf
	 rNUEq95SkCXOivHAP/qrqihLsQ0a2bqinXoluR3DKPtl2jtoCJynv5MeJ2mMJanF+fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sfprWuR6;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3922606A31D
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 06:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3922606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sfprWuR6
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso1119097eec.0
        for <virtualization@lists.linux.dev>; Tue, 08 Dec 2026 22:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796797616; x=1797402416; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pt7hm5PBYXgTtOYhr9uVWm5k3S2iZZkRUiAdeNecwGA=;
        b=sfprWuR63wjTmlJuWXE17Ev47q2UjgDMgQIJuAFF9W/lpfCXx3iSL8cH0Ia3V780EB
         mkVuJirDFT14Qw3IGwHmF94hiecqGBflD2CuQMTErYG+OKjiV+f5+aS8DLBip/0DMw2F
         oQ4HQcMpbUf3dWf9jbs95CKIO/4i9YLR8G8Y9wcOCWd30yPfWxr2Kb9QAEGAsoUpqYRO
         xptxE/DUQb3g6MERAvxzSQ75gMO2gj8Wlb2TYa9iBfHsl0HjeWRs9CIYQekKLn/WisHq
         E2883fe5MZPIiqs0S3o2s1j9MUnpkZlci/bqOnwY1f7Ioz/YjWTacvaKFRTLxGhkRdbw
         Pl6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797616; x=1797402416;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pt7hm5PBYXgTtOYhr9uVWm5k3S2iZZkRUiAdeNecwGA=;
        b=XIN7ig7Ys9VvFtg/fdTU814XWPPLXRBgU19BpZzC+1ieN8mYq6gXyoTdLJ2+1Ao6HJ
         AxTWGWX3wqH//KHURX8+qqyMFkvMUnIvcfcOZlhZPeL/2oSTYVgXTZyNwU0HmuOJPFAG
         whewq45fLUTf+nxSt4svdHZVLrZ53X4RNUsnPyHbSuFvz8ZIucwuapJf/nhZUYnZKCul
         +ZFs9TVc2nvfuBPqV1tEIdINKSdN9rdUzBHhGg2ZIOd/3kcpdpJPyp8E+H+nLD6c/zPF
         C3w28NM0pDLOVN5q2gsS7K5BtyY+pN/sBJWOS2t8ngfqd5du5i0K4TLaXtaX8kckpF/C
         e/KA==
X-Forwarded-Encrypted: i=1; AL+hErGibiLbFhDU2PybSf2fRHLuRYlyzR+FRuueSddjF5CV6+qliOgLhH7q8w3osZDq/XQCzufJqrGvyThOrgBDfQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGk51kbl78vEILoXUNtdAfcXC8o2x+HCCou3B/U7f0NNdP5yHh/
	dSsIHXoDz02sGhgCi3X8GZYA0fKtvwSMZtLu7ZUXU9r2yUKwWbs07Y3Z
X-Gm-Gg: AZFdTZchdEBKbt0hsRQn1pxiDt+8H+g2vOH6eckpXdO2trzchAWdtorOZ6K7UrLqhVP
	WSU5/8oRQvCsCz2CshH4Xd4064fEMFYjWjy7yz5kxuMK3yRF6lTxULiMM30nEU9DluCWIIsxhME
	BXS9RbhxPnioVJ12jCYCid8hwFfpp8X8dC4FZaKa9BKES17ug5pc+VuEEvTMK9WXf1ivbinJ/RE
	2AZzVW8fs8juam/yLJ5s7vrDe0gqvRqjhD3ohjBlLugySgcw5KVakQAVMCosVgxtJz/+HBCITUM
	4pdySGit/MkIGYRHolIJz5yqLX2oPPZg9hUs6NHHHtlAtGbQICH3Qsyy3DG4tqXj3WI5pMGiB10
	LVTGxQ1S+0yjli+23FSw9PDmJ1SqCVDZQ0R7Co2cO3ChbKTvhUpkN7oTSj0tivYr/9nCRNK9Fyc
	sng5xz/1EEk0izTpmbpzV6E10ExSKR8Nyh5jLTENEcrtBOiLf1vmlDOVbtTY4LBcvAKXbvgl8xk
	v7jYE0Js5mHRDJwrV9ECZqvjyZb5Ht34ZcD2dJD9sJdnsim7tj65BhFcpoCeYsJWC3bcd38ka3Y
	fnzkxvKq71EI1LitOn09emHR7F9FdQVFoQ==
X-Received: by 2002:a05:7300:e9d9:10b0:386:b54a:7f6e with SMTP id 5a478bee46e88-389bc5627dcmr1668275eec.6.1796797615777;
        Tue, 08 Dec 2026 22:26:55 -0800 (PST)
Received: from fedora ([2409:40f0:5044:ec3d:f795:6a94:7a2d:dde8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm5766498eec.22.2026.12.08.22.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:26:55 -0800 (PST)
From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
X-Google-Original-From: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowang@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prabhakar Reddy K <K.Prabhakarr84@gmail.com>,
	syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Subject: [PATCH v3] vhost_task: don't wait for frozen worker in vhost_task_stop()
Date: Wed,  9 Dec 2026 11:56:21 +0530
Message-ID: <20261209062621.899997-1-K.Prabhakarr84@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

vhost_task_stop() currently waits for the worker thread to exit by calling
wait_for_completion(&vtsk->exited). However, vhost_task workers run as
PF_USER_WORKER threads and call get_signal() when a signal or freeze
request is pending.

This causes an indefinite hang in the following scenario:
1. A process holding a vhost_task worker (for example, KVM's
   kvm-nx-lpage-recovery thread) is frozen via cgroup v1 (__refrigerator),
   cgroup v2 (do_freezer_trap), or stopped via SIGSTOP (do_signal_stop).
2. Another unfrozen process closes the last reference to the VM/device and
   calls vhost_task_stop().
3. vhost_task_stop() sets VHOST_TASK_FLAGS_STOP and wakes the worker, but
   get_signal() immediately loops back into the freeze/stop trap without
   returning to vhost_task_fn().
4. complete(&vtsk->exited) is never reached, so vhost_task_stop() blocks
   forever in D state.

Fix this strictly in the signal_pending() slow path by adding
VHOST_TASK_FLAGS_IN_SIGNAL (serialized under the existing exit_mutex) and
reference-counting struct vhost_task with refcount_t:

- Initialize vtsk->refcnt to 2 in vhost_task_create() (one reference for
  vhost_task_stop() and one for vhost_task_fn()), releasing vtsk->task
  and freeing vtsk via vhost_task_put() only when the last reference is
  dropped.
- Before entering get_signal(), vhost_task_fn() acquires exit_mutex. If
  VHOST_TASK_FLAGS_STOP is already set, it breaks out without entering
  get_signal(); otherwise it sets VHOST_TASK_FLAGS_IN_SIGNAL and unlocks.
- When get_signal() returns (after thaw, SIGCONT, or SIGKILL),
  vhost_task_fn() re-acquires exit_mutex, clears
  VHOST_TASK_FLAGS_IN_SIGNAL, and checks VHOST_TASK_FLAGS_STOP. If a
  fatal signal was received and STOP is not set, it marks
  VHOST_TASK_FLAGS_KILLED and invokes handle_sigkill(). If either fatal
  or STOP is set, it breaks out, calls complete(&vtsk->exited), drops its
  reference via vhost_task_put(), and calls do_exit(0) without touching
  vtsk->data again.
- In vhost_task_stop(), while holding exit_mutex, check
  VHOST_TASK_FLAGS_IN_SIGNAL. If set, set VHOST_TASK_FLAGS_STOP, skip
  wake-up and wait_for_completion(&vtsk->exited), and drop its reference
  via vhost_task_put() after unlocking exit_mutex.

Keeping a reference on both sides across mutex_unlock(&vtsk->exit_mutex)
and complete()/wait_for_completion() prevents a use-after-free if the
worker wakes from get_signal(), contends on exit_mutex, and exits while
vhost_task_stop() is still finishing __mutex_unlock_slowpath(). The
!signal_pending() hot path remains completely untouched.

Reported-by: syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f59eab881ec20d423ab0
Fixes: f9010dbdce91 ("fork, vhost: Use CLONE_THREAD to fix freezer/ps regression")
Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
---
Changes in v3:
- Add refcount_t refcnt (initialized to 2) and vhost_task_put() so struct
  vhost_task stays alive until both vhost_task_stop() and vhost_task_fn()
  finish mutex_unlock(&vtsk->exit_mutex), fixing a use-after-free in
  __mutex_unlock_slowpath() when the resuming worker contends on exit_mutex.
- Verified with KASAN + Lockdep across cgroup v1/v2 freezer, SIGSTOP/SIGCONT,
  SIGSTOP/SIGKILL, ptrace, multi-CPU unlock contention races, and the syzbot
  reproducer.

Changes in v2:
- Avoid locking exit_mutex on the !signal_pending() hot path by tracking
  VHOST_TASK_FLAGS_IN_SIGNAL strictly around get_signal().
 kernel/vhost_task.c | 68 +++++++++++++++++++++++++++++++++------------
 1 file changed, 50 insertions(+), 18 deletions(-)

diff --git a/kernel/vhost_task.c b/kernel/vhost_task.c
index 3717885a5..622de71af 100644
--- a/kernel/vhost_task.c
+++ b/kernel/vhost_task.c
@@ -4,6 +4,7 @@
  */
 #include <linux/slab.h>
 #include <linux/completion.h>
+#include <linux/refcount.h>
 #include <linux/sched/task.h>
 #include <linux/sched/vhost_task.h>
 #include <linux/sched/signal.h>
@@ -11,6 +12,7 @@
 enum vhost_task_flags {
 	VHOST_TASK_FLAGS_STOP,
 	VHOST_TASK_FLAGS_KILLED,
+	VHOST_TASK_FLAGS_IN_SIGNAL,
 };
 
 struct vhost_task {
@@ -20,10 +22,19 @@ struct vhost_task {
 	struct completion exited;
 	unsigned long flags;
 	struct task_struct *task;
-	/* serialize SIGKILL and vhost_task_stop calls */
+	/* serialize SIGKILL, IN_SIGNAL, and vhost_task_stop calls */
 	struct mutex exit_mutex;
+	refcount_t refcnt;
 };
 
+static void vhost_task_put(struct vhost_task *vtsk)
+{
+	if (refcount_dec_and_test(&vtsk->refcnt)) {
+		put_task_struct(vtsk->task);
+		kfree(vtsk);
+	}
+}
+
 static int vhost_task_fn(void *data)
 {
 	struct vhost_task *vtsk = data;
@@ -33,8 +44,33 @@ static int vhost_task_fn(void *data)
 
 		if (signal_pending(current)) {
 			struct ksignal ksig;
+			bool stopped, fatal;
+
+			mutex_lock(&vtsk->exit_mutex);
+			stopped = test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
+			if (!stopped)
+				set_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
+			mutex_unlock(&vtsk->exit_mutex);
+			if (stopped)
+				break;
 
-			if (get_signal(&ksig))
+			fatal = get_signal(&ksig);
+
+			mutex_lock(&vtsk->exit_mutex);
+			clear_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
+			stopped = test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
+			if (fatal && !stopped) {
+				/*
+				 * If a vhost_task_stop and SIGKILL race, we
+				 * can ignore the SIGKILL. When the vhost layer
+				 * has called vhost_task_stop it's already
+				 * stopped new work and flushed.
+				 */
+				set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags);
+				vtsk->handle_sigkill(vtsk->data);
+			}
+			mutex_unlock(&vtsk->exit_mutex);
+			if (fatal || stopped)
 				break;
 		}
 
@@ -51,18 +87,8 @@ static int vhost_task_fn(void *data)
 			schedule();
 	}
 
-	mutex_lock(&vtsk->exit_mutex);
-	/*
-	 * If a vhost_task_stop and SIGKILL race, we can ignore the SIGKILL.
-	 * When the vhost layer has called vhost_task_stop it's already stopped
-	 * new work and flushed.
-	 */
-	if (!test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
-		set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags);
-		vtsk->handle_sigkill(vtsk->data);
-	}
-	mutex_unlock(&vtsk->exit_mutex);
 	complete(&vtsk->exited);
+	vhost_task_put(vtsk);
 
 	do_exit(0);
 }
@@ -88,20 +114,25 @@ EXPORT_SYMBOL_GPL(vhost_task_wake);
  */
 void vhost_task_stop(struct vhost_task *vtsk)
 {
+	bool in_signal;
+
 	mutex_lock(&vtsk->exit_mutex);
+	in_signal = test_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
 	if (!test_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags)) {
 		set_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
-		vhost_task_wake(vtsk);
+		if (!in_signal)
+			vhost_task_wake(vtsk);
 	}
 	mutex_unlock(&vtsk->exit_mutex);
 
 	/*
 	 * Make sure vhost_task_fn is no longer accessing the vhost_task before
-	 * freeing it below.
+	 * returning, unless it is blocked in get_signal() (e.g. frozen or
+	 * stopped), in which case it will drop its ref and exit upon resuming.
 	 */
-	wait_for_completion(&vtsk->exited);
-	put_task_struct(vtsk->task);
-	kfree(vtsk);
+	if (!in_signal)
+		wait_for_completion(&vtsk->exited);
+	vhost_task_put(vtsk);
 }
 EXPORT_SYMBOL_GPL(vhost_task_stop);
 
@@ -136,6 +167,7 @@ struct vhost_task *vhost_task_create(bool (*fn)(void *),
 		return ERR_PTR(-ENOMEM);
 	init_completion(&vtsk->exited);
 	mutex_init(&vtsk->exit_mutex);
+	refcount_set(&vtsk->refcnt, 2);
 	vtsk->data = arg;
 	vtsk->fn = fn;
 	vtsk->handle_sigkill = handle_sigkill;
-- 
2.56.1

