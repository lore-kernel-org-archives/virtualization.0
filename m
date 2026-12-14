Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231089;
	b=z7cDTI/9r7OHAxUtRxHJSQaFsHyOdcECfPXhJW/jDEnsjKtf4PU3iSDsAHJxmODDX7ZI
	 3ZM2mM1Edo/Fn/0N/PcljAywcz1vR2UylkE+L95TIrGQn5gR246APqwv3SnUWn9u4Bpo0
	 4Zo0xqQomUtIdzxYUSjqfjBmtu/McdOtMoS9He4ti7K6QsZZCM0R50JtY3P2V4OlZj3ya
	 BNO+6lhSPtwKVX3oB4kRXzaxREZYNKIjiPs//3Tn7c3MC09WXhzE/mvB6fT9qIyWdINR7
	 bB/ym/8E07C/1dDShIA34Cs/ifxKvVDCeIvsiAeOLR5nhaBY/2wMO4rSxWREmSRbE0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LfYRyVK+Ol+A6335JDvFD7CoJdKAUqWUg39t+E1iY1w=;
	b=J0Nr2tM13squClMARtMFL5izvTJR0J0RpLFcNp6XPafJbJtOYFxfp+uPqxGDPiprjgUL
	 NTEl+D+bhCGNT1FVwqEd/laPSj7qCFyA33/x+dLiZ0irS/fmEvhpjebIwus0bCNiS40eh
	 eN+2a2dYPGxnzyenVXaO7N70I69H6lwLW8UJsbXEiR2J7LPm+MiuTnGDMWNrKWTAKQoVP
	 sgxk6GmQYScI6rRCjWbjt2TNEqoWjbjXvfrXE8cwTEcF+OzExQITlcZ2M1TzIlX7GcVre
	 6rAlcA5RnXsF7LRNaQDZXy3eOxrIlK9Vvf8y/dtgfJB+KA6/EOKWHlWdE4XNNMdc7hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U/nVEXb+";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9EC606A32C
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC9EC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U/nVEXb+
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so1876991a91.3
        for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 22:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231088; x=1797835888; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LfYRyVK+Ol+A6335JDvFD7CoJdKAUqWUg39t+E1iY1w=;
        b=U/nVEXb+AmXjuyFQxEliPvuJLwtnWEHh+17F1OOIm57Okb56+l3vTMFYYPwhkdGBCu
         aD/QeU8jtMgwrBwILaqzHoJTDcox1YBO80eHK5UMUYCw2735XeuF6plCn4FOf5GGarBN
         /y+xxBbAERH+L0TyoMfnlwpZSXOrshQTigDbjhEESO2PPyrB32GuDfb2LJnXDCwmFwvY
         pcAUoyJFghP+tfRWzyzp82kZfQyl+SjBOE9ISy7nuYvACySJ2V9TKXVFvJVYF3fxVCog
         3dHVFjlQC6Okqi06+EdBaoPEnjenKAnNLgHY74XKCpFyi+KxFX4ZkqxG2IT2IZJnz0E4
         WqkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231088; x=1797835888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LfYRyVK+Ol+A6335JDvFD7CoJdKAUqWUg39t+E1iY1w=;
        b=Z4edg02cWf7GL8mY/CepO4d4kspFJT2aFTBe765dgWV6vZy9MtKGD/FJHRslRiiM7+
         msM4NID8F5ZpD0ajZ0P5ZNzOE/xUMXu/YxbvvsWDaC8VNDiXmS9Tw5ZwTntQSgbB09nj
         lwbLttKFKsiAe6O8xLe4cVnyASkl3XRd3rPBYhzn3K1/FNJyXyhFWOJrg+nx8fhXh4t3
         ohqKgQ/msAaJA0Bpwd4JDbbm6fIIvmLm86CSo+aPjBMKzdtD5aqTgEp5LQ2k3EdNeKOS
         iYao+NC4dIzkALTI8q7TdzcWvEI6Hhb1TcMdQQjeeeIZFfxaHpIkAmyDPUOBs23c6rdO
         gQJQ==
X-Forwarded-Encrypted: i=1; AL+hErE9IjBrP+/xi8XwwqxjVPhPcJGPh9sOBYh9G8W+F28TPaW/087fOjkHuzoiq6QC9EpYy/aR996/BiLRudECwQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGAU232TSULvyqmaOwNaWKVx5aZuYHA8AIaNY2TZ8xciQzTeOvw
	52gMd5JcoZ9ccpgrryeMkeTBx7ivz/J8se5hfJlDvBAMTanjCSM7nfRR
X-Gm-Gg: AZFdTZdsK1u5SXZuool8+R/nbbbiouGWitXG1KLjC0nwXJsJ9zXvSJQS861siKUjR87
	Mkfq2c/k7MRg54JgroRGQt5RtuKzzFxRSsAe1pkuvNHPemI8KurwFVSbIJP85oDY4nDIdxkDQvJ
	fOgSKxlHH+7AvawlyzOts0Qw59TXhGJt87mAOzRaCxQprEjHFBYpAGi4d8+z8065wjhi23PLBYf
	OMzZnM9muQRg8Q/uZFvnTUBOGgfJnJgFzrzirS/dKkrk+JstxuwRnAqSQMhX8KI3/Q3GTc50KeL
	Ej89l+mOpQ34YycZ+TbcqrKm9FI7vB21G6RXQD1rdVGdpho1cZPD6zE79+biuEC85UiibikG/f6
	+fW1mqeGXQA3SlbpTgAeOltzK1Ezc8qJy29YXXgzkcdRCeYoUvZhlUa1J+YCWacGgwkh/ypUrF0
	AYCKBKdLM2cJR/eXG9jfnc1bYVdQdiPtTh30dJ/Y5SMLBI0MOhAPw6exOC3c9dMUnsOzb0aR2fP
	sDMTZ1vXuNMTgFmThkJKhSx69MyBCRITGAmoGSz2ZsGiNxx+/SqNVi4XldUpGAndgTz/jJxWMYm
	iAHHhSxprKvPUvVqOXCL9x4ZFNRdd4LGRRH7x34LA5AbjjxnTw==
X-Received: by 2002:a17:90b:2d4d:b0:3b4:f92:adec with SMTP id 98e67ed59e1d1-3b8ea028b6fmr4114274a91.56.1797231087146;
        Sun, 13 Dec 2026 22:51:27 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm9146399a91.0.2026.12.13.22.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:51:26 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: serialize TMF worker flush with VHOST_FREE_WORKER
Date: Mon, 14 Dec 2026 06:50:00 +0000
Message-ID: <20261214065000.13671-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

vhost_scsi_tmf_flush_work() calls vhost_dev_flush() from system_wq
without dev->mutex. VHOST_FREE_WORKER can free a worker while the flush
uses a pointer obtained from dev->worker_xa, causing a use-after-free.

KASAN reports the stale mutex access in this path:
BUG: KASAN: slab-use-after-free in mutex_lock+0x77/0xe0
  __vhost_worker_flush
  vhost_dev_flush
  vhost_scsi_tmf_flush_work

The worker was allocated by vhost_worker_create() and freed by
vhost_worker_ioctl() before the TMF flush re-acquired worker->mutex.

Taking dev->mutex in the TMF work would deadlock with vhost_scsi_flush(),
which holds that mutex while waiting for in-flight TMFs to complete.
Use a per-device rw_semaphore instead, with readers covering TMF device
flushes and writers covering VHOST_FREE_WORKER.

Fixes: 59b701b99e2d ("vhost-scsi: Use system wq to flush dev for TMFs")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..d805e80d8b29 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -36,6 +36,7 @@
 #include <linux/virtio_scsi.h>
 #include <linux/llist.h>
 #include <linux/bitmap.h>
+#include <linux/rwsem.h>
 
 #include "vhost.h"
 
@@ -284,6 +285,12 @@ struct vhost_scsi {
 	int vs_events_nr; /* num of pending events, protected by vq->mutex */
 
 	unsigned int inline_sg_cnt;
+	/*
+	 * Serializes TMF flushes against VHOST_FREE_WORKER without taking
+	 * vs->dev.mutex (avoids deadlock with vhost_scsi_flush()).
+	 * Lock order: vs->dev.mutex -> tmf_flush_rwsem -> worker->mutex.
+	 */
+	struct rw_semaphore tmf_flush_rwsem;
 };
 
 struct vhost_scsi_tmf {
@@ -1663,12 +1670,16 @@ static void vhost_scsi_tmf_flush_work(struct work_struct *work)
 {
 	struct vhost_scsi_tmf *tmf = container_of(work, struct vhost_scsi_tmf,
 						 flush_work);
+	struct vhost_scsi *vs = tmf->vhost;
 	struct vhost_virtqueue *vq = &tmf->svq->vq;
+
 	/*
 	 * Make sure we have sent responses for other commands before we
 	 * send our response.
 	 */
+	down_read(&vs->tmf_flush_rwsem);
 	vhost_dev_flush(vq->dev);
+	up_read(&vs->tmf_flush_rwsem);
 	if (!vhost_vq_work_queue(vq, &tmf->vwork))
 		vhost_scsi_release_tmf_res(tmf);
 }
@@ -2401,6 +2412,7 @@ static int vhost_scsi_open(struct inode *inode, struct file *f)
 	if (!vqs)
 		goto err_local_vqs;
 
+	init_rwsem(&vs->tmf_flush_rwsem);
 	vhost_work_init(&vs->vs_event_work, vhost_scsi_evt_work);
 
 	vs->vs_events_nr = 0;
@@ -2513,8 +2525,14 @@ vhost_scsi_ioctl(struct file *f,
 		if (copy_from_user(&features, featurep, sizeof features))
 			return -EFAULT;
 		return vhost_scsi_set_features(vs, features);
-	case VHOST_NEW_WORKER:
 	case VHOST_FREE_WORKER:
+		mutex_lock(&vs->dev.mutex);
+		down_write(&vs->tmf_flush_rwsem);
+		r = vhost_worker_ioctl(&vs->dev, ioctl, argp);
+		up_write(&vs->tmf_flush_rwsem);
+		mutex_unlock(&vs->dev.mutex);
+		return r;
+	case VHOST_NEW_WORKER:
 	case VHOST_ATTACH_VRING_WORKER:
 	case VHOST_GET_VRING_WORKER:
 		mutex_lock(&vs->dev.mutex);
-- 
2.34.1
