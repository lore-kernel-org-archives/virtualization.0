Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811023;
	b=ec+5aWpzTTl1I1keaSUAG51eO+p5akj1SQFJDPTdvMUM2/0e7N4rl+h5rLZRfm8uNZ5g
	 uDKDHKYYP1tXCO1Lc6epkoDo/e7WvgOebIKx9ihgq46tA7sbPeqIl6Xk9L0Dg6CxdR7w3
	 cHY1o4ldz9I2DVnVWuhDMQQE+zH948IOtLg8QIyCYQzXWIS5h95OEM6nX09kGvQ8qV2WN
	 2QEt0rH7Fi41lcij96qqs2OhGlZdnxm642q6JbQ9MpEv14TPc4ZleMR3+/xSqEh7iWNri
	 tWoCoKk+gYJ/1ejZOG+2S0kFHGfABSKr1aOJ6bzuQvYFHz+jPcogU8QL50xaKrKvGRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=byq7RCxjDOSYetPH+QXYfPvdSAuhi9el+7xDixjVjTg=;
	b=gaVraIu0VKIZlpy9ArnVJMYGfEhlA+Oc2dIz5vCpAJcdoMP3iCTJdgBfpFXN0EGudX1A
	 BgFPzPKQ7DVzcOmeOdqqyw5JLlxUAw4+43pE1Hh5ASAce2soGlZhvL1iDGdtkupy++KRm
	 lp+UjPbgfr75qUZ4Lt6cq1xP5XeFuXI1uvGJh4MtAJp7/wmlHTFbLCFiQ68P9nQ1wbxvL
	 XTBaiMTFLa5l5oH0CZYJqW4nmYO/BLgCqJgCHDmJbAu/UaIYQT/Fhibe1J4gX02XMTZjF
	 mzrC7BmGXgiKZD+qm5y6wr7+vGM7d9WfPDrUz5YuNK0mzsa/++jJX3OjrU4L+dmEdEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Va+3Eo70;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF82606A684
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 13:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF82606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Va+3Eo70
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso62456065e9.3
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 05:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811021; x=1799415821; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byq7RCxjDOSYetPH+QXYfPvdSAuhi9el+7xDixjVjTg=;
        b=Va+3Eo70ey/flgtjyio5Ha+1WVabMNB3Bj2y82F79MQmNjgI025yLb48DFiPY6kLo+
         MjUWL4rbcYGmOM9YD8+6s0XRj+c2f7hAf1xaRS2D/l1UXsqvQGxIKGC/5HIJuST9voNT
         ON89gJM8LwDv3rUEldKSWS1RvQiboZ8AiHWqhyZj4l5WXJplyR5MQ2E7pYXzL8ktzVBw
         /960TD5632pg/Qqg+kwAc8GgDGnSoG59bATP2PeKR++TXnkUlAx8fnJXHzDzegleJGYi
         6nI3RF3Qm1agZR8mT07SIFwKGhOeSCWfqHYPjKWImRynU+xRwZlDUxB9M2WsKODqb1qV
         tKgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811021; x=1799415821;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=byq7RCxjDOSYetPH+QXYfPvdSAuhi9el+7xDixjVjTg=;
        b=SFplfsrQR9sCOk2RqNTCAfXRA8r6aLtE+0GSCKSegB08fcs0jJg57l8bLePbJWCCpf
         BK5rG6t1wAYz+iGvzmZTvEB+IO7fi3BirivwdPApVxL2gKkwSNQXnMvGY4hs4y2w0Fbs
         04X+2jsX/WShYn7dnBkjRht9Gbk+ddVi6JOvawa9Twb/OqYTimyS3B2/AcP39Gx8xydr
         NZDojGutZmW1zOdfJHcbQaHBl1eLU7chz8mmKQVYZM+8kAMhbejD66P9Jr6x6DYC0ipK
         FOKq0rQQBLcHt3MTZFjZ5kuiEZRHvGuisKPZy3C/LS7WBhw9ejPjRKtxuI8gr2w1Jsld
         PFEA==
X-Forwarded-Encrypted: i=1; AL+hErHJqHfhesTCb7m3amIGS4d+v1X592+yDwDu4wqN0hh5E+sZirB1ukJHZfcty6WjII3nCp2aO8kr8UgtE4E/UA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGwwZc3eMqcLFsOD+2Dj1HLk2rwyrS/n8ea256xFj7JseSOzJ5g
	iIFivfcd0jMEvjM49aO75bY8qVbLlnsWSk9df08IiTivDyqmzdvxU7si
X-Gm-Gg: AZFdTZesL/iTG1U2GX2JtRQayA6FHe/jF0La+NUtj4+xRWfYT2d07A+PuHCQ1KROREJ
	1ZEeQJRtjCOu7KAAbIwBidIMfoBAs4C9QPKcb2j1AoaFToegqwceYxqz1gGg4HUeCqekE6OiBP8
	n8SUUfaTcttZiSVjp5gH/f6JThM21qPBaqiSit25+mRqXy3Oqld9P+PxK2iKit0yN5sgznLGKSQ
	k4osZg9EO/eFyP/kGQI1YY7eN3HmmUZIFha80rxqqCRmgL9eqtJONuyo9hcF4X1UOMuyVPCVZ70
	VkEQG+uf4f4DXJy9+9HmEyVi13h6kFV4QBIP/A0LsU5oKKxYEt1MI2fEOopV8tQDcxM9fb/Gpqa
	G8pakkkzsbs/Im2FV08yVGWAj5iGZXctDa6z3ZUCarJNVn1iIE8zAKNaBVyLI+X/IS26bh1yAfS
	DtB0B+4wyU7iNQMBGwFNZOv/Zv9VqGNolImkTFuw4KCNfkJMDD9EGtQ+mxgs+dGACVenezxlcON
	0mHNPsZyy1SVXj6DyiYB3Z6nUMBBvppTqHHH1Jqghb4JgZrl8GnXCG6+DH3zQLuJ0wmZgQu7/d5
	jSmU/DVDfmCZTratnr0I7Cx7l9nAKTThGffoCCYGl3H+gmbsiAo6WHgdtdLxQx4/23cbYUY=
X-Received: by 2002:a05:600c:468a:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bdcf8b771cmr556578925e9.8.1798811021282;
        Fri, 01 Jan 2027 05:43:41 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm363967425e9.14.2027.01.01.05.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:43:40 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: stable@vger.kernel.org,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH v4] vhost_net: do not busy poll a virtqueue without a backend
Date: Fri,  1 Jan 2027 16:41:20 +0300
Message-ID: <20270101134249.523945-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

vhost_net_busy_poll() disables and enables notifications on the paired
virtqueue without checking that its ring can be used. When polling from
the RX path it also reads the avail ring of the TX virtqueue.

The ring addresses are only validated when a backend is set, so vhost can
access a ring that is not in use or was never validated. A backend alone
is not enough either: VHOST_SET_FEATURES can clear the ring addresses when
VIRTIO_F_ACCESS_PLATFORM changes, and with an IOTLB the metadata has to be
prefetched first, as handle_rx() and handle_tx() do for their own ring.

This corrupts guest memory in a normal setup: with poll-us set,
"ethtool -G eth0 rx N" in the guest is enough to trigger it, as reproduced
by Jiaming Fan on an unpatched host.

Leave the paired virtqueue alone in these cases and keep polling the
active one.

Found by Sashiko. Tested in QEMU, 30 runs each:

- backend on one queue only, both directions: used->flags of the idle ring
  is overwritten in all runs without this patch and in none with it
- both backends set, ring addresses of the RX queue cleared by enabling
  VIRTIO_F_ACCESS_PLATFORM: GIOVA 0 is overwritten in all runs without
  this patch and in none with it

Busy polling of the active queue still works in all cases.

Fixes: 030881372460 ("vhost_net: basic polling support")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v4:
- No code change. Add Cc: stable and the "ethtool -G" case
Changes in v3:
- Also check vq_meta_prefetch() on the paired virtqueue, and do not read
  its avail ring in either direction if it is not usable (Sashiko)
Changes in v2:
- Keep polling the active virtqueue, v1 returned early (Jiaming Fan,
  Sashiko)
v3: https://lore.kernel.org/netdev/20261231093431.296805-1-omermetekaya0@gmail.com/
v2: https://lore.kernel.org/netdev/20261229174537.576145-1-omermetekaya0@gmail.com/
v1: https://lore.kernel.org/netdev/20261228140258.290752-1-omermetekaya0@gmail.com/

 drivers/vhost/net.c |   18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 2adfe3678f..cc92391525 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -558,6 +558,7 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	unsigned long endtime;
 	struct socket *sock;
 	struct vhost_virtqueue *vq = poll_rx ? tvq : rvq;
+	bool ring_ok;
 
 	/* Try to hold the vq mutex of the paired virtqueue. We can't
 	 * use mutex_lock() here since we could not guarantee a
@@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	if (!mutex_trylock(&vq->mutex))
 		return;
 
-	vhost_disable_notify(&net->dev, vq);
+	/* The paired ring may have no backend, or its addresses may have been
+	 * invalidated. Only poll the active virtqueue then.
+	 */
+	ring_ok = vhost_vq_get_backend(vq) && vq_meta_prefetch(vq);
+	if (ring_ok)
+		vhost_disable_notify(&net->dev, vq);
 	sock = vhost_vq_get_backend(rvq);
 
 	busyloop_timeout = poll_rx ? rvq->busyloop_timeout:
@@ -581,9 +587,10 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 			break;
 		}
 
-		if ((sock_has_rx_data(sock) &&
+		if (((poll_rx || ring_ok) && sock_has_rx_data(sock) &&
 		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
-		    !vhost_vq_avail_empty(&net->dev, tvq))
+		    ((!poll_rx || ring_ok) &&
+		     !vhost_vq_avail_empty(&net->dev, tvq)))
 			break;
 
 		cpu_relax();
@@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 
 	migrate_enable();
 
+	if (!ring_ok)
+		goto out;
+
 	if (poll_rx || sock_has_rx_data(sock))
 		vhost_net_busy_poll_try_queue(net, vq);
 	else if (!poll_rx) /* On tx here, sock has no rx data. */
 		vhost_enable_notify(&net->dev, rvq);
-
+out:
 	mutex_unlock(&vq->mutex);
 }
 
-- 
2.43.0
