Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581254;
	b=knQwGutTMBsn1osYGqwF1cS/YWXkbhunPwHx2bivpYgyd0e+IjyCn6J7AWxwZQ3ueeMU
	 dLIBkLRVLOJiCDq/iD8snHMi+dANjcafcWNpdL0oENmnN1T+ySXUhgt690BwOL1/WO0c4
	 33mVW2O6szVm7pb/ycMj6g5iTyBQhP8Hu5KHgSFRRxisGU6dA9e4kfiDHR7shFJpTFpWL
	 vnEODCgzAxyD/YFX4Nsdg6U60DpNjU+JjvhwGm4rIiYI4aT0OuMiYbzj+ctD1HSevabZM
	 TBM1jX2lNTV4RyGJaDbWrWjgH4IfJHPrG1ksXWBWPiHnXZHeOg2QTudrOZIFcmDxNsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XYp1VF7oMCe2u4QmzdLW8hM2wBOaW6i3805oBV8htvE=;
	b=TWr9bcS1boDGzOF4zzrsg+bJgRpmFK77rTXbjdlXn1zt0ua8ldyVwD3t8e3nQD21QQr7
	 dH88sj05kcCmT9LFbBqCSWZUu+WViAP2y9QQ5/9uPIABaZRoxUGRyTRiOhj3wsjZf+10R
	 FaAduXlIJRVVDfsIAfFnRzZwDWKEWBHSoZ0/Xc0XsAF8A+7GDnb6gkaz7RaH+6BkCTc2A
	 gi3uIgB51X3NzL8oIcRLh+AnIiRVl3eQKSigZ77eA/54BHlCENPRbp2LmEfVPv7PRpGQ2
	 38PH/En1Nrqth9u6i6tvuKl+FrcEwkvr8RHpZfp8MM+5Dzet/J9i2/6qXRG08fIH60g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4X52l+E;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79512606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 21:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79512606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4X52l+E
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86649c37069so4535884a34.3
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 13:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798581252; x=1799186052; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XYp1VF7oMCe2u4QmzdLW8hM2wBOaW6i3805oBV8htvE=;
        b=L4X52l+EZrUqG0lawlC+D935Xa194tDIrw7iW1kdWtPjqXaCw3bzWcwVTRjzRKWdIX
         na7UOQ8Nx8IRkelbHNaUSKxvS76JgT2JmamgU4LGFa0CKE2NpVYZ2HcOPeyKCOnCUl6i
         6LXl9tOzLrK6E1S6u0LK5sQ6K2L007zjFswCfg1zZ9U/f3Dme9JcVLsKYgh8WvG3xm4K
         AHHBlTffUYPLi7kxqvkBvkKQOJBLgwuAw9ClTfDtUC84WOGrdqq84cTtl9weq7H7ulC3
         1eZr6Pgpx9QGc+IRpaFqCw0xIjmvDPxSilCceuGJdeaghQXh4vnSbwC4x37sMnvOBZJG
         Wbng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581252; x=1799186052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XYp1VF7oMCe2u4QmzdLW8hM2wBOaW6i3805oBV8htvE=;
        b=qEqM3/GeUVbynr+JxylVspOBFUXmENF46WQDy1v8vt0s/q/T5vCjJhspw/KSI59hui
         NYFmzs0S6tpvUa8ra6XiLwHWO1sefgJzkmp35EkOOm9Zja2qEH+AZjLN7cFzFKlJQdt1
         o5WUjcKiyentXpw1a/OZZOxrR57RJpc313RWa5b0QeWPxDBPX3olw+ACqo3Zx7T1cteO
         SbrnXDOhuciPK1YBbTIKjG1QNIOz8btn7uN1f40+nyhDVu+Itn9bWDBCvisfoapkgooy
         6AvjXzvkLB3bV6tJJdQZTKKgYkmTEadJkXZTmjcCZr3+92wLyOJvtY+ILvd6kfR4Z2rg
         vpbw==
X-Forwarded-Encrypted: i=1; AL+hErFleFNYvwPhSJRZCEYyfG98TX7VA0FHG5tYZcj/G4P/tu7PS5Uy5iI10HIi+MBYqH20Ma0afUfIwNFXS4aTrw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGxXtQ9g3Hzb8VZd9HSAh7AfXEGR1JTTKWepnOyUoYEaQ4yaezs
	G55aBXov10fi/hnEGEGnCrFZzVaec80p2zTdFe1nGp+Y9XnXvQ8dmD0B
X-Gm-Gg: AZFdTZfNpsbAn2OojCRvvohMU+KfN84tl2GM6T+qWgq4jB3PYkpbPMOuv9pj5yyaCsx
	58CzztqGv4SKL6UqAgOG4+Iu+ZZkxW69Q+XXa2mWsuHSt5kPy72JZvS1kd5oSXrRbClXiSrq8su
	9L/gh+fn3QZeSyzdACQ1m3rIEUUubA4RJUDIULY73QjlSjHCVLi/Ic/WPZv3W7su4LvRRKDyTAQ
	3SFuJJzwESoa6DrcTkmAEtj9PkyKWTQg6/HItqPcrwP7oNp+LQRlFnQ1gemz/RDok6wXEHM6v3/
	CC0S6+04dQfFMIdzV1GONj4ZZvWh4ne/KfzLh7VOSvxpDL6m40IWxSvxpbLUSdtw92FPcD0Gq8x
	mlJSqcRW5vnJl753yb94rjAFD7GUZzGZTYMio/+97wQk0x2ZyI53nQM1JtYVdi+bs1NrAVvVh+Y
	3LFYX9e4HN/+s24ZbEz96KRnlti+T/P5GdZRxIP91GnSLdxiei1lEPYeyrtIarFLyzTmDEDF1na
	09S1KdE+6TRA70axcJ6IPiO29N+djA+nR1+XNQLRljYHEwhlTkg9tKmiQRHOJXi919u68y0vpV7
	0Ff/cymnFRWBuRLkIs/302NTCDCqwxp4c7WvmrQjaddOrwxLoznYDnf8MtlR1WfE+KMhngCxsnq
	D+chGvkg9c/zZb0mkwPrCff3R61wldcizRq+DOJCIj+IpuGcrD2f2tlrQcuGGJcMxBTl0WQ5fyV
	bSDKBnS9P54PMVBg==
X-Received: by 2002:a05:6830:254c:b0:868:7443:f837 with SMTP id 46e09a7af769-8687443fcf3mr3000697a34.6.1798581252357;
        Tue, 29 Dec 2026 13:54:12 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm31045149a34.12.2026.12.29.13.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:54:12 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] scsi: virtio_scsi: Set up the queue locks before finding the virtqueues
Date: Tue, 29 Dec 2026 21:53:58 +0000
Message-ID: <20261229215406.334549-2-oss.patchbox@gmail.com>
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

virtscsi_init() initializes each queue's lock and records its virtqueue
only after virtio_find_vqs() returns, but the virtqueues are live inside
it. A device that sends a used notification that early (the spec forbids
it before DRIVER_OK) makes virtscsi_vq_done() take an uninitialized lock
and use a NULL virtqueue pointer. On restore, the pointer still names
the virtqueue that virtscsi_freeze() freed.

Initialize the locks once in virtscsi_probe(), before the virtqueues
exist, and let the callbacks use the virtqueue they are given.

Fixes: 139fe45abc22 ("[SCSI] virtio-scsi: split locking per vq")
Fixes: 10f34f64d3a5 ("virtio-scsi: push vq lock/unlock into virtscsi_vq_done")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run this reproduction test.

This only hardens the driver against a device that breaks the spec. It is
the same kind of change as commit e4e0c57b3ba9 ("virtio_blk: set up the
queue locks before finding the virtqueues").

Tested on 9e74372f2d5d (x86_64, KASAN, KVM) with a QEMU changed for the
test: it writes one used entry the driver never asked for and raises the
interrupt as soon as each queue is enabled.

- Entry sent at probe. Without the patch, 3/3 boots panic:
    KASAN: null-ptr-deref in range [0x0000000000000048-0x000000000000004f]
    RIP: 0010:virtqueue_disable_cb+0x1d/0x250
- Entry sent only on resume (pm_test=devices). Without the patch, 3/3:
    BUG: KASAN: slab-use-after-free in virtqueue_disable_cb+0x1fd/0x250
- With the patch, 0/3 and 0/3. The core reports "id 0 is not a head!",
  the queues stay broken, and the guest keeps running.
- Normal device with the patch: disk reads work before and after resume.

 drivers/scsi/virtio_scsi.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/virtio_scsi.c b/drivers/scsi/virtio_scsi.c
index 35731b18c519..dc0b79d8d99a 100644
--- a/drivers/scsi/virtio_scsi.c
+++ b/drivers/scsi/virtio_scsi.c
@@ -178,12 +178,12 @@ static void virtscsi_complete_cmd(struct virtio_scsi *vscsi, void *buf)
 
 static void virtscsi_vq_done(struct virtio_scsi *vscsi,
 			     struct virtio_scsi_vq *virtscsi_vq,
+			     struct virtqueue *vq,
 			     void (*fn)(struct virtio_scsi *vscsi, void *buf))
 {
 	void *buf;
 	unsigned int len;
 	unsigned long flags;
-	struct virtqueue *vq = virtscsi_vq->vq;
 
 	spin_lock_irqsave(&virtscsi_vq->vq_lock, flags);
 	do {
@@ -202,7 +202,7 @@ static void virtscsi_req_done(struct virtqueue *vq)
 	int index = vq->index - VIRTIO_SCSI_VQ_BASE;
 	struct virtio_scsi_vq *req_vq = &vscsi->req_vqs[index];
 
-	virtscsi_vq_done(vscsi, req_vq, virtscsi_complete_cmd);
+	virtscsi_vq_done(vscsi, req_vq, vq, virtscsi_complete_cmd);
 };
 
 static void virtscsi_poll_requests(struct virtio_scsi *vscsi)
@@ -212,7 +212,7 @@ static void virtscsi_poll_requests(struct virtio_scsi *vscsi)
 	num_vqs = vscsi->num_queues;
 	for (i = 0; i < num_vqs; i++)
 		virtscsi_vq_done(vscsi, &vscsi->req_vqs[i],
-				 virtscsi_complete_cmd);
+				 vscsi->req_vqs[i].vq, virtscsi_complete_cmd);
 }
 
 static void virtscsi_complete_free(struct virtio_scsi *vscsi, void *buf)
@@ -228,7 +228,7 @@ static void virtscsi_ctrl_done(struct virtqueue *vq)
 	struct Scsi_Host *sh = virtio_scsi_host(vq->vdev);
 	struct virtio_scsi *vscsi = shost_priv(sh);
 
-	virtscsi_vq_done(vscsi, &vscsi->ctrl_vq, virtscsi_complete_free);
+	virtscsi_vq_done(vscsi, &vscsi->ctrl_vq, vq, virtscsi_complete_free);
 };
 
 
@@ -427,7 +427,7 @@ static void virtscsi_event_done(struct virtqueue *vq)
 	struct Scsi_Host *sh = virtio_scsi_host(vq->vdev);
 	struct virtio_scsi *vscsi = shost_priv(sh);
 
-	virtscsi_vq_done(vscsi, &vscsi->event_vq, virtscsi_complete_event);
+	virtscsi_vq_done(vscsi, &vscsi->event_vq, vq, virtscsi_complete_event);
 };
 
 static int __virtscsi_add_cmd(struct virtqueue *vq,
@@ -828,7 +828,6 @@ static const struct scsi_host_template virtscsi_host_template = {
 static void virtscsi_init_vq(struct virtio_scsi_vq *virtscsi_vq,
 			     struct virtqueue *vq)
 {
-	spin_lock_init(&virtscsi_vq->vq_lock);
 	virtscsi_vq->vq = vq;
 }
 
@@ -941,6 +940,12 @@ static int virtscsi_probe(struct virtio_device *vdev)
 	vscsi->num_queues = num_queues;
 	vdev->priv = shost;
 
+	/* The callbacks can run as soon as virtscsi_init() enables the vqs. */
+	spin_lock_init(&vscsi->ctrl_vq.vq_lock);
+	spin_lock_init(&vscsi->event_vq.vq_lock);
+	for (int i = 0; i < num_queues; i++)
+		spin_lock_init(&vscsi->req_vqs[i].vq_lock);
+
 	err = virtscsi_init(vdev, vscsi);
 	if (err)
 		goto virtscsi_init_failed;

base-commit: 902b6b938e50b59e47d86d701f9ad36f24d57a48
-- 
2.56.1

