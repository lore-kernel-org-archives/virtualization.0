Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338552;
	b=YP67jidrUbWzzyBHefB9vNMCKiU/3EKCs08a6hJpkce79L2kpmfMiLTp/86YMrCh4FiY
	 ylZyEgoymh4Yc1M7bamEFYCF3W1iCjzNutxv6+72qmAkHJH6kNxETf7hIdcqGY8BmeVwG
	 m35srZd4dgD5RxxVuvCPKkJe5y5al5jEm0o+Kh5VOvRSgMoOW1pWnTtr1yGbe0Z5WTa1n
	 RE/EsF5C4TGFUvPlPpjc75Xrf7PMdeNVJ6uyBTxGsvBEk+FKSbfAdmQEPEFo7PSC+LTsR
	 e1ocBbwMm6EUeWwNjNEi6M4+1P+1bejNu1xJIVSGy7ioCII0hoXXf6Avb6L7xh43DhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338552;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=shcGi/CZlYxZd5crWVA+Lg/f9hDtVCKuCbJgVEiFS3k=;
	b=BORgljF2NsI/YBBWdjEUKKvd5b0tfbwWHlWQLYq3nFGKnob7egoi7gNTPivclufYpW4F
	 l0tO/7hKvjv5jeiNMDNib9zhtE5HskWD09G0EsCyhbvazGTOLog8cnuOumFATg4NfRClO
	 5ll717Wqjg+1JYYP6lDGEwOgtEKflaKDV+EUAGLTL5359j0uTC4jXWbn0x3zsykefEEpp
	 HnJjKVAx6Wi0sd1zD058o0UmTElLHHBIM1jbMqZserYQf1sgDYIOMD/LEUeVe9ShzbgLK
	 eiuJDNKcjCUGN/ZRR+hAbJGly7S3cPDrsoDPSUu1tQ8IrAblA+mYhtJEq9ij7LJ561g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=FXm2RTFP;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFFA9606A31A
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 02:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=FXm2RTFP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=FXm2RTFP76Y791bCPTh104He7HZjCRN/vNyrfrCewheKKsgJohvcbC48Xg1q0PGjmGWohFjAMaAos
	 wNufJF1GzTjZ8i8798uGPvnxW/xeUR8We17SBV7l7QrsHcej1QBIIcep9tiF3upUpk5IhWpHHrcKWE
	 DpfEjbNdNEzMjYOo=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b3077ef9e7-0e7a7;
	Sun, 27 Dec 2026 10:29:04 +0800 (CST)
X-RM-TRANSID:2ee86b3077ef9e7-0e7a7
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b3077e4b86-1194b;
	Sun, 27 Dec 2026 10:29:04 +0800 (CST)
X-RM-TRANSID:2ee56b3077e4b86-1194b
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kees Cook <kees@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v6 3/3] virtio_net: keep the XDP program across suspend
Date: Sat, 26 Dec 2026 18:28:52 -0800
Message-ID: <20261227022852.12286-4-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227022852.12286-1-yanhaishuang@cmss.chinamobile.com>
References: <20261227022852.12286-1-yanhaishuang@cmss.chinamobile.com>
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

virtnet_freeze() frees the queue arrays, dropping the XDP program with
them, and virtnet_restore() allocates new ones without it. After resume
packets bypass the program (e.g. XDP_DROP stops dropping), and once it is
detached, "ethtool -K eth0 rx-gro-hw off" fails with -EBUSY. AF_XDP pools
are lost the same way, and closing the socket oopses in xp_dma_unmap().
XDP_REDIRECT to the device during suspend can use the freed arrays.

Keep the arrays and only delete the virtqueues. Do it in the RTNL section
that detaches the device, so that it is present only while it has
virtqueues. While it is not, ndo_xdp_xmit() fails, and a program or an
AF_XDP pool can only be removed.

Found by code review, reproduced in QEMU with KASAN. With the fix XDP
programs and AF_XDP zero-copy sockets keep working after resume.

Fixes: f600b6905015 ("virtio_net: Add XDP support")
Fixes: 09d2b3182c8e ("virtio_net: xsk: bind/unbind xsk for rx")
Cc: stable@vger.kernel.org
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/virtio_net.c | 146 ++++++++++++++++++++++++++++-----------
 1 file changed, 107 insertions(+), 39 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 091e26caaee8..19b9ac68d37a 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -521,6 +521,7 @@ static struct sk_buff *virtnet_skb_append_frag(struct receive_queue *rq,
 static void virtnet_xsk_completed(struct send_queue *sq, int num);
 static void free_unused_bufs(struct virtnet_info *vi);
 static void virtnet_del_vqs(struct virtnet_info *vi);
+static void remove_vq_common(struct virtnet_info *vi);
 
 enum virtnet_xmit_type {
 	VIRTNET_XMIT_TYPE_SKB,
@@ -1690,6 +1691,15 @@ static int virtnet_xdp_xmit(struct net_device *dev,
 	return ret;
 }
 
+static int virtnet_ndo_xdp_xmit(struct net_device *dev, int n,
+				struct xdp_frame **frames, u32 flags)
+{
+	if (unlikely(!netif_device_present(dev)))
+		return -ENXIO;
+
+	return virtnet_xdp_xmit(dev, n, frames, flags);
+}
+
 static void put_xdp_frags(struct receive_queue *rq, struct xdp_buff *xdp)
 {
 	struct skb_shared_info *shinfo;
@@ -3171,9 +3181,6 @@ static int virtnet_create_page_pools(struct virtnet_info *vi)
 		if (rq->page_pool)
 			continue;
 
-		if (rq->xsk_pool)
-			continue;
-
 		pp_params.order = 0;
 		pp_params.pool_size = virtqueue_get_vring_size(rq->vq);
 		pp_params.nid = dev_to_node(vi->vdev->dev.parent);
@@ -5817,18 +5824,26 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
 	flush_work(&vi->config_work);
 	disable_rx_mode_work(vi);
 
-	if (netif_running(vi->dev)) {
-		rtnl_lock();
+	/* Under RTNL, the device is present only while it has virtqueues */
+	rtnl_lock();
+
+	if (netif_running(vi->dev))
 		virtnet_close(vi->dev);
-		rtnl_unlock();
-	}
 
 	netif_tx_lock_bh(vi->dev);
 	netif_device_detach(vi->dev);
 	netif_tx_unlock_bh(vi->dev);
+
+	/* Wait for running ndo_xdp_xmit() calls */
+	synchronize_net();
+
+	remove_vq_common(vi);
+
+	rtnl_unlock();
 }
 
-static int init_vqs(struct virtnet_info *vi);
+static int virtnet_setup_vqs(struct virtnet_info *vi);
+static int virtnet_set_guest_offloads(struct virtnet_info *vi, u64 offloads);
 
 static void virtnet_restore_vlans(struct virtnet_info *vi)
 {
@@ -5865,7 +5880,7 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 	struct virtnet_info *vi = vdev->priv;
 	int err;
 
-	err = init_vqs(vi);
+	err = virtnet_setup_vqs(vi);
 	if (err)
 		return err;
 
@@ -5882,15 +5897,28 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
 	virtnet_send_mac_address(vi, vi->dev->dev_addr);
 
+	/* The reset turned the guest offloads back on, XDP needs them off */
+	if (vi->xdp_enabled &&
+	    virtio_has_feature(vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS) &&
+	    virtnet_set_guest_offloads(vi, 0))
+		netdev_warn(vi->dev, "Failed to disable guest offloads for XDP\n");
+
 	if (netif_running(vi->dev))
 		err = virtnet_open(vi->dev);
-	rtnl_unlock();
-	if (err)
+	if (err) {
+		rtnl_unlock();
 		goto err_destroy_pools;
+	}
+
+	/* An ndo_xdp_xmit() that sees the device present must also see the
+	 * new virtqueues.
+	 */
+	synchronize_net();
 
 	netif_tx_lock_bh(vi->dev);
 	netif_device_attach(vi->dev);
 	netif_tx_unlock_bh(vi->dev);
+	rtnl_unlock();
 
 	enable_rx_mode_work(vi);
 	return 0;
@@ -5968,6 +5996,10 @@ static int virtnet_rq_bind_xsk_pool(struct virtnet_info *vi, struct receive_queu
 			goto unreg;
 
 		xsk_pool_set_rxq_info(pool, &rq->xsk_rxq_info);
+	} else if (!netif_device_present(vi->dev)) {
+		rq->xsk_pool = NULL;
+		err = 0;
+		goto unreg;
 	}
 
 	virtnet_rx_pause(vi, rq);
@@ -5999,6 +6031,11 @@ static int virtnet_sq_bind_xsk_pool(struct virtnet_info *vi,
 
 	qindex = sq - vi->sq;
 
+	if (!pool && !netif_device_present(vi->dev)) {
+		sq->xsk_pool = NULL;
+		return 0;
+	}
+
 	virtnet_tx_pause(vi, sq);
 
 	err = virtqueue_reset(sq->vq, virtnet_sq_free_unused_buf,
@@ -6132,12 +6169,12 @@ static int virtnet_xsk_pool_disable(struct net_device *dev, u16 qid)
 	err = virtnet_rq_bind_xsk_pool(vi, rq, NULL);
 	err |= virtnet_sq_bind_xsk_pool(vi, sq, NULL);
 
-	xsk_pool_dma_unmap(pool, 0);
-
-	virtqueue_unmap_single_attrs(sq->vq, sq->xsk_hdr_dma_addr,
-				     vi->hdr_len, DMA_TO_DEVICE, 0);
+	/* Not through sq->vq, which is gone while the device is detached */
+	dma_unmap_single(pool->dev, sq->xsk_hdr_dma_addr, vi->hdr_len,
+			 DMA_TO_DEVICE);
 	kfree(sq->xsk_hdr);
 	sq->xsk_hdr = NULL;
+	xsk_pool_dma_unmap(pool, 0);
 	kvfree(rq->xsk_buffs);
 
 	return err;
@@ -6152,6 +6189,24 @@ static int virtnet_xsk_pool_setup(struct net_device *dev, struct netdev_bpf *xdp
 		return virtnet_xsk_pool_disable(dev, xdp->xsk.queue_id);
 }
 
+/* Remove the XDP program while there are no virtqueues */
+static void virtnet_xdp_drop(struct virtnet_info *vi)
+{
+	struct bpf_prog *prog = rtnl_dereference(vi->rq[0].xdp_prog);
+	int i;
+
+	for (i = 0; i < vi->max_queue_pairs; i++) {
+		RCU_INIT_POINTER(vi->rq[i].xdp_prog, NULL);
+		bpf_prog_put(prog);
+	}
+
+	vi->curr_queue_pairs -= vi->xdp_queue_pairs;
+	vi->xdp_queue_pairs = 0;
+	netif_set_real_num_rx_queues(vi->dev, vi->curr_queue_pairs);
+	xdp_features_clear_redirect_target(vi->dev);
+	vi->xdp_enabled = false;
+}
+
 static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 			   struct netlink_ext_ack *extack)
 {
@@ -6163,6 +6218,12 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 	u16 xdp_qp = 0, curr_qp;
 	int i, err;
 
+	if (!netif_device_present(dev)) {
+		if (vi->xdp_enabled)
+			virtnet_xdp_drop(vi);
+		return 0;
+	}
+
 	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS)
 	    && (virtio_has_feature(vi->vdev, VIRTIO_NET_F_GUEST_TSO4) ||
 	        virtio_has_feature(vi->vdev, VIRTIO_NET_F_GUEST_TSO6) ||
@@ -6270,6 +6331,11 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 
 static int virtnet_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 {
+	/* Without virtqueues, a program or pool can only be removed */
+	if (!netif_device_present(dev) &&
+	    (xdp->command == XDP_SETUP_PROG ? !!xdp->prog : !!xdp->xsk.pool))
+		return -EBUSY;
+
 	switch (xdp->command) {
 	case XDP_SETUP_PROG:
 		return virtnet_xdp_set(dev, xdp->prog, xdp->extack);
@@ -6401,7 +6467,7 @@ static const struct net_device_ops virtnet_netdev = {
 	.ndo_vlan_rx_add_vid = virtnet_vlan_rx_add_vid,
 	.ndo_vlan_rx_kill_vid = virtnet_vlan_rx_kill_vid,
 	.ndo_bpf		= virtnet_xdp,
-	.ndo_xdp_xmit		= virtnet_xdp_xmit,
+	.ndo_xdp_xmit		= virtnet_ndo_xdp_xmit,
 	.ndo_xsk_wakeup         = virtnet_xsk_wakeup,
 	.ndo_features_check	= virtnet_features_check,
 	.ndo_get_phys_port_name	= virtnet_get_phys_port_name,
@@ -6468,29 +6534,16 @@ static void virtnet_free_queues(struct virtnet_info *vi)
 	kfree(vi->ctrl);
 }
 
-static void _free_receive_bufs(struct virtnet_info *vi)
+static void free_receive_bufs(struct virtnet_info *vi)
 {
-	struct bpf_prog *old_prog;
 	int i;
 
 	for (i = 0; i < vi->max_queue_pairs; i++) {
 		while (vi->rq[i].pages)
 			__free_pages(get_a_page(&vi->rq[i], GFP_KERNEL), 0);
-
-		old_prog = rtnl_dereference(vi->rq[i].xdp_prog);
-		RCU_INIT_POINTER(vi->rq[i].xdp_prog, NULL);
-		if (old_prog)
-			bpf_prog_put(old_prog);
 	}
 }
 
-static void free_receive_bufs(struct virtnet_info *vi)
-{
-	rtnl_lock();
-	_free_receive_bufs(vi);
-	rtnl_unlock();
-}
-
 static void virtnet_sq_free_unused_buf(struct virtqueue *vq, void *buf)
 {
 	struct virtnet_info *vi = vq->vdev->priv;
@@ -6551,8 +6604,6 @@ static void virtnet_del_vqs(struct virtnet_info *vi)
 	virtnet_clean_affinity(vi);
 
 	vdev->config->del_vqs(vdev);
-
-	virtnet_free_queues(vi);
 }
 
 /* How large should a single buffer be so a queue full of these can fit at
@@ -6692,6 +6743,27 @@ static int virtnet_alloc_queues(struct virtnet_info *vi)
 	return -ENOMEM;
 }
 
+static int virtnet_setup_vqs(struct virtnet_info *vi)
+{
+	int ret, i;
+
+	ret = virtnet_find_vqs(vi);
+	if (ret)
+		return ret;
+
+	/* A new virtqueue has no interrupt coalescing */
+	for (i = 0; i < vi->max_queue_pairs; i++) {
+		memset(&vi->rq[i].intr_coal, 0, sizeof(vi->rq[i].intr_coal));
+		memset(&vi->sq[i].intr_coal, 0, sizeof(vi->sq[i].intr_coal));
+	}
+
+	cpus_read_lock();
+	virtnet_set_affinity(vi);
+	cpus_read_unlock();
+
+	return 0;
+}
+
 static int init_vqs(struct virtnet_info *vi)
 {
 	int ret;
@@ -6701,14 +6773,10 @@ static int init_vqs(struct virtnet_info *vi)
 	if (ret)
 		goto err;
 
-	ret = virtnet_find_vqs(vi);
+	ret = virtnet_setup_vqs(vi);
 	if (ret)
 		goto err_free;
 
-	cpus_read_lock();
-	virtnet_set_affinity(vi);
-	cpus_read_unlock();
-
 	return 0;
 
 err_free:
@@ -7293,6 +7361,7 @@ static int virtnet_probe(struct virtio_device *vdev)
 	virtnet_free_irq_moder(vi);
 	virtio_reset_device(vdev);
 	virtnet_del_vqs(vi);
+	virtnet_free_queues(vi);
 free:
 	free_netdev(dev);
 	return err;
@@ -7338,6 +7407,7 @@ static void virtnet_remove(struct virtio_device *vdev)
 	net_failover_destroy(vi->failover);
 
 	remove_vq_common(vi);
+	virtnet_free_queues(vi);
 
 	free_netdev(vi->dev);
 }
@@ -7348,7 +7418,6 @@ static __maybe_unused int virtnet_freeze(struct virtio_device *vdev)
 
 	virtnet_cpu_notif_remove(vi);
 	virtnet_freeze_down(vdev);
-	remove_vq_common(vi);
 
 	return 0;
 }
@@ -7366,7 +7435,6 @@ static __maybe_unused int virtnet_restore(struct virtio_device *vdev)
 	err = virtnet_cpu_notif_add(vi);
 	if (err) {
 		virtnet_freeze_down(vdev);
-		remove_vq_common(vi);
 		return err;
 	}
 
-- 
2.43.0



