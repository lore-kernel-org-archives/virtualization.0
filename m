Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528235;
	b=VR77Z2LxTqi6Jw2elfb0k8nx52LH+hNhsBp3PQMHEtWFxlkA9kfiz13dEciDVwGZH1bk
	 ueWggyNf3ywIupAZsoSSddSUsDWddStpQC66HlU0rLNvrix25KvcYr7UqH5VDGNrUrVnH
	 gAzi/nCVz7nIb2rHFjUpMjJH8r40G9dFHsNIU5E9OnWaxHxPpYKS7QlQi7TlM0CQTfir5
	 buFgLLESU4cugcbDccgiD6s9S6GLxS1p2w/DXcC0ESy4z29xI0LglKKZDyfNWdFOsEVJZ
	 l1zb3dJFJTxutGF3+WJlI4ye3mDzeNab2GUJB4pmspNTmvtuLJxblXbrlz/Wojyu3kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vHilzT5ZwyVTnmfLOzlckb7z3uZ3cL2WWYy5G5Gn6S0=;
	b=WCch7sNAdukYCpE3S9d+QNwey5srmlWoLGvVsME9S/qLzdjIEqbV2cFg2CwPuxY767uZ
	 GPARDySfXhkfcOXz1ycP3G+UZrWagJhbXvBk+si7I2i7pWtw8rtY5QQO8Z1aHBsN9b/Jm
	 8fI33wDjRZYazE2A1+n6fKEy1tlOZoowcmCvBIxAvqQPKFnl+SoBHGTvtx2ecbKhza7KC
	 Wa9E4xrLuytSZhrVLNWPW5iGdb5QChCtHFup/wvPRXTTPU+2nY19y3i7t7eMXDqMfJ3Wh
	 hXpc2MEsfmxQdSiIC4+t1dp7cZAMKAlOfvIxxPGtNiPm6E2ALXq+k2Hsbm5uZGp/oPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SiN86Vbj;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D68A606A330
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 07:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D68A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SiN86Vbj
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-48e94879f02so2260006fac.0
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 23:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528234; x=1799133034; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vHilzT5ZwyVTnmfLOzlckb7z3uZ3cL2WWYy5G5Gn6S0=;
        b=SiN86VbjYughc91X9uT7T1wJ6I8SQ5x0ce0/yx9mQWqAKqkHgCRgv/9ZyHKN04EwWe
         6xEZ0VLW1Q4gvyuB0BX+E7De6X5oFD5xcJ/Cb7T/WzjXd9TsOr/q6/cNA8Wsg9ukyDr9
         bugtQdTtjtFd6NZe2dWlFtbWO9m62DVFDnD3PlKJS5P9yK9K5E8wRtqMPKqleL87Jtbb
         x+94/bmxxbosJ4PkYZ27SB2llp+jTczwBm/XL/T87xyVVfByQpV3sgPSVv6NpiZifmtc
         FobiD0UxNbJUv/lp475ljo5NtvJ3H6OCedjBmUv1rCGFAwr1A/ksNSGCakZXfzMEPeVI
         bjKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528234; x=1799133034;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vHilzT5ZwyVTnmfLOzlckb7z3uZ3cL2WWYy5G5Gn6S0=;
        b=ZVdCQhlwBmENfx3dTvs28EilFtpSWj+bOrdLofzUALPo+eBC+xR4PCKYbWeMNaoW6F
         U7sbtKKj03eXu+o5GQBb3LRtJHOT2CKawRJhoasZrt9WyanjgonKMB6ifKfIL0/xjLdA
         czHRHZ8tjZnlCF8zF6TH9e2osjB3++43kkfUALW7Hr64img5HAZ/cfkEVySqp1Hgga7c
         yuwZSkHHVjqQdz6a4Yp5OXzJ7Vyhhp5z3qFw8DlVsv/kYgCgfEO+atOpAXYZX6J8vLkX
         WscA3IbXxp+jnftPAQTtqgfzTsOom/BpgNhVhQsQBdqRdaZdL3LGC48ou4e/AFYVpy2/
         vt/g==
X-Forwarded-Encrypted: i=1; AL+hErEZWNV2V7ugoYfgVUetkVT4lx5dJd5Amg3YMsY35i0LjooaV9PDy9+Ypx7O2o5oTvtXVvuUag1gzdGwc0qc0Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGChH/w8XHLAONUueGPqDofgYATSfRo/dnPNBPy/FtQBeAxuoQF
	TUBHsSH1VhGHkGyLDs9b2wZDs+IU1ECp58xqXjtoLv8i1YlObQm7cOOe
X-Gm-Gg: AZFdTZdIui4tZ5gPmovH3WMzX0fkM9I54g8e/HCc0qrqw5nzQhKQXiNq6F9J2flGBD4
	nL6ENekbT4wvSkjQSu/EIwPDLbx7JdLozaEifZB/WauasqDo0rsDs4bFuyaeTi5P4MQemVWVFi9
	K2PA8txFhqW6f/deQT/FPpYvedYOQGydxAGCnAJkgl2QqDW/fxTnIaTCOJPs2eG+vHTA9mISLId
	AdEqjiy5AYg2C6A6n8Had3akpJpxeVJX9XVQ3BbMZdsKQrp5HnumM5erUBv75fh8q1bTQ0lxu8z
	ugtTAsoE7uWoz1oCscNUAXI/lXpcJ9PXwcuzcvoiq7UibiJUozQLLe/q6B21uFA+5U+wntVPWjO
	wBdMJMgi2iYsD9YIr/CdAMxDmOVqtpIz2emc2cnqA2hUemSpeKvPm5DIJJoxXhIA9MnFnncMjYT
	12uu/PSGqvXgadPHrl1CxmvD6zqStopBzwucRqbkRGBffbTybKY7TaSxrxEPPUvXvKxJ42dtJ1s
	/tgWGQpB6bu5tgpcMkVWw/xJm6wcgow5KEwHXGpw5EsvaxhUegBZ+7O5KjJ9t1gkqWCJuj3J/ET
	gxqtYlnZdS+mra+p3aiA/KQBqFCjO4X3hUBVrz9uoaTbZA+r1D54L3CmW6isuQpY5E/L9Dui4z8
	eVLNd534CEB87fGZRQe+ypsQFyAl25Ub8SXmCoCmC0WjRwII0gp+BeVXnWg3BPHpLpjvwQKs1CP
	zl1a1bjaLBn+rdB1q9ZaVi7WNHJJdD9XdMgw==
X-Received: by 2002:a05:6870:718f:b0:518:5280:fbdc with SMTP id 586e51a60fabf-51a783d5b19mr19019997fac.32.1798528234340;
        Mon, 28 Dec 2026 23:10:34 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm14708535fac.8.2026.12.28.23.10.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:10:34 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	David Hildenbrand <david@kernel.org>
Cc: Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Petr Mladek <pmladek@suse.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] virtio_balloon: keep stats work stopped until the stats queue is set
Date: Tue, 29 Dec 2026 07:08:18 +0000
Message-ID: <20261229070935.3992593-2-oss.patchbox@gmail.com>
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

The stats callback can run as soon as virtio_find_vqs() enables the
queues. If a device sends a used notification that early, before
DRIVER_OK, stats_request() queues the stats work, and if the work runs
before init_vqs() sets vb->stats_vq, stats_handle_request() calls
virtqueue_get_buf() on a NULL pointer.

Ignore the callback until vb->stats_vq is set. The pointer is set
before the stats buffer is posted, so no real request is missed. On
restore it still points to the old queue, so clear it first.

Fixes: fad7b7b27b6a ("virtio_balloon: Use a workqueue instead of "vballoon" kthread")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
I used an LLM to help write and run this reproduction test.

Tested in a KVM guest on 9e74372f2d5d with KASAN. A test-only QEMU change
sends a used notification on each balloon queue as it is enabled, before
DRIVER_OK, and a test-only 100 ms sleep after virtio_find_vqs() lets the
queued work run first. Without this patch, 3 of 3 boots oops:

  KASAN: null-ptr-deref in range [0x0000000000000048-0x000000000000004f]
  Workqueue: events_freezable update_balloon_stats_func
  RIP: 0010:virtqueue_get_buf_ctx+0x2d/0x2360

With this patch, 3 of 3 boots are clean. The unpatched kernel without the
sleep did not oops in 6 boots (1 or 4 vCPUs), so the window looks narrow.

With a normal device, inflating the balloon and stats polling still work.
Polling also works after suspend/resume (pm_test=devices) and when turned
on right after the stats buffer is posted, with a test-only sleep there.

The clearing on restore matters after a kexec jump, which does not freeze
the workqueue. With the same test setup, test_kexec_jump gives a KASAN
use-after-free in 3 of 3 boots without that line, and in 0 of 3 with it.

 drivers/virtio/virtio_balloon.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index eb84ed9d93cb..9a789ebbfa2d 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -462,7 +462,8 @@ static void stats_request(struct virtqueue *vq)
 	struct virtio_balloon *vb = vq->vdev->priv;
 
 	spin_lock(&vb->stop_update_lock);
-	if (!vb->stop_update) {
+	/* Ignore a callback that comes before init_vqs() has set stats_vq. */
+	if (!vb->stop_update && READ_ONCE(vb->stats_vq)) {
 		start_wakeup_event(vb, VIRTIO_BALLOON_WAKEUP_SIGNAL_STATS);
 		queue_work(system_freezable_wq, &vb->update_balloon_stats_work);
 	}
@@ -648,6 +649,9 @@ static int init_vqs(struct virtio_balloon *vb)
 		vqs_info[VIRTIO_BALLOON_VQ_REPORTING].callback = balloon_ack;
 	}
 
+	/* On restore, stats_vq still points to the old, deleted queue. */
+	vb->stats_vq = NULL;
+
 	err = virtio_find_vqs(vb->vdev, VIRTIO_BALLOON_VQ_MAX, vqs,
 			      vqs_info, NULL);
 	if (err)
@@ -658,7 +662,7 @@ static int init_vqs(struct virtio_balloon *vb)
 	if (virtio_has_feature(vb->vdev, VIRTIO_BALLOON_F_STATS_VQ)) {
 		struct scatterlist sg;
 		unsigned int num_stats;
-		vb->stats_vq = vqs[VIRTIO_BALLOON_VQ_STATS];
+		WRITE_ONCE(vb->stats_vq, vqs[VIRTIO_BALLOON_VQ_STATS]);
 
 		/*
 		 * Prime this virtqueue with one buffer so the hypervisor can

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.56.1

