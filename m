Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981867;
	b=3Fqgqi9K1D4LOQK52ic/ZspFt8ew98dmY6W4qgtusd1l3NVoNKgb2AR0zT8GrQHMOnsx
	 yrC/aynByTNAaG7QFeHLxFVG1BNJwWh8MDH+Zxmk770RmQE7ixKGjlh6J2ydRoUKconFT
	 jPeObYwmqBUcM7OytYzVP/7+QZQVZbXVK/8l+FyWsO0iEo2OqYXDGPX6MIqNgn5mqbpmI
	 5rDMmjwEW46EGci2N+j6nCyJwyc3zpwWdLm8zLU/ylrXj4yUD1KDXuwlc+zLVemXCoeVh
	 6m5UhDkU0eel+IDz9LayzJyYdVrnHKcM7yP3vKjxquo+fbDExjKGskN0mxuGhLhisgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FqMeCvSdmIZbEJ6G0S5/K2lh0KU7j6yGaTSY2dxHMXU=;
	b=AUeM8qLd6VBD6xpVkiEMRA3niYLfwFoX++iFaZzIpUKapDv2MIebSUBA8ugcnZ8+yqzu
	 rPvBLqH/z2afBs8Xu5bJkV7KCKnEG6A636KdH27SOF2K2arBE9yZ3GRl/Ah+Sx8CWKIrI
	 c0obnKOWSJXobKSWinK5VzCWe2o7ljXSf17tHpVE54rCB/9BURMmFcIQYdD/tQntVvFnS
	 hdMo1A2xLwz8Cb8RMVFyOfdpW7ka3jbrM9hGaQW6g3w3f1QuPT5Lx/8V1oRS6ht1Ad8eh
	 39suwMemGPCIhS/036UyEYJo3p/uWyfh9O4Hsp487aHuufem366L51cRAKgxG6hDxrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wt/0Gqze";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93497606A32E
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 09:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93497606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wt/0Gqze
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso1272423eec.0
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 01:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981867; x=1797586667; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FqMeCvSdmIZbEJ6G0S5/K2lh0KU7j6yGaTSY2dxHMXU=;
        b=Wt/0GqzeY57P25IYup30mcReomLFxEMxgiFyrX+uS5qxEqB+uNbPNCL03taPBIkAfd
         N5rXLY9LGyhl3XgBMxsxcW1ZG4E1zb6bsbUzJdxzw7iRx2iNw/U+h+Na/YbUPIizhk9D
         LkhKmDPZtZKrCl7eZcXPiFYFtwmYUuO/vymIqzYfisPH6vaWh1/sC8jm8ASfek1cN3K+
         plBQ+YeqkaNUQSazuhqw92BYYIFk9XGFNMX6BKjaSlzxJMUrmxR6PwBggzTfEn/mXwUT
         JhYzM2b3rXSnm2YHS86/D/9wpn9EvyykAJtdPasnoz/KWkOMATHjldc63uFVD9R+bPJN
         2FnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981867; x=1797586667;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqMeCvSdmIZbEJ6G0S5/K2lh0KU7j6yGaTSY2dxHMXU=;
        b=rw9titt/As1KRfikwyWs0c5TFNAtvnpUdNQmwWoiwSpUVxIQmnwZtLmS4/rvzUoRpl
         K+HrdZ6iKzrXLWJss8vsttJhEtHykeCVEzG+bqXt9wUCq/v26124ThT//+6diRADKOru
         qUIdRsS0PiRW7v/rFZ4OrePObKGqjOxoFwx1jC7JL+LMdTZtr3IlMWS/mxqyICdnNICG
         hufUATuRG24HRiU339sXz4iHTvDhyUQxCSCRTE8tMjHj3sbS/H0D9Zm8CR8Vuq+vIP/Y
         f3HuKHW7a7h9JR6b4L5EeGpXC7rRJwXDgsxwb54hM6qtrCrx0QwDEXi0D1xNgLhcJQCB
         PNHA==
X-Forwarded-Encrypted: i=1; AL+hErHuirh1WwCqDlCanoZ9iDo61SGt4db5ckTOa6X2WM/bmRSpIVr/ippAQjHd7ykQVBxDv4CNqTegb4dau2qP8g==@lists.linux.dev
X-Gm-Message-State: APuU4Z+cCao5zzQjb/3m+UVgwyVkxg2LnwMzjhM4l2HMC+EtDQEVHiBj
	Js2ilzkFqhAgbheKNtY/tYm1jc104QQRyXVXrQmEmQrG6Z9MS8g08p0i
X-Gm-Gg: AZFdTZcueM4zjQTa7ejpZ3gnNBQxIdKyGiHy3rO0IMtPPYt0Ln1HZawGnanUCstKx+D
	GW8nvby5u45vrR8Lt2l+ea/PvUpArhu4vHxVgxHuQ9k0BjQe5PhVjAtGcAwAKVtOCVlvNX/Muk2
	q2mEUajZbEnIsqd3686VW9dZxX8rbjNeG6xySBu+WUScOlSAciOyGOQC5kPm+o5dduhDpburRJS
	IXQL1nW0UnqhtYo0RxEvHSQ4gM03tXPO9pLkYFlKR6U6/M9psov37Mmdr5XL+kuMK+V9Zy7p4pc
	UYqLv38u3DtaGrV34Y/2nuAx9iXGEphPt3ddQhjtSCoSV4Mq9W17SveF68DMcIG6kLKkXCW0EW/
	/2mPdQDOp3d168wuzMaKws1fktvY8W6ZvcKmsfG3J3AcetlnacCGcXXkMH9FWVAqp/SYuWl66oA
	jBfcj49Wny3lj5ACB1KM0solwK1nu6BgFdD8bujvJmdpp78zjVoRAb2p6+DSRxabA2ZnmBIfh6H
	7EfhRRGuN6AVuCYNB0Kyv6JL/Cl+13c12iQmHFesu5q9llHOelpltnE/kbnvku2QfpyUHOEcoLE
	+Am9Ab1e90xX62paJfHqOrKYEXCVfPQ=
X-Received: by 2002:a05:7022:29c:20b0:184:992:c9ec with SMTP id a92af1059eb24-1b614dfad84mr1837001c88.38.1796981866525;
        Fri, 11 Dec 2026 01:37:46 -0800 (PST)
Received: from fedora ([2409:40f0:505e:57cb:4726:e53a:8463:cf7a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm4266319c88.1.2026.12.11.01.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:37:46 -0800 (PST)
From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
X-Google-Original-From: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowang@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prabhakar Reddy K <K.Prabhakarr84@gmail.com>,
	syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Subject: [PATCH v4] vhost_task: don't wait for frozen worker in vhost_task_stop()
Date: Fri, 11 Dec 2026 15:06:39 +0530
Message-ID: <20261211093639.74817-1-K.Prabhakarr84@gmail.com>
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
reference-counting struct vhost_task with refcount_t (similar to commit
360395e8dbf9 ("io_uring/sqpoll: don't wait for the thread to exit")):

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
Suggested-by: Jiaming Fan <fan.jiaming@hotmail.com>
Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
---
Changes in v4:
- Rebase onto latest master (resolving context conflict with
  resume_user_mode_work()).
- Clarify exit_mutex comment to describe IN_SIGNAL as a state rather
  than a call (Bradley Morgan).
- Update comment in if (fatal && !stopped) to explain that !stopped
  prevents touching freed vtsk->data after an early vhost_task_stop()
  return (Bradley Morgan).
- Add Suggested-by tag for Jiaming Fan and reference commit 360395e8dbf9.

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
index f63ac0052..83748a429 100644
--- a/kernel/vhost_task.c
+++ b/kernel/vhost_task.c
@@ -4,6 +4,7 @@
  */
 #include <linux/slab.h>
 #include <linux/completion.h>
+#include <linux/refcount.h>
 #include <linux/sched/task.h>
 #include <linux/sched/vhost_task.h>
 #include <linux/resume_user_mode.h>
@@ -12,6 +13,7 @@
 enum vhost_task_flags {
 	VHOST_TASK_FLAGS_STOP,
 	VHOST_TASK_FLAGS_KILLED,
+	VHOST_TASK_FLAGS_IN_SIGNAL,
 };
 
 struct vhost_task {
@@ -21,10 +23,19 @@ struct vhost_task {
 	struct completion exited;
 	unsigned long flags;
 	struct task_struct *task;
-	/* serialize SIGKILL and vhost_task_stop calls */
+	/* serialize SIGKILL and vhost_task_stop, and guard IN_SIGNAL */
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
@@ -42,8 +53,33 @@ static int vhost_task_fn(void *data)
 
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
+				 * STOP wins over SIGKILL here, and it has to.
+				 * vhost_task_stop() may already have returned
+				 * and the caller may have freed vtsk->data, so
+				 * it must not be touched after this point.
+				 */
+				set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags);
+				vtsk->handle_sigkill(vtsk->data);
+			}
+			mutex_unlock(&vtsk->exit_mutex);
+			if (fatal || stopped)
 				break;
 		}
 
@@ -60,18 +96,8 @@ static int vhost_task_fn(void *data)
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
@@ -97,20 +123,25 @@ EXPORT_SYMBOL_GPL(vhost_task_wake);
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
 
@@ -145,6 +176,7 @@ struct vhost_task *vhost_task_create(bool (*fn)(void *),
 		return ERR_PTR(-ENOMEM);
 	init_completion(&vtsk->exited);
 	mutex_init(&vtsk->exit_mutex);
+	refcount_set(&vtsk->refcnt, 2);
 	vtsk->data = arg;
 	vtsk->fn = fn;
 	vtsk->handle_sigkill = handle_sigkill;

base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.56.1

