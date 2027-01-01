Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832827;
	b=U/AcHPvz2Dc5VlQhYg30p7hbYeph0URTXJBxc4lp3ZvkSkgNCq4c4wxBU6p0WPOpH1/h
	 tcR4snpRGRK/ViSZcmhZxML7XXxU3CMcUzTmjVVjjsx3LOauy+j+O+wFt/WcCj8TYW1So
	 tnHVxZdMKypZibVKU3Fngwk0d34ao2bqbBh/J19msa+R/tyd34AIdmUNUUsIH4lOHWKs2
	 5C8d4S/XoR6BgavA6l00zrMROly4Jtk5og45lx/cDkANIVW6brwDPuh0v/u+Yp5IGR6qV
	 nBg6tJzvj2wimdiuXbr0yb4clzoS3zig4PcHr/xWC6Ktp2kmyztGRMbeZsesBa9Gf+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NvdbDQ6Sgh7ftS+tyk3REspB6gskrPQE9PP8+0K5lX8=;
	b=zBttcPRWEqDhESTgUYKiz3dg88javrJ2sOYss2D/qMbTaLJ14BMo3pl7NppNYt/z2JOf
	 4iVWR6Em8AXd+KLWgO0I7yrcX68nu1lck9FeznozrkYJnI70sMfmArOURNV68D+BwelUA
	 eww54G1g1vTGWaZXHXtzr5BN8SiLmoughKaq79KfR1iV74MxVB66y/nf09uvwkAoIkw3n
	 e28uNqumULcazvHv9i2ldWoy98Vwqb0EhppcLkeoxoxdU9I78QP1alT9dwdUFNxmYykhE
	 Nflr5wdK0eav9qNOHwQyQZ1DY2oP6IlmgUX++Jqo/B7U1owe34IYhUBs4k0aBOf+GDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=idvJHoFj;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3F8606A68B
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 19:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C3F8606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=idvJHoFj
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3c33e7716b3so68110411fa.1
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 11:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832825; x=1799437625; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NvdbDQ6Sgh7ftS+tyk3REspB6gskrPQE9PP8+0K5lX8=;
        b=idvJHoFjSiesBukTQnaHdCGWnlO4J/uQJhsbzXX1BOkcKvKNFdNN9UGbXsAFKJUcha
         tK5RHt8AjHYNoEcnqK0A6eJjHY6ZqtEB0dsPlRuR0RPBbUT+DjQALaAcGsbOat6hHRZ4
         pI//0HLpyGGNZdO64UrdkzFK9zf6LCvrNxiaSrULK4AOHKbWh5XPp/TbATaXdmWnwtM0
         FrZ8KCRI1pkLJzNwYfwBYF84laStrHrm5W8HpCspuw9fJnUaB33Jfjs1N2aPUF/JGgVG
         8DiRaCRGvi01+baYWxTeWINeiKB9ThImP0WDp0Ev7/2ljfRzBLgn+I6vtxZ/xMYeQtd5
         Fs6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832825; x=1799437625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NvdbDQ6Sgh7ftS+tyk3REspB6gskrPQE9PP8+0K5lX8=;
        b=vlyEdByX7kdgrQAXLrVtNwolsFkWBGGVWMCymN1GTZb3aH2f0TIVOTDJppcQ/YRwqf
         OtJSSQLsPNWPDyXB7rKUNEOfui6BLGFcchgdjF+cXbLF0pZ7jkGjHGp6gAjf0YZYA2lo
         pa+I3ICmVc8r/bKO2yvLUZksgNMIc52tPJaU3UdDAV6Y3paQ1CT66TbxS7FEg4+G4lnf
         ZOW+H2obWV4PXEKo74Z9kCxJVQsRffC8N6/1admaUHKLwdRnBDNwc5e3vw16DfLCHqKe
         B8b5ZeWcPRRBDC4a3+1rIzskWBKKSoL/w4ZqCMsSGLXCKr1l83jCbGJlb2Kfc5nMdxEX
         lwKg==
X-Forwarded-Encrypted: i=1; AL+hErEtFDJSoLrs9vd8UBt5rCC2xM0pyKqnnq/EFpZxu1jOvDeqR1e6R7udW+FwyopmvKNcDOS/CYh2d5tfVmP5Kw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH5D+hjXf+hIt/D0ULyG0z1rv1MW6byE/PpplMpljHYMzObOqDh
	985dzUofpYaU/BNODfKakU0I7SUGgVXUuC7k4LIOpTHv+xh2E22yNsbT
X-Gm-Gg: AZFdTZeSIuPbOsM8abUn/jwhNMdZTU92T13st+FaXeEWtw65pNKapD72wIyPEGZPV5W
	dvmowAaDG1bEFl6D9p6nMfn/2wgwMyo/JjUmTKeNw/Hgv0HWqmQFHK3WNMrE+HwRtprzuXZmwr3
	avv7feGfqqkv3DLKXugWVCW4SRYeztFEhyuJp1n+MY2aruk4cL+OSyZWzEM1X1IsNtNj4PJftxU
	Bti/x5pVlms4ZABuHiWGIDB6rxTVqHDMRYNeqtTVLk8mDk8wYSJcdLBqmmaUvOM8ISLaxAUbJp2
	pXWGX6l09aPgqbFdpKC37uMBI+3cVzpjrN1WAqiPEOaBO8NUjYa/M8kLmJREuT0jJZZegsCTai1
	mVwhUZylpw/2eDCnsGOSj/EopAdL2o9BY8X2YUsJUnFc8lX2q7z1bTjmf6hkbAts4nRRAMC9x2R
	28TqyPq8nw+EgVroeF137lMvC1bcYrPdzzs2w1I4K94tLQgAMSXXxyApqtwnY3pJiSLPxdQEYRf
	sbIgIncYTldryp3DfmUiqj3KslUporKAdsbNrJHPSleKqcdIHGXvEbwGA3NHDvsOOeuFBdX8rSc
	didsAKrquMN7KBqMkMpXpUMyZLQvtyKpXYrrSthW8ylrFPkpr+4uQ2z4h19hEwdkCv5Tkeh2Cd5
	pGj+7BWe8wYF/lzspdSHxev1hv/TRxHWg1uW7vHwKDGagn8ICE20MM8Ob0t3whEhmYtk=
X-Received: by 2002:a05:6512:3c9f:b0:5c5:1eb8:6f56 with SMTP id 2adb3069b0e04-5c59ec0e467mr6832068e87.12.1798832825194;
        Fri, 01 Jan 2027 11:47:05 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:47:03 -0800 (PST)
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
Subject: [RFC PATCH net-next 6/8] tun: retry XSK TX when ring space becomes available
Date: Fri,  1 Jan 2027 21:45:36 +0200
Message-ID: <20270101194538.934666-7-janislacis06@gmail.com>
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

If userspace posts TX descriptors and kicks a queue while the tap
TX ring is full, the wakeup returns without consuming any descriptors.
A reader can then drain the ring without triggering another XSK
wakeup, leaving the descriptors queued until the next userspace kick.

Take inspiration from tun_net_xmit() - set tx_pending before rechecking
ring space and pair the barrier with one on the consumer side.

Retry after tun or vhost_net consumes entries and after a ring resize.
Also mark TX pending at batch completion since dropping the last
descriptor can bypass the normal reader's refill path.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---
 drivers/net/tun.c      | 47 ++++++++++++++++++++++++++++++++++++++++--
 drivers/vhost/net.c    |  2 ++
 include/linux/if_tun.h |  3 +++
 3 files changed, 50 insertions(+), 2 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 0f6ba89b2623..0fee4f027010 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -125,6 +125,7 @@ struct tun_xsk_pool {
 	struct tun_xdp_desc *descs;
 	spinlock_t lock; /* Protects XSK pool state (this struct's members). */
 	bool tearing_down;
+	bool tx_pending;
 	u32 nb_descs;
 	atomic_t descs_rem;
 	u32 readers;
@@ -586,6 +587,7 @@ static void tun_xsk_finish_batch(struct tun_file *tfile)
 	if (xsk_uses_need_wakeup(pool))
 		xsk_set_tx_need_wakeup(pool);
 
+	WRITE_ONCE(tfile->xsk_pool.tx_pending, true);
 	tfile->xsk_pool.nb_descs = 0;
 }
 
@@ -635,7 +637,10 @@ static void tun_xsk_pool_set(struct tun_file *tfile, struct xsk_buff_pool *pool)
 	spin_lock_bh(&tfile->xsk_pool.lock);
 	tfile->xsk_pool.nb_descs = 0;
 	tfile->xsk_pool.readers = 0;
-	tfile->xsk_pool.pool = pool;
+	/* Serialize enabling retries with consumers that skip the barrier */
+	spin_lock(&tfile->tx_ring.consumer_lock);
+	WRITE_ONCE(tfile->xsk_pool.pool, pool);
+	spin_unlock(&tfile->tx_ring.consumer_lock);
 	tfile->xsk_pool.tearing_down = false;
 	spin_unlock_bh(&tfile->xsk_pool.lock);
 }
@@ -713,7 +718,8 @@ static void tun_xsk_pool_cleanup(struct tun_file *tfile)
 	if (tfile->xsk_pool.nb_descs)
 		tun_xsk_finish_batch(tfile);
 
-	tfile->xsk_pool.pool = NULL;
+	WRITE_ONCE(tfile->xsk_pool.pool, NULL);
+	WRITE_ONCE(tfile->xsk_pool.tx_pending, false);
 	spin_unlock_bh(&tfile->xsk_pool.lock);
 }
 
@@ -1638,6 +1644,17 @@ static int __tun_xsk_wakeup(struct tun_file *tfile)
 		xsk_set_tx_need_wakeup(pool);
 
 	budget = tun_ptr_ring_produce_budget(&tfile->tx_ring, TUN_XSK_BATCH);
+	if (unlikely(!budget)) {
+		/* Publish the retry before rechecking space. Pairs with tun_xsk_retry() */
+		smp_store_mb(tfile->xsk_pool.tx_pending, true);
+		budget = tun_ptr_ring_produce_budget(&tfile->tx_ring, TUN_XSK_BATCH);
+		if (!budget) {
+			spin_unlock_bh(&tfile->tx_ring.producer_lock);
+			return 0;
+		}
+	}
+
+	WRITE_ONCE(tfile->xsk_pool.tx_pending, false);
 	produced = tun_xsk_produce(tfile, budget);
 	if (produced && xsk_uses_need_wakeup(pool))
 		xsk_clear_tx_need_wakeup(pool);
@@ -1650,6 +1667,22 @@ static int __tun_xsk_wakeup(struct tun_file *tfile)
 	return 0;
 }
 
+static void tun_xsk_retry(struct tun_file *tfile)
+{
+	if (!READ_ONCE(tfile->xsk_pool.pool))
+		return;
+
+	/* Publish freed slots before testing the producer's retry request */
+	smp_mb();
+	if (!READ_ONCE(tfile->xsk_pool.tx_pending))
+		return;
+
+	spin_lock_bh(&tfile->xsk_pool.lock);
+	if (READ_ONCE(tfile->xsk_pool.tx_pending))
+		__tun_xsk_wakeup(tfile);
+	spin_unlock_bh(&tfile->xsk_pool.lock);
+}
+
 static int tun_xsk_wakeup(struct net_device *dev, u32 queue_id, u32 flags)
 {
 	struct tun_struct *tun = netdev_priv(dev);
@@ -2632,6 +2665,8 @@ static void *tun_ring_consume(struct tun_struct *tun, struct tun_file *tfile)
 		__tun_wake_queue(tun, tfile, 1);
 
 	spin_unlock(&tfile->tx_ring.consumer_lock);
+	if (ptr)
+		tun_xsk_retry(tfile);
 	return ptr;
 }
 
@@ -4234,6 +4269,7 @@ static int tun_queue_resize(struct tun_struct *tun)
 		for (i = 0; i < tun->numqueues; i++) {
 			tfile = rtnl_dereference(tun->tfiles[i]);
 			tun_force_wake_queue(tun, tfile);
+			tun_xsk_retry(tfile);
 		}
 	}
 
@@ -4371,6 +4407,13 @@ void tun_wake_queue(struct file *file, int consumed)
 }
 EXPORT_SYMBOL_GPL(tun_wake_queue);
 
+void tun_xsk_retry_tx(struct file *file)
+{
+	if (file->f_op == &tun_fops)
+		tun_xsk_retry(file->private_data);
+}
+EXPORT_SYMBOL_GPL(tun_xsk_retry_tx);
+
 /* For NETDEV_XSK_POOL_DISABLE handlers, which run under RTNL */
 struct ptr_ring *tun_xsk_get_teardown_ring(struct net_device *dev)
 {
diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index b8e2ef4661f4..16c708fc0618 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -191,6 +191,8 @@ static int vhost_net_buf_produce(struct sock *sk,
 		tun_wake_queue(file, rxq->tail);
 
 	spin_unlock(&nvq->rx_ring->consumer_lock);
+	if (rxq->tail)
+		tun_xsk_retry_tx(file);
 	return rxq->tail;
 }
 
diff --git a/include/linux/if_tun.h b/include/linux/if_tun.h
index db6619023f12..75befc0a4533 100644
--- a/include/linux/if_tun.h
+++ b/include/linux/if_tun.h
@@ -31,6 +31,8 @@ struct socket *tun_get_socket(struct file *);
 struct ptr_ring *tun_get_tx_ring(struct file *file);
 /* Callers must hold the consumer_lock of the ring of file */
 void tun_wake_queue(struct file *file, int consumed);
+/* Call after releasing the ring's consumer_lock. */
+void tun_xsk_retry_tx(struct file *file);
 struct ptr_ring *tun_xsk_get_teardown_ring(struct net_device *dev);
 
 static inline bool tun_is_xdp_frame(void *ptr)
@@ -82,6 +84,7 @@ static inline struct ptr_ring *tun_get_tx_ring(struct file *f)
 }
 
 static inline void tun_wake_queue(struct file *f, int consumed) {}
+static inline void tun_xsk_retry_tx(struct file *f) {}
 
 static inline struct ptr_ring *tun_xsk_get_teardown_ring(struct net_device *dev)
 {
-- 
2.43.0

