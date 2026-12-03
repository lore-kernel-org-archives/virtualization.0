Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314958;
	b=KVKXIedRWLMNXBGj2meTgmTSX38V2FrkK5jTu8gVEEvhX/IF/TehtUsbwVRCO/iC0QvF
	 y03YfekpB9FkBO/wc/+3mnHjsrpxEL7XAyNgaNChjd0CZ5tl0st04heXCrsRzzXTvVUOI
	 6tHVbZrbadlTZ9KOzNsslN9BkSp1asLn7FDfKAabIgfkaOmKeER1yWElDjx9KIWRUK5jM
	 DrvbWdmj/sw4PLLhIPSQTjaph47DM0YanYPtalSAelRaM3l/ACnjB605qZ/vdZjQSl6i8
	 76VgBvCKG/hUP/rRbMsHmVZ9Fg6vzOcn2Do4nEi4RQTmOUIRU7ix1ZTt3TsBYbkEL0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rSqrIgaUQuXo3fQQbkB49qFiUsv3luc4MsqREUVeq94=;
	b=WZkwodnuHihl+0Y8kRNFb6/cJ94yNJcArfpWIyvolL4SBM6o3yoxzfC/xcG6hv4qKr2I
	 JoSZl13WoMl64hxKtDG7SBrhNAWuTVrsRcLmfR069lG+EhUGnkGXSC/WlPXlbXmZlJ+uw
	 ZSoatL0ylstcykaDwyVTeHfQbVKB/39Jb0S+iElyt8Yww58+kgIxKSprk/EjU1UFZfXk4
	 RVRJoTyBR/CMs4V3wqKPmDSeCBp1q4YHosPXBS1TRUFRV6v3xFjYUSaEecGcEoJZeig9K
	 OEqeOBVD+UFqYEGkdScr+fJJOhmam6vrv4HiviuhqMg1zTJy8odC7mmtDLdfGgj1qNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXaJtgKU;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556B2606A32F
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 16:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 556B2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXaJtgKU
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso5117794c88.0
        for <virtualization@lists.linux.dev>; Thu, 03 Dec 2026 08:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796314956; x=1796919756; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rSqrIgaUQuXo3fQQbkB49qFiUsv3luc4MsqREUVeq94=;
        b=sXaJtgKU0vXDSG+qnykp14e2a4qMJWlpInaDEI4t2I+xXKMKCnCWrMkJ5tkOVnsVcc
         YkBWrt849ewosMK7cAlGMmRDDsxDbtAVnioG9mvzhdaMBF4EPTlf2EHMjn0XPSYXJ9v8
         hXoh9RNmcRxuUo7S03SwTWemuKU0apEPWXfY6FTogv9KxmEjPowzsacZzU0bA89iJfME
         DSEHjFhvZAy2Fk7zkZ4YOh+hHz93jpJ1bxowegALSFIZYAHGrtxqFZv2ewRTW/gSy6pS
         ruGTywjODTkVZA3N3lgSVCbtrXAqBKr01BxjM4VXFlCzZrfa6bUqKkrsNG45NzhSknax
         bv2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314956; x=1796919756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rSqrIgaUQuXo3fQQbkB49qFiUsv3luc4MsqREUVeq94=;
        b=S2NiRl3a6/A4RJFVRiBWOOF5DdKpdsjv5m33i5PCgEgnXj5VNL8QAzpA2C7Up8nQAf
         YNpjm3jwLc80K1mcX1YUrHRBzQIfgEPiWGbCLbAPuf7pHp3rDdX8q98fkd6W42AnZv4g
         6M8arlybHXjnE/MWAfA223amO0EEaDQ1p8lQTDUPhwLr+u8Np1PDMKcVSBhSZfqG0gVs
         hoaEOL3KvjOkkMgVqRwbN5AXROzVhm1V3bOhMytbked/s7yPZXj4KmbGDe415I18ZFQK
         ry10OSnkhDeg4fcuD9KZEve1PONVBWY+zIOzDQJusADLtlFA1ogVEJnLNij0G/VmNk6s
         0UhA==
X-Forwarded-Encrypted: i=1; AL+hErHZiIfwa6Fcfe/hhI5Vh4yOoC7T/TbiJ22P3ALjIb8uDqO1105bUIX47k8kkBBhFpa2JhoaNTc4oAki/wqUkA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9AiYCaWyQqpsjS8Vi7eTOXW+Cb2nUMDZK39Xjv/ZivGLq0ALSX
	NgfBJpJiMg7pyqg6TS978SBHKeeKGmEVUrtuhpzsoVE3b6G/ppnTeode
X-Gm-Gg: AZFdTZfwv2O0cGFU033WpRQ+26U5IWCDQ+TXfQCYeQSKoCyspSdsEqgjwv8m87r2khh
	5ilaCZpbA540+bTk/in7iJq5qbFjVASV4Ii6hsuzr7mP3+Jg2CwJBEuN/wGsI0KVeHv2bn2wAS/
	BD3wCwECOrNN05OsTbjPwh5tyO4Fc3Qz/RoYWwfb1ERPMa90QyR6+qpQDEerx5Nofafu7p56YCB
	2gFzY5ZDRxChWWkOxsCt+Diy3UAw9rwhl7Apil56f8guPvO0QDLSo6j6qRuppjqMIBS4GnAlaUC
	lmTWIjZqEwUfqW79XYia8EhvIKt1NFcIfjMKr7b5U6FV0X8SwSwUKNwA/s0Q03b6Axqfyos3UX3
	I4qwCfGFhdKtLyxeync3yvdYcmvC0VaOmyoyQop79tu9HqvLF16N5maSK1suq+WaafM6jCmev5j
	SOq4Fr5Ap36UgukR9G2kWJceZY8ITvQdgOlofC931yEb/5J2RuKVPlIl4Ve6/bQiPpHzZSmA5MN
	d6lN8GSqYQnuyJId+/wEvOCOCWsmCyAYZPlZP8/0l8VuyFidybP/YaXEwQV2HqutK/lZu+7rI0z
	GA53a2TepJ/RUqckohhujHFJ/MhAwr3S1bx9Gge7
X-Received: by 2002:a05:7300:6703:b0:387:4409:ac6 with SMTP id 5a478bee46e88-38744090d28mr2693057eec.35.1796314956139;
        Thu, 03 Dec 2026 08:22:36 -0800 (PST)
Received: from fedora ([2409:4070:8e95:7706:a0da:ff07:8e64:44dc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm115614113eec.19.2026.12.03.08.22.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:22:35 -0800 (PST)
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
Subject: [PATCH v2] vhost_task: avoid hanging in vhost_task_stop() when worker is frozen
Date: Thu,  3 Dec 2026 21:51:42 +0530
Message-ID: <20261203162142.787153-1-K.Prabhakarr84@gmail.com>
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
wait_for_completion(&vtsk->exited). But, vhost_task workers run as
PF_USER_WORKER threads and call get_signal() when a signal or freeze
request is pending.

This causes an indefinite hang in the following scenarios:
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

Fix this strictly in the signal_pending() slow path by adding a single
internal state bit, VHOST_TASK_FLAGS_IN_SIGNAL, serialized under the
existing exit_mutex:

- Before entering get_signal(), vhost_task_fn() acquires exit_mutex. If
  VHOST_TASK_FLAGS_STOP is already set, it breaks out and exits via the
  normal completion path without entering get_signal(); otherwise it sets
  VHOST_TASK_FLAGS_IN_SIGNAL and releases exit_mutex.
- In vhost_task_stop(), while holding exit_mutex to set
  VHOST_TASK_FLAGS_STOP, check VHOST_TASK_FLAGS_IN_SIGNAL. If set, the
  worker is guaranteed to be inside get_signal() (not running vtsk->fn()),
  so return immediately and transfer vtsk cleanup ownership to the worker.
- When the worker later returns from get_signal() (after thaw, SIGCONT, or
  SIGKILL), it re-acquires exit_mutex. If VHOST_TASK_FLAGS_STOP is set, it
  releases vtsk->task, frees vtsk, and calls do_exit(0) directly without
  invoking vtsk->fn() or handle_sigkill(). Otherwise it clears
  VHOST_TASK_FLAGS_IN_SIGNAL and continues normally.

Because VHOST_TASK_FLAGS_IN_SIGNAL and VHOST_TASK_FLAGS_STOP are paired
under exit_mutex, exactly one side frees vtsk, and the worker can never
access vtsk->data after vhost_task_stop() returns. The !signal_pending()
hot path and non-frozen teardown remain completely unchanged.

Reported-by: syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f59eab881ec20d423ab0
Fixes: f9010dbdce91 ("fork, vhost: Use CLONE_THREAD to fix freezer/ps regression")
Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
---
Changes in v2:
- Removed per-iteration exit_mutex locking in vhost_task_fn() and
  refcount_t on struct vhost_task per Michael S. Tsirkin's feedback.
- Restricted synchronization to the signal_pending() slow path using
  VHOST_TASK_FLAGS_IN_SIGNAL under the existing exit_mutex.

Tested with the syzbot cgroup v1 reproducer, custom cgroup v2 and SIGSTOP
(SIGCONT/SIGKILL) reproducers, and a 50-iteration race loop under KASAN,
Lockdep, and KCSAN with no vhost_task warnings or leaked worker threads.

 kernel/vhost_task.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/kernel/vhost_task.c b/kernel/vhost_task.c
index 3717885a5..4fd38e092 100644
--- a/kernel/vhost_task.c
+++ b/kernel/vhost_task.c
@@ -11,6 +11,7 @@
 enum vhost_task_flags {
 	VHOST_TASK_FLAGS_STOP,
 	VHOST_TASK_FLAGS_KILLED,
+	VHOST_TASK_FLAGS_IN_SIGNAL,
 };
 
 struct vhost_task {
@@ -33,8 +34,29 @@ static int vhost_task_fn(void *data)
 
 		if (signal_pending(current)) {
 			struct ksignal ksig;
+			bool dead;
 
-			if (get_signal(&ksig))
+			mutex_lock(&vtsk->exit_mutex);
+			if (test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
+				mutex_unlock(&vtsk->exit_mutex);
+				break;
+			}
+			set_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
+			mutex_unlock(&vtsk->exit_mutex);
+
+			dead = get_signal(&ksig);
+
+			mutex_lock(&vtsk->exit_mutex);
+			if (test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
+				mutex_unlock(&vtsk->exit_mutex);
+				put_task_struct(vtsk->task);
+				kfree(vtsk);
+				do_exit(0);
+			}
+			clear_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
+			mutex_unlock(&vtsk->exit_mutex);
+
+			if (dead)
 				break;
 		}
 
@@ -88,13 +110,19 @@ EXPORT_SYMBOL_GPL(vhost_task_wake);
  */
 void vhost_task_stop(struct vhost_task *vtsk)
 {
+	bool in_signal = false;
+
 	mutex_lock(&vtsk->exit_mutex);
 	if (!test_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags)) {
 		set_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
+		in_signal = test_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
 		vhost_task_wake(vtsk);
 	}
 	mutex_unlock(&vtsk->exit_mutex);
 
+	if (in_signal)
+		return;
+
 	/*
 	 * Make sure vhost_task_fn is no longer accessing the vhost_task before
 	 * freeing it below.
-- 
2.56.1

