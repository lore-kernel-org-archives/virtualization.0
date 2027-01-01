Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832825;
	b=DoOXhdO3Y4rGvyLurmX3mWkukzVNJGFtAhLaOzWMPze8/3nx3HZM5lNnafx4mVa+XJz4
	 TxEH2ZUdpQu0X417zQOlUs1VtT9u1wNYohnEojnNrthK4R5ubeqDnJOuZECVYcvUI3YE2
	 JKMrUlVGuie79EmLo9Je3RLP/qZVJB3p8HP1KOLuk9s13fsiI8ZA3SSyTVcgHJVGX58NG
	 bCaXYptDhxCfhQ9VWkVemKXjSF9p/g83ut/Cl9FBk+uZvPY/iCcL+KTIdU9sWwazKjnxJ
	 jKRvs3IxSCJljYjKGmroWrkYAl8EYTsIN1bpZzVj0EFDT3plzjSp+d/CVsPu3kAskoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IQuLsTG8euIGosAkFLZ8/Ll12LW9b5sdY/y51AAxu8A=;
	b=4TCQOofRgzRIqtdCcy49bNCgC1Xd4lkOKBKTRPxC7tQefdNDvNH9LDKkNGUn9whXjQQ9
	 jJc8c1FjXyc2+GlUlX5Z8r5fUgmCy4in+/A2WSS6PWPXvDR3mxuVUGUj/l6a6ylH0pj94
	 u7oDh6HYNwKavC809ld2P8tAuJQq8tMRjRwyW6fh8SfLAj5ymob4+FdGc3NVcJyJTXUg4
	 rFT+A6jNAB7p4Q74v6dVOQsO1vjoIX+ra5R2PQ3vnJJ/z5CW7U3v0R5CI6rc/mwYjjsyH
	 13ezZ3bLgHs9pNzG97/xdfBNlb8eaItKm0jUUpWVPHmfjtJNci7Vf/roU+dcOAtte/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuKYN2wN;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED21606A6A0
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 19:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ED21606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuKYN2wN
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c5d07c20a7so5406804e87.1
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 11:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832822; x=1799437622; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQuLsTG8euIGosAkFLZ8/Ll12LW9b5sdY/y51AAxu8A=;
        b=MuKYN2wNhFX/CNNsOLNyID56C3G3h8MnvhX4gLF3t+1zEfB0IvjjJRMow0HSJTMIcN
         ealFCXNBgvzA0caEfd0PxJucJH3/jc/JzlwFe3ATeW1oHzQvzOlwTvA2U1O0fsyl4wvD
         gqcBCpRYUHTOh7mT3FI/yr+oOjPFkmc9ssPPh9BOF2PZDm4RNAmGaS3BM1pTTwZjyI1j
         9FdKL77GybawCZ081z7/TDYe3aUsi+H65tDaCGEBC9QD46fcwTLJ4cB6/l1dL877ePor
         x4NFL8r9WEVykQLnbDQ/mTWZG1R3m1j6tw1oZYHMPHFprS43c8FA7yOQIHxpqcUskn82
         buhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832822; x=1799437622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IQuLsTG8euIGosAkFLZ8/Ll12LW9b5sdY/y51AAxu8A=;
        b=yTpBOr1QPeVzeh5AXZmuyyWL/0oXFD7gf3lynE2B3YV+IbIbtZ6+Tdo7sgeAezMGuy
         ZrbZKGk5EGbRXQH0+uxcJfbpyrZbZq60dp+0RFqaRj/JAywpmB1dVucPZ12HAlUkxfPw
         HZ4otB3fP0ZcU/q77DGKVS2SF2i0XvYDmzdXNXJWvgZbbQqDFosj47lQj20PKVLFvLmj
         4LH+sk9QyczmVM7sfiiyy8+xJN4jeoNz/mOAq2aVSL4tMGZGzxrVbKZS1H/O+1gkJ754
         yG61eVRr8cvEyhWDblcsGx+hkQfuPl9zr98vS0E0rYzTXRd8Gg/msPF365DJwooxqH/w
         kCJA==
X-Forwarded-Encrypted: i=1; AL+hErH+mt1bm98wJ/SYZ5M0sjvetO+z24j6jeQbZYNhrqJsQSaTRzDa26UuWF3VLsNwkq5cg8X69fQJbVH5O4TDNQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGaHn3xUGBt7nFvGaheW66NRZXt7HhYO9v66lAlrlNX8oi7Su6F
	lwONWnUjmXd/GFCzW8Fuh50pcJvcNPH7DcHSe2q/ZbDfMNXrgxPkHpg59DHKKMDd
X-Gm-Gg: AZFdTZdujV2V7w2fjv9R3e2bjJswzsB1nClm0HByu7dX74Rtj3WTviAfOysbi3d8mER
	ZBEn5ekS7SJppUggieq2luge9YdQwk5hurI8ZuF2ndIrRdn8f0O+WC6UPU3LTBLJJcJFUNl+jIn
	UfBqHdYo+/7FFM/w62wz/Q6tZGdYwSv+mkh6wi9g2OLT5P0rr1Zk9jZqEjuHMfEz/7cWt6NLdX1
	kNDeZ7aktuGt+DCUNiapplQahQhYHVW0QXJYgzW4qL/Q8eZidW4dunUwhKPMN28dlpTCjwKUrQw
	JV1M4GIQ7yCWNhHj0WYbs3iwGGgtARZWRqUsk83HZjeHX3X4LXoVnOPuFqsegPF4TQIrpimnLC6
	3VrqCiG14rXVV2TTA3bOmWlcsq0sUoEQRDsoqmXxztj3sK3uRMF0GHS/l8SxAvWIzjG072JB/S6
	wdJKWdu4SUbe9BnS2gxjO5cTkKrBG14FeAWcp06lWDzXuQS4Htai+muwT0eGbfVqZqtHNbTC9Yg
	nMy0rs1/Y04HxpHk4+7e/W6tkLF/vT0czJzCqL1yeL+CXtr8ysaxBpGIcYCRjD8U19+TVv8qnew
	iy862tG9b5ucZpk/sh7kyJXRvV7E6dGgYKmux/RsyYQGqDOcgoVtKtF9JISV9k9VP9ke6popscB
	aTjYvGpF6rmgOAm2lWYi7jzjeYA0r+6GXICyPYgxAxcRVzNsfjGB5IahNih21+NxYQmI=
X-Received: by 2002:a05:6512:3b27:b0:5c5:ccfd:e480 with SMTP id 2adb3069b0e04-5c5ccfde6femr6189522e87.51.1798832822103;
        Fri, 01 Jan 2027 11:47:02 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:47:01 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 5/8] tun: add XSK pool management
Date: Fri,  1 Jan 2027 21:45:35 +0200
Message-ID: <20270101194538.934666-6-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

Handle XDP_SETUP_XSK_POOL for tap queues with IFF_NO_PI. The XSK
descriptor path does not supply a tun_pi header.

An XSK pool belongs to a queue index, detaching a queue can move the
last tun file into that index. Clean pools on both affected files before
the move and restore the pool for the new index. Restore the TX wakeup
request when reattaching a pool.

Block new readers during teardown and wait for active copies to finish
with cpy_done completion. Drain the ring, notify external consumers and
drain the ring again to catch entries added during notification. Only
xdp_descs are drained - skbs and xdp_frames stay on the ring.

Add tun_xsk_get_teardown_ring() helper to allow consumer retrieve the ring
that is contained by the tfile that's xsk pool is being torn down.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---

Could tun_ptr_ring_produce_budget() be a ptr_ring.h helper? It
essentially counts free slots in a ptr_ring.

It is also noticed that reattaching to a persistent tap device
with a retained XSK pool can change IFF_NO_PI after the pool has
been restored. The XDP descriptor path does not currently handle
the tun_pi header in this case.
---
 drivers/net/tun.c      | 293 +++++++++++++++++++++++++++++++++++++++++
 include/linux/if_tun.h |   7 +
 2 files changed, 300 insertions(+)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 661ad2341530..0f6ba89b2623 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -119,8 +119,10 @@ struct tap_filter {
 
 #define TUN_FLOW_EXPIRE (3 * HZ)
 
+#define TUN_XSK_BATCH 256
 struct tun_xsk_pool {
 	struct xsk_buff_pool *pool;
+	struct tun_xdp_desc *descs;
 	spinlock_t lock; /* Protects XSK pool state (this struct's members). */
 	bool tearing_down;
 	u32 nb_descs;
@@ -623,6 +625,98 @@ static void tun_queue_purge(struct tun_file *tfile)
 	skb_queue_purge(&tfile->sk.sk_error_queue);
 }
 
+static void tun_xsk_pool_set(struct tun_file *tfile, struct xsk_buff_pool *pool)
+{
+	if (!pool)
+		return;
+
+	xsk_pool_set_rxq_info(pool, &tfile->xdp_rxq);
+
+	spin_lock_bh(&tfile->xsk_pool.lock);
+	tfile->xsk_pool.nb_descs = 0;
+	tfile->xsk_pool.readers = 0;
+	tfile->xsk_pool.pool = pool;
+	tfile->xsk_pool.tearing_down = false;
+	spin_unlock_bh(&tfile->xsk_pool.lock);
+}
+
+static void tun_xsk_pool_restore(struct net_device *dev, struct tun_file *tfile)
+{
+	struct xsk_buff_pool *pool;
+
+	pool = xsk_get_pool_from_qid(dev, tfile->queue_index);
+	if (pool && pool->umem->zc) {
+		tun_xsk_pool_set(tfile, pool);
+		if (xsk_uses_need_wakeup(pool))
+			xsk_set_tx_need_wakeup(pool);
+	}
+}
+
+static void tun_xsk_drain_ring(struct tun_file *tfile)
+{
+	struct ptr_ring *r = &tfile->tx_ring;
+	int pos, n = 0;
+	void *ptr;
+
+	spin_lock_bh(&r->consumer_lock);
+	spin_lock(&r->producer_lock);
+
+	__ptr_ring_zero_tail(r, r->consumer_head);
+
+	for (pos = r->consumer_head; n < r->size && r->queue[pos]; n++)
+		if (++pos >= r->size)
+			pos = 0;
+
+	while (n--) {
+		ptr = __ptr_ring_consume(r);
+		/* Add back the pointer if it is not of type xdp_desc */
+		__ptr_ring_zero_tail(r, r->consumer_head);
+		if (!tun_is_xdp_desc(ptr))
+			__ptr_ring_produce(r, ptr);
+	}
+
+	spin_unlock(&r->producer_lock);
+	spin_unlock_bh(&r->consumer_lock);
+}
+
+static void tun_xsk_notify_disable(struct tun_file *tfile)
+{
+	struct tun_struct *tun = rtnl_dereference(tfile->tun);
+
+	call_netdevice_notifiers(NETDEV_XSK_POOL_DISABLE, tun->dev);
+}
+
+static void tun_xsk_pool_cleanup(struct tun_file *tfile)
+{
+	bool wait;
+
+	if (!tfile->xsk_pool.pool)
+		return;
+
+	spin_lock_bh(&tfile->xsk_pool.lock);
+	tfile->xsk_pool.tearing_down = true;
+	wait = tfile->xsk_pool.readers != 0;
+	spin_unlock_bh(&tfile->xsk_pool.lock);
+
+	if (wait)
+		wait_for_completion(&tfile->xsk_pool.cpy_done);
+
+	tun_xsk_drain_ring(tfile);
+	tun_xsk_notify_disable(tfile);
+	/*
+	 * vhost may have put descriptors back into the ring
+	 * in the meantime.
+	 */
+	tun_xsk_drain_ring(tfile);
+
+	spin_lock_bh(&tfile->xsk_pool.lock);
+	if (tfile->xsk_pool.nb_descs)
+		tun_xsk_finish_batch(tfile);
+
+	tfile->xsk_pool.pool = NULL;
+	spin_unlock_bh(&tfile->xsk_pool.lock);
+}
+
 static void __tun_detach(struct tun_file *tfile, bool clean)
 {
 	struct tun_file *ntfile;
@@ -640,6 +734,11 @@ static void __tun_detach(struct tun_file *tfile, bool clean)
 		u16 index = tfile->queue_index;
 		BUG_ON(index >= tun->numqueues);
 
+		ntfile = rtnl_dereference(tun->tfiles[tun->numqueues - 1]);
+		tun_xsk_pool_cleanup(tfile);
+		if (ntfile != tfile)
+			tun_xsk_pool_cleanup(ntfile);
+
 		spin_lock(&tfile->tx_ring.consumer_lock);
 		rcu_assign_pointer(tun->tfiles[index],
 				   tun->tfiles[tun->numqueues - 1]);
@@ -674,6 +773,8 @@ static void __tun_detach(struct tun_file *tfile, bool clean)
 			netif_wake_subqueue(tun->dev, index);
 		spin_unlock(&ntfile->tx_ring.producer_lock);
 		spin_unlock_bh(&ntfile->tx_ring.consumer_lock);
+		if (ntfile != tfile)
+			tun_xsk_pool_restore(tun->dev, ntfile);
 		tun_set_real_num_queues(tun);
 	} else if (tfile->detached && clean) {
 		tun = tun_enable_queue(tfile);
@@ -691,6 +792,7 @@ static void __tun_detach(struct tun_file *tfile, bool clean)
 		if (tun)
 			xdp_rxq_info_unreg(&tfile->xdp_rxq);
 		ptr_ring_cleanup(&tfile->tx_ring, tun_ptr_free);
+		kfree(tfile->xsk_pool.descs);
 	}
 }
 
@@ -864,6 +966,7 @@ static int tun_attach(struct tun_struct *tun, struct file *file,
 	rcu_assign_pointer(tun->tfiles[tun->numqueues], tfile);
 	WRITE_ONCE(tun->numqueues, tun->numqueues + 1);
 	tun_set_real_num_queues(tun);
+	tun_xsk_pool_restore(dev, tfile);
 out:
 	return err;
 }
@@ -1268,6 +1371,47 @@ tun_net_get_stats64(struct net_device *dev, struct rtnl_link_stats64 *stats)
 		(unsigned long)atomic_long_read(&tun->rx_frame_errors);
 }
 
+static int tun_xsk_pool_enable(struct net_device *dev,
+			       struct xsk_buff_pool *pool,
+			       u16 qid)
+{
+	struct tun_struct *tun = netdev_priv(dev);
+	struct tun_file *tfile;
+
+	if (qid >= tun->numqueues || !(tun->flags & IFF_NO_PI))
+		return -EINVAL;
+
+	tfile = rtnl_dereference(tun->tfiles[qid]);
+	tun_xsk_pool_set(tfile, pool);
+
+	return 0;
+}
+
+static int tun_xsk_pool_disable(struct net_device *dev, u16 qid)
+{
+	struct tun_struct *tun = netdev_priv(dev);
+	struct tun_file *tfile;
+
+	if (qid >= MAX_TAP_QUEUES)
+		return -EINVAL;
+
+	tfile = rtnl_dereference(tun->tfiles[qid]);
+	if (tfile) {
+		tun_xsk_pool_cleanup(tfile);
+		/* The drain may have emptied a ring that stopped the queue */
+		tun_force_wake_queue(tun, tfile);
+	}
+	return 0;
+}
+
+static int tun_xsk_pool_setup(struct net_device *dev,
+			      struct xsk_buff_pool *pool,
+			      u16 qid)
+{
+	return pool ? tun_xsk_pool_enable(dev, pool, qid) :
+			tun_xsk_pool_disable(dev, qid);
+}
+
 static int tun_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 		       struct netlink_ext_ack *extack)
 {
@@ -1303,6 +1447,8 @@ static int tun_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 	switch (xdp->command) {
 	case XDP_SETUP_PROG:
 		return tun_xdp_set(dev, xdp->prog, xdp->extack);
+	case XDP_SETUP_XSK_POOL:
+		return tun_xsk_pool_setup(dev, xdp->xsk.pool, xdp->xsk.queue_id);
 	default:
 		return -EINVAL;
 	}
@@ -1407,6 +1553,127 @@ static int tun_xdp_tx(struct net_device *dev, struct xdp_buff *xdp)
 	return nxmit;
 }
 
+/* Should be called under tx_ring.producer_lock */
+static size_t tun_xsk_produce(struct tun_file *tfile, u32 budget)
+{
+	struct xsk_buff_pool *pool = tfile->xsk_pool.pool;
+	u32 nb_descs;
+	void *ptr;
+	int i;
+
+	nb_descs = xsk_tx_peek_release_desc_batch(pool, budget);
+	if (!nb_descs)
+		return 0;
+
+	tfile->xsk_pool.nb_descs = nb_descs;
+	atomic_set(&tfile->xsk_pool.descs_rem, nb_descs);
+
+	for (i = 0; i < nb_descs; i++) {
+		struct tun_xdp_desc *entry = &tfile->xsk_pool.descs[i];
+
+		entry->desc = pool->tx_descs[i];
+		ptr = tun_xdp_desc_to_ptr(entry);
+		if (__ptr_ring_produce(&tfile->tx_ring, ptr))
+			break;
+	}
+
+	if (unlikely(i != nb_descs))
+		tun_xsk_complete_n_descs(tfile, nb_descs - i);
+
+	return i;
+}
+
+/* Should be called under ring.producer_lock */
+static int tun_ptr_ring_produce_budget(struct ptr_ring *ring, int cap)
+{
+	int pos, i;
+
+	pos = ring->producer;
+	for (i = 0; i < cap; i++) {
+		/* Concurrent consumers can only free slots, increasing the available budget */
+		if (i == ring->size || data_race(ring->queue[pos++]))
+			break;
+
+		if (pos == ring->size)
+			pos = 0;
+	}
+
+	return i;
+}
+
+static int __tun_xsk_wakeup(struct tun_file *tfile)
+{
+	struct xsk_buff_pool *pool = tfile->xsk_pool.pool;
+	u32 produced, budget;
+
+	if (tfile->xsk_pool.tearing_down || !tfile->xsk_pool.pool)
+		return -EINVAL;
+
+	if (unlikely(!tfile->xsk_pool.descs)) {
+		int i;
+
+		tfile->xsk_pool.descs = kmalloc_objs(struct tun_xdp_desc, TUN_XSK_BATCH,
+						     GFP_NOWAIT);
+		if (!tfile->xsk_pool.descs)
+			return -ENOMEM;
+
+		for (i = 0; i < TUN_XSK_BATCH; i++)
+			tfile->xsk_pool.descs[i].tfile = tfile;
+	}
+
+	spin_lock_bh(&tfile->tx_ring.producer_lock);
+
+	/* Current batch not finished yet, try later */
+	if (tfile->xsk_pool.nb_descs) {
+		spin_unlock_bh(&tfile->tx_ring.producer_lock);
+		return 0;
+	}
+
+	if (!netif_running(pool->netdev)) {
+		spin_unlock_bh(&tfile->tx_ring.producer_lock);
+		return -ENETDOWN;
+	}
+
+	if (xsk_uses_need_wakeup(pool))
+		xsk_set_tx_need_wakeup(pool);
+
+	budget = tun_ptr_ring_produce_budget(&tfile->tx_ring, TUN_XSK_BATCH);
+	produced = tun_xsk_produce(tfile, budget);
+	if (produced && xsk_uses_need_wakeup(pool))
+		xsk_clear_tx_need_wakeup(pool);
+
+	spin_unlock_bh(&tfile->tx_ring.producer_lock);
+
+	if (produced)
+		__tun_xdp_flush_tfile(tfile);
+
+	return 0;
+}
+
+static int tun_xsk_wakeup(struct net_device *dev, u32 queue_id, u32 flags)
+{
+	struct tun_struct *tun = netdev_priv(dev);
+	struct tun_file *tfile;
+	int err;
+
+	if (queue_id >= READ_ONCE(tun->numqueues))
+		return -EINVAL;
+
+	rcu_read_lock();
+	tfile = rcu_dereference(tun->tfiles[queue_id]);
+	if (!tfile) {
+		err = -EINVAL;
+		goto done;
+	}
+
+	spin_lock_bh(&tfile->xsk_pool.lock);
+	err = __tun_xsk_wakeup(tfile);
+	spin_unlock_bh(&tfile->xsk_pool.lock);
+done:
+	rcu_read_unlock();
+	return err;
+}
+
 static const struct net_device_ops tap_netdev_ops = {
 	.ndo_init		= tun_net_init,
 	.ndo_uninit		= tun_net_uninit,
@@ -1422,6 +1689,7 @@ static const struct net_device_ops tap_netdev_ops = {
 	.ndo_set_rx_headroom	= tun_set_headroom,
 	.ndo_bpf		= tun_xdp,
 	.ndo_xdp_xmit		= tun_xdp_xmit,
+	.ndo_xsk_wakeup         = tun_xsk_wakeup,
 	.ndo_change_carrier	= tun_net_change_carrier,
 };
 
@@ -2436,6 +2704,8 @@ static ssize_t tun_xsk_process_desc(struct tun_struct *tun, struct tun_file *tfi
 		complete(&tfile->xsk_pool.cpy_done);
 
 	tun_xsk_complete_n_descs(tfile, 1);
+	if (!atomic_read(&tfile->xsk_pool.descs_rem) && !tfile->xsk_pool.tearing_down)
+		__tun_xsk_wakeup(tfile);
 
 unlock:
 	spin_unlock_bh(&tfile->xsk_pool.lock);
@@ -4101,6 +4371,29 @@ void tun_wake_queue(struct file *file, int consumed)
 }
 EXPORT_SYMBOL_GPL(tun_wake_queue);
 
+/* For NETDEV_XSK_POOL_DISABLE handlers, which run under RTNL */
+struct ptr_ring *tun_xsk_get_teardown_ring(struct net_device *dev)
+{
+	struct tun_struct *tun;
+	struct tun_file *tfile;
+	int i;
+
+	ASSERT_RTNL();
+
+	if (dev->rtnl_link_ops != &tun_link_ops)
+		return NULL;
+
+	tun = netdev_priv(dev);
+	for (i = 0; i < tun->numqueues; i++) {
+		tfile = rtnl_dereference(tun->tfiles[i]);
+		if (tfile->xsk_pool.pool && tfile->xsk_pool.tearing_down)
+			return &tfile->tx_ring;
+	}
+
+	return NULL;
+}
+EXPORT_SYMBOL_GPL(tun_xsk_get_teardown_ring);
+
 module_init(tun_init);
 module_exit(tun_cleanup);
 MODULE_DESCRIPTION(DRV_DESCRIPTION);
diff --git a/include/linux/if_tun.h b/include/linux/if_tun.h
index d11345e0b431..db6619023f12 100644
--- a/include/linux/if_tun.h
+++ b/include/linux/if_tun.h
@@ -31,6 +31,7 @@ struct socket *tun_get_socket(struct file *);
 struct ptr_ring *tun_get_tx_ring(struct file *file);
 /* Callers must hold the consumer_lock of the ring of file */
 void tun_wake_queue(struct file *file, int consumed);
+struct ptr_ring *tun_xsk_get_teardown_ring(struct net_device *dev);
 
 static inline bool tun_is_xdp_frame(void *ptr)
 {
@@ -68,6 +69,7 @@ void tun_ptr_free(void *ptr);
 #include <linux/errno.h>
 struct file;
 struct socket;
+struct net_device;
 
 static inline struct socket *tun_get_socket(struct file *f)
 {
@@ -81,6 +83,11 @@ static inline struct ptr_ring *tun_get_tx_ring(struct file *f)
 
 static inline void tun_wake_queue(struct file *f, int consumed) {}
 
+static inline struct ptr_ring *tun_xsk_get_teardown_ring(struct net_device *dev)
+{
+	return NULL;
+}
+
 static inline bool tun_is_xdp_frame(void *ptr)
 {
 	return false;
-- 
2.43.0

