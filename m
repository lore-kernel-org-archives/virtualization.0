Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530137;
	b=aWhM3RGU1yORZyz+qAXFzo4OmPmPw0kEcuFPSbsIeAG46W5XAXsnY4SmFAlzcpi8nl3j
	 4y8N5Fb4fR2uIX0LamsbE6Pm1LsO23TosNnkxaivnTjfUQS5LjQZQVTZYGjCuQj7rAvdH
	 ow9dAzP8oERvJju1J+gRgmuTf+wAagIgRFKgRISruiPklU6qhe5GDxyvcEJ1+8f8f7UXH
	 d4doTP6J9mt12jGXWoA9v+G9kufte1XDmyrRlt1yR5HkxS0Uf4tFPmW13tanFWKsUfBpr
	 KpX/kC0e1ki5daneNcYfwHGdc7Cf853X5XAAeTJwtsRiQ8v1j307++vO+HMIjTqYvOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=58mhU4TFPcre3TP+gL7xO0zZvwmceZVIa5rh1nYLg6k=;
	b=upvDHw3eoVil93zKEeM6bb1J5r6gjLHG7vUR8TcyuPNm5fyj5Q2uSu5NPWkdiIneJyW1
	 DTh2KOJCygvoa5HH3ReM2dGL/MDKD8hMRDUZTP58OGNSSULnP/lud4FNdlbvyHe8CrR2L
	 1f+8iKdaDSPmWpxUbNSoF4l7lGalo3xUEu6mXIV/HdKH1kYajQLxlMncg9WS87LcFLai6
	 fG/gJ5JhU0V54F4FbnAB3Se6GZYBf0rPNAccTeh5SOPicpevy7q25Hs7AwwElu/+5oa4B
	 KMui84jaWOAVYBQ9Xh7oGOOTDzhqOpD27ZUzZXbjcl6haIMKlj5aSl1lq+axEfTPLVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=llTFg2Nz;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3960606A330
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 07:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3960606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=llTFg2Nz
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc751eddf25so4348358a12.3
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 23:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798530136; x=1799134936; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=58mhU4TFPcre3TP+gL7xO0zZvwmceZVIa5rh1nYLg6k=;
        b=llTFg2NzukjuufqsnDvYmOKBlkKsNoCoXeQsq2nXjwzTDJF6atJivIypn57SSnfZ0S
         0f088l0r0X8K6ZEKwT2jqVjtI0wKF2B7LxgkJ7qjzT7YNZsFO5KoIPMHhE+wGHYa3erq
         OWjoKy8OSkq3i4yRcPZ88kS0cTTul5bPKGDpEhJj86U+oe2wjt8AkUByK6Ww0dBFUlKo
         DZ7EnpUgUvyQHhM/3FGL5pWq1I95KwPFOgp5TNQY+29sJErVuTbmYdm8DxvPnf+8lhzo
         +DjsMm7bswUSsYEM2yunsiV84mLjKRpCvwyXCXCS2FLmR3PAmSWHfE/HzKcFCh0eghrJ
         Nn1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798530136; x=1799134936;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58mhU4TFPcre3TP+gL7xO0zZvwmceZVIa5rh1nYLg6k=;
        b=qanNfJ0v4+CMz0tNyiNvAbpvqOPanzCDsdlv8y1974JW4pW73lTZ5pVys8KlhMo7ul
         OVu/D+xaflOMaucU26hMdTiz1SbvQ/9TnE/6AGCz9B2dNt3aOhh47MhmfhX0yfIPxgSF
         HMTE+6K8PlMTVsoDaB34vf+AVysGkbVR052/skYZsQhEz+YsanhiVcx6t3kxUMQQAtXe
         4NB3ToS7TL8PTDg4EOyfS6zMleScZVTLKrqjZzvnD9eraWAm1h8MmkNLL53EKxEuei6q
         otBJgOZZjIFh2kUx3mPIoVu7rq+yx01V+iMdtD8OBbMQ5ySE/GWVl1SUX/PyE+uoI3cc
         lfkQ==
X-Forwarded-Encrypted: i=1; AL+hErFJeBqVu3FcuzD6iu5HMdqw5hJSxZ+0CreyRfzcGbzN2wdcSzho26LYrh5/h4Bd55JJrAXeURv2jnlTy35iQg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFct2+A82YAXHP1Iri/fBXOSnaU2Hp9qcc/9qdPcOYRt9yzADoB
	7TkZ3EeYTOP6gXSdeFq7NqHAcPsBohFBfsnN3d9QfdxvMtTfdp5mAB/0
X-Gm-Gg: AZFdTZdoDdPuXUHADOBDgRf9jqZr5QR/hk2tNa0/qc9SoN7aNA8Hz/mylO6Np+Aj/aH
	zGEuAPq8FPUvdBwa6UkB4p4GC53p+SJbp3dNkHx1U/qff/z4jWuZk4XoJTQTn6i4uR133t6+ZC6
	eIzIONpizLyl+uF7PQM8s4I34nfPaY6D86hNrlG5pOZTi3+mDkl8ZJPS2dVspGRIrha5zLLpqq3
	5FwzqeEk9hWDwa7v6vf5/vQcScfnu+7kLwVvvoLOlcFp83Y7/gnan5wGLHrCfWX8J1AdUoo7+f7
	PXxUOhgfOCI2V7Tj+TAhqFJalYgUBQIZTfBwO5AjC4YzIpZz11O0okU4G+jq4KFlQRHn8ZwpVkp
	112LrxZnKGGT/1JDQd30JP6pL+v94cMX0JkNMr+OxZEgDxRdVOfeAdvFpw0FkNHGsiznhEZ+qEX
	A+d4UKS7vMXvIQeqMag99Bo23ethRJFJejZ7AcfDe7FSF0GeBwlepA50TGtL0qS4jdTUC2DhlAf
	sto6cj4XsERKRAQrrUFjAzkHaxjX5I2jAGEmbC+TuEPKrAfpBP6u53/bY9tQweDjH6KhTzzPXNG
	BreGrqyC2a2UR4ciRadFFeC4omHZzbyz6ZndIsRa/NoRZJh0Q95pe5jKK5QNupY3awGYbzeF831
	fkOVBH0WopoFj
X-Received: by 2002:a17:90b:1847:b0:3bb:6577:5ab with SMTP id 98e67ed59e1d1-3bbbb438d7dmr17386528a91.20.1798530136080;
        Mon, 28 Dec 2026 23:42:16 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm2616579a91.7.2026.12.28.23.42.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:42:15 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: mkp@kernel.org,
	James.Bottomley@HansenPartnership.com
Cc: mst@redhat.com,
	jasowangio@gmail.com,
	pbonzini@redhat.com,
	stefanha@redhat.com,
	eperezma@redhat.com,
	virtualization@lists.linux.dev,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] scsi: virtio_scsi: don't use freed virtqueues after a failed resume
Date: Tue, 29 Dec 2026 13:12:08 +0530
Message-ID: <20261229074208.2849560-1-wahidzk0091@gmail.com>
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

virtscsi_freeze() deletes the virtqueues but keeps the pointers to them,
and virtscsi_restore() replaces the pointers only when it succeeds. If it
fails, or if the virtio core fails the resume before calling it, the
driver stays bound and the SCSI host stays registered, so the next command
is queued on a freed virtqueue. A read from the disk does that, and so
does unbinding the driver, through sd_shutdown():

  BUG: KASAN: slab-use-after-free in virtqueue_add_sgs+0x2b9/0x2e0
  Call Trace:
   virtqueue_add_sgs+0x2b9/0x2e0
   __virtscsi_add_cmd+0x521/0x740
   virtscsi_add_cmd+0x6b/0x170
   virtscsi_queuecommand+0x44e/0x600
   scsi_queue_rq+0x1e30/0x3110
   ...
   sd_sync_cache+0x2e6/0x5a0
   sd_shutdown+0x1c5/0x4b0
   sd_remove+0x18b/0x290

Clear the pointers when the virtqueues are deleted. A command queued after
that gets -EIO and completes with DID_BAD_TARGET, as it does today on a
broken virtqueue. Also skip del_vqs() when there are no virtqueues, so
that removing the device after a failed resume doesn't delete them again.

Reproduced with KASAN in QEMU without fault injection: hibernate with
num_queues=4 and resume on a device with num_queues=1. virtio_find_vqs()
fails in the image kernel, and the next O_DIRECT read of a file by an
unprivileged user reports the use after free. With more reports enabled it
also shows writes to the freed virtqueue. A suspend with pm_test=devices
and a forced failure of virtscsi_restore() or virtio_features_ok() gives
the same report.

With this patch those reads fail with -EIO, unbinding the driver completes
and there are no reports. Reads still work after a successful resume.

Fixes: 4fe74b1cb051 ("[SCSI] virtio-scsi: SCSI driver for QEMU based virtual machines")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/scsi/virtio_scsi.c | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/virtio_scsi.c b/drivers/scsi/virtio_scsi.c
index 35731b18c51..cdbdaa916bc 100644
--- a/drivers/scsi/virtio_scsi.c
+++ b/drivers/scsi/virtio_scsi.c
@@ -243,6 +243,12 @@ static int virtscsi_kick_event(struct virtio_scsi *vscsi,
 
 	spin_lock_irqsave(&vscsi->event_vq.vq_lock, flags);
 
+	/* The virtqueues are gone if a resume failed. */
+	if (!vscsi->event_vq.vq) {
+		spin_unlock_irqrestore(&vscsi->event_vq.vq_lock, flags);
+		return -EIO;
+	}
+
 	err = virtqueue_add_inbuf_cache_clean(vscsi->event_vq.vq, &sg, 1, event_node,
 					      GFP_ATOMIC);
 	if (!err)
@@ -481,7 +487,7 @@ static void virtscsi_kick_vq(struct virtio_scsi_vq *vq)
 	unsigned long flags;
 
 	spin_lock_irqsave(&vq->vq_lock, flags);
-	needs_kick = virtqueue_kick_prepare(vq->vq);
+	needs_kick = vq->vq && virtqueue_kick_prepare(vq->vq);
 	spin_unlock_irqrestore(&vq->vq_lock, flags);
 
 	if (needs_kick)
@@ -506,7 +512,8 @@ static int virtscsi_add_cmd(struct virtio_scsi_vq *vq,
 	bool needs_kick = false;
 
 	spin_lock_irqsave(&vq->vq_lock, flags);
-	err = __virtscsi_add_cmd(vq->vq, cmd, req_size, resp_size);
+	/* Fail like a broken virtqueue if a resume failed. */
+	err = vq->vq ? __virtscsi_add_cmd(vq->vq, cmd, req_size, resp_size) : -EIO;
 	if (!err && kick)
 		needs_kick = virtqueue_kick_prepare(vq->vq);
 
@@ -765,7 +772,8 @@ static int virtscsi_mq_poll(struct Scsi_Host *shost, unsigned int queue_num)
 
 	spin_lock_irqsave(&virtscsi_vq->vq_lock, flags);
 
-	while ((buf = virtqueue_get_buf(virtscsi_vq->vq, &len)) != NULL) {
+	while (virtscsi_vq->vq &&
+	       (buf = virtqueue_get_buf(virtscsi_vq->vq, &len)) != NULL) {
 		virtscsi_complete_cmd(vscsi, buf);
 		found++;
 	}
@@ -834,9 +842,23 @@ static void virtscsi_init_vq(struct virtio_scsi_vq *virtscsi_vq,
 
 static void virtscsi_remove_vqs(struct virtio_device *vdev)
 {
+	struct Scsi_Host *shost = virtio_scsi_host(vdev);
+	struct virtio_scsi *vscsi = shost_priv(shost);
+	int i;
+
 	/* Stop all the virtqueues. */
 	virtio_reset_device(vdev);
+
+	/* None are left if this follows a failed resume. */
+	if (!vscsi->ctrl_vq.vq)
+		return;
+
 	vdev->config->del_vqs(vdev);
+
+	vscsi->ctrl_vq.vq = NULL;
+	vscsi->event_vq.vq = NULL;
+	for (i = 0; i < vscsi->num_queues; i++)
+		vscsi->req_vqs[i].vq = NULL;
 }
 
 static int virtscsi_init(struct virtio_device *vdev,
-- 
2.56.1

