Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443715;
	b=dOrI6dTYvtUiA8tJ3I4i/OxpvmW5xtM/0/k4Ll6aBiRDCuR/3JRxZUFdME7veZBTa6Fb
	 rAHY46jhSFHtSNYwOGcvdR3FtVXiyEShGOZ61kpH5KJ0pkS8k4r7ZTNQy9z6ts/eX8fxM
	 IQW5VURU4bP57weWaALx2fMNgetTpyWRkZNp1xkuqECyywv9Wt7ODBw4xGqfk30RKW6lo
	 YRMzrD6QZPB4NvndKHfXXB1gdRIDy8G6YyBX90U09mFGWSXk0PRfS2NMPuD6fjCE5mFQv
	 j/yX2qKPo60zYr+DBVUfuF0wMnzJoHqs20vIAPmWMtZDmfibShFLdOZy3+rhtcFzoNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=wH4HxGo4yemG57rqDwEr2R4XkO50+PrKTh6xi0WcW4o=;
	b=freGvgnX2o6W22uJoNNPjzAGq5Ff8Ph8/RoPn4Tjbp39r7YEp5ZOvR8cPw0UPXT4G/Wg
	 109hiWEmFG7jtP3gGniLe1o0srmIPxNavEobrPpEoeN+9R5hxULeYelL0gmmvGAc6PK3d
	 vkuJ/sh5VaqnnqPEhQGJ4MxPuOSq3jc0pyTLz8Ajp5x6s7sVSIQxE/PpsuHA/m1sSY+Xz
	 EqYrsYxF/rykNghMLdQsqMuJB6hrDapEX92EpUkayf2gUWz8/CKbfrEuOXNkRi7seUkWn
	 9dIPfA7k91H1N+BYFZHa1zkBHveglOynlSDytJa12T6hlfU3qNjwXqSQ2RX2dvWB95w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UcGB4VHF;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB0A606A320
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 17:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB0A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UcGB4VHF
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1a8a7930cso1457249a12.2
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 09:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797443714; x=1798048514; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wH4HxGo4yemG57rqDwEr2R4XkO50+PrKTh6xi0WcW4o=;
        b=UcGB4VHFUj4QCiwqdvvXTVSTXLBtuu6AgxFCHHjIdKz0DMRD/ybUU47wvn8CeJYaCp
         qab6KONjZKdlnkPy50YpQrnzhx53FJxpq4h0Mx0B3RrVCOGVRQlWPeDwfF1LEPX6jC8U
         HcYnQRjGp7XVEMOF4uYM+iypCciwl0/uJX3/c7DdmRLjcGEKHZtXJY43km5Qze5DnYC1
         QqQxcaNWCgIBWjfZN7ZxxQBxZ+A9qOv1/gS8AyK7C/lmbj7Jav1uhOqIp/Fue4fNDn13
         0/T6S6XpL+d6OIW0cdlSQpqr1/xiFKP5iYYeiAp+dNYNYbZLEN3cdZDPxwWHtL39npmu
         xpLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443714; x=1798048514;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wH4HxGo4yemG57rqDwEr2R4XkO50+PrKTh6xi0WcW4o=;
        b=i8ribVa07phhmwLJEk3XTZfmTeEpSB3BL/VwV8C/yeYzEgnS6QV+eowyu+8FkoVDo9
         2Tx6WOAji0vSq9SkLNC0VVf2ERW2IlWVw6KUE6BZIZDAiNjuyrvU4uIqZlBLOiBDYgNO
         SHffMlWeCjhCY1FmyuHUqiX0b4Iegr8XPJEMG//KW2QT+iHsb9qb6eJbF7D4S1PH8wg8
         mYc/7IMYBsuEQ2gZPrqQSCiKymRL/2X9l9/ghsM55l/udV9+ADgtMGyfp7f6NakKCbT8
         b9dtqTjKacuBOA21UTHfn1P9RkAMrLVT9FFRrZm5shFDT+Pw5M/bt6TQxs5c6qxFVDzu
         oOEg==
X-Gm-Message-State: AB4q+uERUFkpwbL1wIP5Rg25wF26Q8X5rPjH3aXBvzaavAVKHxx3WmfG
	YxXKmIz/K6USMTrecmVUtzcsctHsP7ZAjokqwmNUzVGxe6XUSXAl2Ngr/7vTe71SochU3tsWSKF
	hXw==
X-Received: from pgam10.prod.google.com ([2002:a05:6a02:2b4a:b0:cda:d173:c131])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:a46:b0:41d:a2ac:2773
 with SMTP id adf61e73a8af0-428310d4efdmr3596316637.66.1797443714412; Wed, 16
 Dec 2026 09:55:14 -0800 (PST)
Date: Wed, 16 Dec 2026 17:55:10 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261216175511.99239-1-elkin@google.com>
Subject: [PATCH v2] can: virtio: clear vqs[] on error and reset device in del_vq()
From: Elkin Cruz <elkin@google.com>
To: Harald Mommer <harald.mommer@oss.qualcomm.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Vincent Mailhol <mailhol@kernel.org>
Cc: virtualization@lists.linux.dev, linux-can@vger.kernel.org, 
	"Michael S. Tsirkin" <mst@redhat.com>, llvm@lists.linux.dev, irogers@google.com, 
	linux-kernel@vger.kernel.org, kuba@kernel.org, Elkin Cruz <elkin@google.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

virtio_find_vqs() makes no guarantees about the contents of the vqs[]
array when it fails: transports such as virtio_pci can leave an
ERR_PTR() or freed virtqueue pointer in priv->vqs[] on partial setup
failure.

If virtio_can_find_vqs() fails during virtio_can_restore(), the device
remains bound while priv->vqs[VIRTIO_CAN_QUEUE_TX] is non-NULL. A
subsequent virtio_can_remove() or virtio_can_freeze() calls
virtio_can_del_vq(), bypasses its `if (!vq)` guard, and passes the
ERR_PTR() or dangling virtqueue pointer to virtqueue_detach_unused_buf().

Clear priv->vqs[] when virtio_find_vqs() fails, matching the cleanup in
virtio_can_del_vq(). Also move virtio_reset_device(vdev) ahead of the
`if (!vq)` return in virtio_can_del_vq() so a subsequent unbind after
any failed restore (whether in virtio_can_find_vqs(), devm_krealloc(),
or virtio_can_open(), after virtio_device_restore_priv() sets
VIRTIO_CONFIG_S_FAILED) still resets the device before
virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)).

Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
Cc: stable@vger.kernel.org
Suggested-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Elkin Cruz <elkin@google.com>
---

Changes in v2:
- Move virtio_reset_device(vdev) ahead of the `if (!vq)` check in
  virtio_can_del_vq() so unbinding after a failed restore (find_vqs,
  devm_krealloc, or virtio_can_open) resets the device before
  virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)),
  per netdev Sashiko+Claude review.
- Rebase onto next-20261215.

v1: https://lore.kernel.org/r/20261214224801.2508494-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/net/can/virtio_can.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
index f67d0bf09681..2326b9bf4813 100644
--- a/drivers/net/can/virtio_can.c
+++ b/drivers/net/can/virtio_can.c
@@ -778,10 +778,15 @@ static int virtio_can_find_vqs(struct virtio_can_priv *priv)
 		{ "can-rx", virtio_can_rx_intr },
 		{ "can-state-ctrl", virtio_can_control_intr },
 	};
+	int err;
 
 	/* Find the queues. */
-	return virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
-			       vqs_info, NULL);
+	err = virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
+			      vqs_info, NULL);
+	if (err)
+		memset(priv->vqs, 0, sizeof(priv->vqs));
+
+	return err;
 }
 
 /* Function must not be called before virtio_can_find_vqs() has been run */
@@ -792,12 +797,12 @@ static void virtio_can_del_vq(struct virtio_device *vdev)
 	struct virtio_can_tx *can_tx_msg;
 	int q;
 
-	if (!vq)
-		return;
-
 	/* Reset the device */
 	virtio_reset_device(vdev);
 
+	if (!vq)
+		return;
+
 	/* From here we have dead silence from the device side so no locks
 	 * are needed to protect against device side events.
 	 */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

