Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288534;
	b=dY5c5jnbQtDSunqqHkt0OlysBjpvrneTfqCxxSK3PNrTRPABFRt8ohcj3jdzrDA8UJVw
	 9CjUAN+ydoJTUCArMsHEjLG5LqTRx7GaqwavuJzSmoHgOKpD44CKuzGT6YSvs8D4OuPa6
	 H3HQmGjRIi7aazzqQe/K6uYSSo1aIrqSkmnUoLoFK0EMQcelfZvqjIel7s/zKx55yebmB
	 6Nrs8sPocA0XtWZHm+/IsYi7kwuH7gDC3uq8h0ubc4e7ISLxJdx9mjFimAH0z4T7+anKl
	 jfQBHaX1wqdn8N+kiIpRfqwlwTh+D7CqejU3TSXSTJN8jLBRIrHxzAda3hAP4Bflzzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=twp+AGFOb6zCCDqcHj2xT4IbV28GBNc33PQlRo2JS3Q=;
	b=cIZUZlCPMHrtQ3RUGjYJDMnPW81SLgmSFNIl8pkcdtj6EXug168XMsvEw/3WKTmWYnDL
	 3BMApj1E6HgtnSzVbVu0mpYa5B9WaEjaIR3EDB2Hm3U66/ZIrr5gm4+BZS18602cCVxm4
	 D4FfDF1scBfqXzcrTDe9TB9aA5TKb6aNizSQdgUuz/BSh8094Zfd3vmyVZVpt7fgiuiq+
	 tS8W5710ERi9RoU/oKSgXUYzJ66NoR7qzbSUAGKj5YEdBXWvxD+ME5nQ2ybVxxV26pldb
	 Y7orgaUSKI+7hgEhaNtT1Ig68gpCTOEu1kiSIPyL5x4/aPX2y7dGUqSBhUWTv454g7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Igmn/VJO";
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B958606A324
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 22:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B958606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Igmn/VJO
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57fbeb95fe9so138195b6e.3
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 14:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288532; x=1797893332; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=twp+AGFOb6zCCDqcHj2xT4IbV28GBNc33PQlRo2JS3Q=;
        b=Igmn/VJObmZcqHQ/vZe0ONnEG3EU24LHR/7FYfx7s3CEuWrTabu0+wQ8iTWxg01f3n
         hW3OSygEJO5Ri/CfKpbowek/NURm2ljO0OILJ+OyXAsaClfdODRZRryg3noJNsIcf5T/
         U8GJnk3TU79iqzCZpp7FlRGCOmcbT5/tp78SbXkSTtlo6k+ZVB3yIhPf1pBDpb/lJj89
         u4LdZWqsR+x7GAnAF+A5GSUS3/zYK8WBpxMk5FT74avbUnWbOGzDEiOItdzvmKRnXZK/
         /3/0ipDKWQoiPLREIGCuXIOShfJjzHkIwMxFxkjTSwZ0E5Izk+ynbc5GdmguZM6B2RXA
         TCzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288532; x=1797893332;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=twp+AGFOb6zCCDqcHj2xT4IbV28GBNc33PQlRo2JS3Q=;
        b=ZkLnXCfe30Ge+1MgNo0yXwhraN1PAoHDHqKRB7qJLy2kCwsGhRdu2qcQNyeP4H2X9f
         XJdQhtqYZGRoilapxS/R2zfVddZJTLeXlYecUOdo6Jt+NMFRWsR7L+WKcnMlM2Wi4XuS
         NX7m/4hEsoMtPQY1fvOqDvGpigDUVcDlUKmk0/AgyFrH+cCBOBJcJCRpFNIvC3MAwugv
         KmRlT0z84SUVfYfQSaZ9jOsrC+kLlUu+mLtrbdLlZPwq/RTSlaH6cQcrFhuYPz2MJygb
         8MnGMjbCMDPaQgR6UUOzkCeb7GSAIJ+8De0HXKxjQQgDZxblKJOtaUDp6Y1f9QER4oz5
         5Vkg==
X-Gm-Message-State: APuU4Z/gYuNOEidxbVjcfhW0pnwZQuKcxmMOEPk0OSdVXYLJN1uhbh+a
	EB0xuIAF0Wp/bUIyUi2wAK9P6b5OXtyx2P2BuV+hkXJCoo8pCMf6RAMLxpzNXj7HgVeM/BGewzb
	BVA==
X-Received: from oihw11.prod.google.com ([2002:a05:6808:90b:b0:534:8e05:a76e])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:2227:b0:4e9:7d56:846f
 with SMTP id 5614622812f47-57fedd406f8mr9238584b6e.41.1797288532246; Mon, 14
 Dec 2026 14:48:52 -0800 (PST)
Date: Mon, 14 Dec 2026 22:48:01 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214224801.2508494-1-elkin@google.com>
Subject: [PATCH] can: virtio: clear vqs[] on error in virtio_can_find_vqs()
From: Elkin Cruz <elkin@google.com>
To: Harald Mommer <harald.mommer@oss.qualcomm.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Vincent Mailhol <mailhol@kernel.org>
Cc: virtualization@lists.linux.dev, linux-can@vger.kernel.org, 
	"Michael S. Tsirkin" <mst@redhat.com>, llvm@lists.linux.dev, irogers@google.com, 
	linux-kernel@vger.kernel.org, Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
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
virtio_can_del_vq().

Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
Cc: stable@vger.kernel.org
Suggested-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/net/can/virtio_can.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
index f67d0bf09681..bcfa53ef0c02 100644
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
-- 
2.56.1.987.g2ec0ab4260-goog

