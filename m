Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267180;
	b=m+TaPirLW9m+FhATLG+eBHf5xypMVr5ISaTpeWnekz7Gj5VrkWrXeW9upgNO6+fGi+Lz
	 RZC56NVY/6FJ0nB9EKfvdoxjyAH+MphfiqVhzcix/FsjFTXOUEeG4hHR8XuUOWdog8P0O
	 LfcFT+dxh8UXHAt8dzKmYJ9VUCpAWT8qrMENbkULvf86+eK85vtfIoIlOdsT5PuqAxdw6
	 rMG0TJe9bBpbJu3MvGrL3iHRfvaOvGTYHzBzyVugGKJucb0uLN7tLv5K1z7My8F8LJN93
	 tkfg+6Zzvhl7084Lj+Fjm7FzHRJqXi/GBmfe+347z+sqXrBnHMVgLiCEIoisFBWSPzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MAEpDDzW+5oCxReSOPT//km11vHbqWQ7CS75eCVkjwI=;
	b=rZPr13uD5C1kNKlMLIta7A0uXIBTZZGFgeKwFmDeb+ZwvPY0DZTv6+Yhyy0ZS7lQMD/k
	 lg77GoiIr68plTlUBOyns8+UoWi6dfdmJMu+t4mK7IcJH16+w475jLXhabmxjE6QZntUJ
	 KtBbn2GjHcZDGlJ22DpS+EoXn9ajyOXuJX3ZNOjXZy9yuz34QnKh6HAeD1e+4b9LpKA9m
	 Ut2TFyHTmmqjktSxC8AOXtW9zMWMEQfqlZS1mkXCIYakCFHdT4F+pmcPHiGlD65RKpLeE
	 QqXaOFI3q942QcgB1f8l3UrJNfW0q29mQcVdtGKvxQCYODYruqR/X9UTn4/aDzt92tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNnXTQbK;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91256606A32C
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 16:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91256606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNnXTQbK
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so11172725e9.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 08:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267178; x=1797871978; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MAEpDDzW+5oCxReSOPT//km11vHbqWQ7CS75eCVkjwI=;
        b=FNnXTQbKMMzZe2lXFvQrFNZ3fHYQfKB/Rp4nYXuClhUCK6/NM9sym3usSrTYLwNESt
         wBFUk8ycRJo19b4EHeoLgHAGs9rWPdDIQQSD8sFaa75wPUuwRaUGJ+GFBLFFabALeetX
         3stmST6KdhlSrVeILWSpvr3irRifJQRXpyqd6gz3/x6GJeoTXZRtnlSZ0yl99cJI71jE
         Y9vHWoFmGvubGgjyCT9SNoKwWuwLtO3LDCBIbSVbUAsq7jQMrLx5hwYIpGhpBMb9/Djx
         rlTIuRkBljg4U7P3+INl/j/RZCokefO3LTn+YXZUZsN+a+NFag5JeG2hd5q6HS59ltLx
         gamw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267178; x=1797871978;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MAEpDDzW+5oCxReSOPT//km11vHbqWQ7CS75eCVkjwI=;
        b=ilNPfTcpF7WjT5eUZijLSRg4M+7K1oIhu4DlSIWJ2RPnQq4s9s5OIZ3b0ILPR4s2vf
         9R7lhqLcO89dDx1lR6HJpy13ykajkD1/NE9nJIv6OM3E05CmgjGfNc+Cly87uKoZKOn8
         CLtA5lFtcEaSdqc7SMu6aG9+DkNsS50zuX6/a+60iu7VmwlJIdT5MY4RJ+AQvfXyk2u7
         TE7JhQsBJ7UIFGdH9TC5q+eQWiWYaL87jR4iBqbFJs5NCoF3BpfZ1w04KKWNKZd72RXy
         KKWnB6FhPBkPN+9FNptxBtU+ALvtxCU0xiDZYDifLwhM/8Ok8CTsj2AfNhxemWk57zNx
         GK8Q==
X-Forwarded-Encrypted: i=1; AL+hErFAvRkrCBM8dUbJ22mX5qxnAyVjXFmyZ13IVuzo2/ymuBJz9z04mqT8SI0kXb14Q7BgYt07X5gW6kfVTzsNzg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/litL4ENfj/9FsvXLKPPbEnOZmpkj+hJryzPxPF5jrVYB9Fm1D
	6/avz6ORiw6gDxq8nJkt2rzM42QikgZUAqyusblyZrto3oQyQjkqUP8f
X-Gm-Gg: AZFdTZcu+Vlu0e6ewdUCnK0cl++Rso86SFWR1KwQeKjD+iwZkha4yQddDJPqwFW0Qqk
	bUda+GcFbHf2jE8P8COCJ7RSPhNB12rv4LQonBGFopfX98d9DdAeU+VIUsev0IkkosxsPfZRqXh
	q1rM/czNNuLi+JkZb2osQJMkKXoKllI3NkOAfFx/iZe56oa7t+IXoSlxPkMbUbf4BUfwZsWRj6c
	9H8dKOEI2tdCLPOmy6RWCZNSJM6dhZMctsmkR19+8c1qH3HpPmjyOO4KGHeKWjGxB9BVlXzzndY
	C29wsq3x52xsxPpDXB0V9nmtwuMG4nYnoEThPKE5YA/yFhfZibOmye9vfGzDwMxPEjG/P0aCotY
	PpGaJu8z8LzR4GbY78dXQ8VxYb5aJVaajGIOn/JMGuniMMBt1O4By9Hjm5S3BoD93nOuL+fAWLH
	mIsh1Ox1n3WG+C/cDsgTGTO2IiJRWowfPL4mI6CJT6k4X7gJB00R34H6zcU6+o/CjCUzbIOaZRc
	PGDdPRLiyhj0HfhYrUUDLFBe5pbLmuj1JiOJ97up5VVNKT1XD4tkm/BoMeEHznzl1+UKk8l/jLB
	MPcTRRDoknAfMGfRPnWsVAbWu1ZAatu26ChbZcUcxK8G+xLjJheN4jFvZmAaRIfuxpheC0WNXSe
	YQRECG7tgT+TDbXNKoBU0n3dAxnJo9y8oNkf7+w==
X-Received: by 2002:a05:600c:3f0c:b0:4bb:a602:6c8b with SMTP id 5b1f17b1804b1-4bc3689db8fmr123224285e9.14.1797267177645;
        Mon, 14 Dec 2026 08:52:57 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm10019185e9.13.2026.12.14.08.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:52:57 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/1] drm/qxl: ping the host from a delayed work while release fences are pending
Date: Mon, 14 Dec 2026 17:52:29 +0100
Message-ID: <20261214165241.150150-2-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214165241.150150-1-megia.oscar@gmail.com>
References: <20261214165241.150150-1-megia.oscar@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QXL is a paravirtual display device: the guest queues drawing commands and
waits on "release" records (dma_fences) that the host ticks when the work
is done.  The host drains the rings only while a display client is
attached; on an unattended VM it stops processing commands, the releases
are never completed and every wait on them eventually times out:

  [TTM] Buffer eviction failed

Heavy console/X output fills video memory and keeps the guest waiting on
those releases, freezing the display; at shutdown the same wait has no
timeout and hangs systemd in D state.

Since commit 5a838e5d5825 ("drm/qxl: simplify qxl_fence_wait") the only
kick the host gets is a single QXL_IO_NOTIFY_OOM issued when a waiter
first enters qxl_fence_wait(), and it is never re-issued because no
release ever completes to wake the wait queue.

Do what other dma_fence implementations do: have a fallback timer that is
started as soon as the fence is created and, when it expires, pings the
host periodically.  A per-device delayed work is armed when a release
fence is created; every time it expires with releases still outstanding it
notifies the host (QXL_IO_NOTIFY_OOM) and queues garbage collection --
with flush=false, exactly like the interrupt handler, so it cannot
deadlock against the console owner and the worker pool (CVE-2024-36944)
-- and rearms itself.  Once all releases complete, the work stops on its
own.

The work runs on a small dedicated ordered workqueue: system_wq is
deprecated for driver use in recent kernels ("work func ... enqueued on
deprecated workqueue"), and the ping must keep firing on schedule even
when the system workqueues are saturated -- a stuck console must not
starve the very mechanism that unstucks it.  If the allocation fails we
fall back to system_dfl_wq.

Also move the one-shot qxl_io_notify_oom() out of the wait_event
condition: the condition is evaluated under the release_event waitqueue
spinlock, and doing an outb there means a stalled host wedges that lock
and with it every qxl_fence_wait() waiter.  The periodic ping lives in
the delayed work; qxl_fence_wait() semantics are otherwise unchanged
(including MAX_SCHEDULE_TIMEOUT waits).

Fixes: 5a838e5d5825 ("drm/qxl: simplify qxl_fence_wait")
Cc: stable@vger.kernel.org
Signed-off-by: Óscar Megía López <megia.oscar@gmail.com>
---
 drivers/gpu/drm/qxl/qxl_drv.c     |  2 +
 drivers/gpu/drm/qxl/qxl_drv.h     |  4 ++
 drivers/gpu/drm/qxl/qxl_kms.c     |  6 +++
 drivers/gpu/drm/qxl/qxl_release.c | 61 +++++++++++++++++++++++++++++--
 4 files changed, 70 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/qxl/qxl_drv.c b/drivers/gpu/drm/qxl/qxl_drv.c
index 97df9d3d6957..f1df6ae41ea8 100644
--- a/drivers/gpu/drm/qxl/qxl_drv.c
+++ b/drivers/gpu/drm/qxl/qxl_drv.c
@@ -181,6 +181,8 @@ static int qxl_drm_freeze(struct drm_device *dev)
 	struct qxl_device *qdev = to_qxl(dev);
 	int ret;
 
+	cancel_delayed_work_sync(&qdev->fence_ping_work);
+
 	ret = drm_mode_config_helper_suspend(dev);
 	if (ret)
 		return ret;
diff --git a/drivers/gpu/drm/qxl/qxl_drv.h b/drivers/gpu/drm/qxl/qxl_drv.h
index cc02b5f10ad9..6ab46018f136 100644
--- a/drivers/gpu/drm/qxl/qxl_drv.h
+++ b/drivers/gpu/drm/qxl/qxl_drv.h
@@ -248,6 +248,9 @@ struct qxl_device {
 
 	struct work_struct gc_work;
 
+	struct delayed_work fence_ping_work;
+	struct workqueue_struct *fence_ping_wq;
+
 	struct drm_property *hotplug_mode_update_property;
 	int monitors_config_width;
 	int monitors_config_height;
@@ -405,6 +408,7 @@ struct qxl_release *qxl_release_from_id_locked(struct qxl_device *qdev,
 
 bool qxl_queue_garbage_collect(struct qxl_device *qdev, bool flush);
 int qxl_garbage_collect(struct qxl_device *qdev);
+void qxl_release_ping_init(struct qxl_device *qdev);
 
 /* debugfs */
 
diff --git a/drivers/gpu/drm/qxl/qxl_kms.c b/drivers/gpu/drm/qxl/qxl_kms.c
index 461b7ab9ad5c..a6431c4b56c9 100644
--- a/drivers/gpu/drm/qxl/qxl_kms.c
+++ b/drivers/gpu/drm/qxl/qxl_kms.c
@@ -260,6 +260,8 @@ int qxl_device_init(struct qxl_device *qdev,
 
 	INIT_WORK(&qdev->gc_work, qxl_gc_work);
 
+	qxl_release_ping_init(qdev);
+
 	return 0;
 
 release_ring_free:
@@ -289,6 +291,10 @@ void qxl_device_fini(struct qxl_device *qdev)
 	if (!qdev->gc_work.func)
 		return;
 
+	cancel_delayed_work_sync(&qdev->fence_ping_work);
+	if (qdev->fence_ping_wq)
+		destroy_workqueue(qdev->fence_ping_wq);
+
 	for (cur_idx = 0; cur_idx < 3; cur_idx++) {
 		if (!qdev->current_release_bo[cur_idx])
 			continue;
diff --git a/drivers/gpu/drm/qxl/qxl_release.c b/drivers/gpu/drm/qxl/qxl_release.c
index 06979d0e8a9f..a21f696bf87b 100644
--- a/drivers/gpu/drm/qxl/qxl_release.c
+++ b/drivers/gpu/drm/qxl/qxl_release.c
@@ -21,6 +21,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/jiffies.h>
 
 #include <drm/drm_print.h>
 
@@ -56,6 +57,51 @@ static const char *qxl_get_timeline_name(struct dma_fence *fence)
 	return "release";
 }
 
+/*
+ * The host (QEMU/SPICE) drains the QXL rings only while a display client
+ * is attached to the VM.  On an unattended VM it stops processing
+ * commands, so releases are never completed and every fence wait
+ * eventually times out with "[TTM] Buffer eviction failed".  Ping the
+ * host periodically while release fences are pending so it keeps draining
+ * the rings and completing them.
+ */
+static void qxl_release_ping_queue(struct qxl_device *qdev)
+{
+	struct workqueue_struct *wq = qdev->fence_ping_wq ?: system_dfl_wq;
+
+	mod_delayed_work(wq, &qdev->fence_ping_work,
+					msecs_to_jiffies(100));
+}
+
+static void qxl_fence_ping_work(struct work_struct *work)
+{
+	struct qxl_device *qdev = container_of(to_delayed_work(work),
+			   struct qxl_device, fence_ping_work);
+
+	if (!atomic_read(&qdev->release_count))
+		return;
+
+	/*
+	 * Kick the host so it processes the rings and completes releases,
+	 * and queue garbage collection to free them and signal the fences.
+	 *
+	 * The GC work is queued with flush=false on purpose: flushing here
+	 * could deadlock against the console owner and the worker pool
+	 * (see CVE-2024-36944).  This matches what the interrupt handler
+	 * already does.
+	 */
+	qxl_io_notify_oom(qdev);
+	qxl_queue_garbage_collect(qdev, false);
+
+	qxl_release_ping_queue(qdev);
+}
+
+void qxl_release_ping_init(struct qxl_device *qdev)
+{
+	qdev->fence_ping_wq = alloc_ordered_workqueue("qxl-fence-ping", 0);
+	INIT_DELAYED_WORK(&qdev->fence_ping_work, qxl_fence_ping_work);
+}
+
 static long qxl_fence_wait(struct dma_fence *fence, bool intr,
 			   signed long timeout)
 {
@@ -65,10 +111,17 @@ static long qxl_fence_wait(struct dma_fence *fence, bool intr,
 	qdev = container_of(fence->extern_lock, struct qxl_device,
 			    release_lock);
 
+	/*
+	 * Notify the host before waiting, outside any lock: the condition
+	 * is evaluated under the release_event waitqueue lock with
+	 * interrupts disabled, and an outb to a wedged host must not happen
+	 * there.
+	 */
+	qxl_io_notify_oom(qdev);
+
 	if (!wait_event_timeout(qdev->release_event,
-				(dma_fence_is_signaled(fence) ||
-				 (qxl_io_notify_oom(qdev), 0)),
-				timeout))
+							dma_fence_is_signaled(fence),
+							timeout))
 		return 0;
 
 	cur = jiffies;
@@ -433,6 +486,8 @@ void qxl_release_fence_buffer_objects(struct qxl_release *release)
 		       release->id | 0xf0000000, release->base.seqno);
 	trace_dma_fence_emit(&release->base);
 
+	qxl_release_ping_queue(qdev);
+
 	list_for_each_entry(entry, &release->bos, list) {
 		bo = entry->bo;
 
-- 
2.56.1

