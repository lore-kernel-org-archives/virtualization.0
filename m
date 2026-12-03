Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261093;
	b=fAMLr0vobecXu9qRT4C770SY9fiKHqK6vo6obr2uhtwqDx6uKpUCSGJT6hZ0LYibwHcD
	 LIXKFQKaJH4A9vNC8zhLk6uFQFrCDHTXGgbZKdNMgXXzJ0DVZiYyqSSNleCd0GvWSLikK
	 JZplDcj6OU9QOImrUE1HmwU09btzPfs02DISLEzMJNMMlxM6PkT40re7xPRPNskeZktkR
	 lLg6sLNubp6y0aY0h+I1Y/NRfIgiWPFXoJwgSkjJXJcAVLVFiJO3M3kL5m4/LHQ9Cxsx8
	 PmTi+NjP+xy5xC9UKBEhhAsUEL8laoskylUeGNRxckM/K1tAFds4Nsm2nJ47shb6Abg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261093;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/DQGDNlp+EhW4A/TA+F5/lR0e4sktyl+f8yN0wksleg=;
	b=qU7Ku9kVYeR9HHCtgnL/4AbK5Skh+3LKGR/vEpsipzzIxCzaAx+gg7cuVahFGa0DAqcB
	 5eOYYnPp+Fhpih7jRcu062fyNAHtjvmojHrRbsakt8RtICpFQJVzLCfaQEPcx+VRx6aS8
	 PHsNkTGYFODCj+o5DKXKSvT7n5Q+fcmy4KeDPaHmEYV7erB/7o76AXXCVzbko7ICnb7hK
	 aKSZU9FXtifyW2OTPWtfFQix54AOISTug0PFMm+U3AdwhEri7Hv8dFjttMPraSzkRzS3A
	 fnetKHQ+VftHO7nEccDPicpVrOFNEX/NAqNCLa3y3dugZ4RIj3xCk4LkQcVZY+/wYTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=nmkjxEbp;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8E31606A32F
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 01:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8E31606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=nmkjxEbp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=nmkjxEbpyBaLRyK1b2Il9p34st6jVABE3/AfqAjvEyJl01iqmqJx3+aNCAJHmCEtFbNVfjMgWi61a
	 EiKtKONtzbljX+YYRu+v3T1fa7sFNO3WUPXe4/7D8l8vCMm+yN/aiu7JxGJAsKp9p8sNmf+ykeNd15
	 4U+zmSdlHDZ1RI2s=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b10c4e06cc-34525;
	Thu, 03 Dec 2026 09:24:48 +0800 (CST)
X-RM-TRANSID:2ee86b10c4e06cc-34525
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from desktop-c950f82eaac8410e-20260515094303939 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b10c4dd88d-5780c;
	Thu, 03 Dec 2026 09:24:48 +0800 (CST)
X-RM-TRANSID:2ee56b10c4dd88d-5780c
From: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
To: kraxel@redhat.com
Cc: mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com,
	xuanzhuo@linux.alibaba.com,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Subject: [PATCH] virtio_input: clear the virtqueue pointers on freeze
Date: Thu,  3 Dec 2026 09:24:45 +0800
Message-ID: <20261203012445.1202-1-zhaimingbing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

virtinput_freeze() tears down the virtqueues with del_vqs() but
leaves vi->evt and vi->sts pointing at the freed memory.  If the
resume then fails (virtio_find_vqs() in virtinput_restore() fails),
the driver stays bound and the next freeze or remove uses the freed
queues in virtqueue_detach_unused_buf() and calls del_vqs() a second
time -- on virtio-mmio that also frees the same IRQs again.

Factor the detach and del_vqs() into virtinput_del_vqs(), clear the
pointers after the queues are gone, and make it a no-op once they
are.  This mirrors the hwrng (0f7bf47f5a0c) and vsock (2a24ba1694f1)
fixes for a failed restore.

Fixes: 271c865161c5 ("Add virtio-input driver.")
Fixes: 528d92bfc093 ("virtio_input: Improve freeze handling")
Cc: stable@vger.kernel.org
Signed-off-by: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
---
 drivers/virtio/virtio_input.c | 29 +++++++++++++++++++++--------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/drivers/virtio/virtio_input.c b/drivers/virtio/virtio_input.c
index e3bd0b9616f94..9cb1cd51f77bb 100644
--- a/drivers/virtio/virtio_input.c
+++ b/drivers/virtio/virtio_input.c
@@ -344,10 +344,27 @@ static int virtinput_probe(struct virtio_device *vdev)
 	return err;
 }
 
-static void virtinput_remove(struct virtio_device *vdev)
+static void virtinput_del_vqs(struct virtio_device *vdev)
 {
 	struct virtio_input *vi = vdev->priv;
 	void *buf;
+
+	/*
+	 * After a failed restore the virtqueues are gone while the driver
+	 * stays bound, so a later freeze or remove must not touch them.
+	 */
+	if (!vi->sts)
+		return;
+
+	while ((buf = virtqueue_detach_unused_buf(vi->sts)) != NULL)
+		kfree(buf);
+	vdev->config->del_vqs(vdev);
+	vi->evt = vi->sts = NULL;
+}
+
+static void virtinput_remove(struct virtio_device *vdev)
+{
+	struct virtio_input *vi = vdev->priv;
 	unsigned long flags;
 
 	spin_lock_irqsave(&vi->lock, flags);
@@ -357,9 +374,8 @@ static void virtinput_remove(struct virtio_device *vdev)
 	/* Callbacks use vi->idev. */
 	virtio_reset_device(vdev);
 	input_unregister_device(vi->idev);
-	while ((buf = virtqueue_detach_unused_buf(vi->sts)) != NULL)
-		kfree(buf);
-	vdev->config->del_vqs(vdev);
+
+	virtinput_del_vqs(vdev);
 	kfree(vi);
 }
 
@@ -368,16 +384,13 @@ static int virtinput_freeze(struct virtio_device *vdev)
 {
 	struct virtio_input *vi = vdev->priv;
 	unsigned long flags;
-	void *buf;
 
 	spin_lock_irqsave(&vi->lock, flags);
 	vi->ready = false;
 	spin_unlock_irqrestore(&vi->lock, flags);
 
 	virtio_reset_device(vdev);
-	while ((buf = virtqueue_detach_unused_buf(vi->sts)) != NULL)
-		kfree(buf);
-	vdev->config->del_vqs(vdev);
+	virtinput_del_vqs(vdev);
 	return 0;
 }
 
-- 
2.43.0



