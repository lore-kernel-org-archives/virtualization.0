Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236607;
	b=cnuK80JFPMbXtT1l9DkIvvxkULEwF7ouBFKQ/riefa0Ro+ss4PpH9TJFKzct+CXMlAa+
	 h4ighB+35PtVWqtmX1foTCqZU89MNOgU+KGVroBDHa2o+y1LTYAUa0+OXq+2rSHOBpzZr
	 YAe7XdDpz3qyP0Sen4+aSYrA5QUyNsVrbOMZDdCOR4sKbuSm+aWlEq++skBaFUXFA/FCn
	 7k00cKlbIK3ecp9ALQkQigixxfYKVoCiXd8bI13yjdLc7KxdO36BbztH5cMcvWYKIsxhd
	 gde63ojxscGwswCqPHBZN//7aT24AGFzZ1mlyUR8CORJV/blIZoM8NhSj2PPz61waMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236607;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5EcVRaQ++ozLwtL+o0kcZWXkNhEtP18bu/dUv3rAOpI=;
	b=XUfdrnO4KLiv9slkZvDZ43hRfhHPOqwIjVZzBGpLO+saPlz/dS0SlTZaCQNR9Owd7yyD
	 nGp2YyWb7mAY42YjthCUI/tT/uOKaQQngWebZWVM020GAY6j87AKbC67sQVq4WpNDkvMO
	 rYpXcH2dkLyM1LETIXvzCftUH4ErEurkvoSHrdUDCedorK9m0zn7qf+fScas7dqz202Wy
	 JME5vNdctH5q8UShN5Pex7r/HTln+OA0zivpUX1lbJVnkSzYI1w+i+rky30xaLPVZXcr/
	 pAVastyPazjU4UO/jOJ7s2JdYiGP+d0i0B3a/6wl8TmqBjii5AFk8AR73HHhP15duUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Mh5v5A15;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4EE3606A680
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 08:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4EE3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Mh5v5A15
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Mh5v5A15Gl5XAXVXbCCid7RsvltDFxifMh8rEOliAVI/0Fox4tJJZv9ddIvBWlCiGbHw35uMZqNKy
	 jgH0u23h9Kdt//oGpa+pdW6Rbh6XnxOqydGEnEo5+cO6rFZEbJ0tffXTTnTxQ4+/aTCeU9FsM7TXf0
	 gGhXWS1dwseYUpFg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b1fa77cec6-007b5;
	Mon, 14 Dec 2026 16:23:24 +0800 (CST)
X-RM-TRANSID:2ee96b1fa77cec6-007b5
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b1fa772188-d70ea;
	Mon, 14 Dec 2026 16:23:24 +0800 (CST)
X-RM-TRANSID:2ee46b1fa772188-d70ea
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 3/3] virtio_net: keep the XDP program across suspend
Date: Mon, 14 Dec 2026 00:23:11 -0800
Message-ID: <20261214082314.15115-4-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com>
References: <20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com>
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

virtnet_freeze() drops the XDP program with the receive queues, and
virtnet_restore() never installs it again. After resume packets bypass
the program, so e.g. an XDP_DROP filter stops dropping. Detaching it
then leaves vi->xdp_enabled set, and "ethtool -K eth0 rx-gro-hw off"
fails with -EBUSY.

Keep a reference to the program at freeze and install it on all queues
before the device is opened at restore, clearing the guest offloads the
reset turned back on. A detach while suspended drops the kept program
and attach is refused. If restore fails, release the program, and
remove it from the queues before they are freed.

Found by code review and reproduced in QEMU. With the fix, XDP_DROP
still drops and XDP_PASS still sees every packet after resume, and
rx-gro-hw can be turned off after detaching.

Fixes: f600b6905015 ("virtio_net: Add XDP support")
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/virtio_net.c | 69 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 66 insertions(+), 3 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 2e854fd7f8b7..769b2a3c3c81 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -401,6 +401,9 @@ struct virtnet_info {
 	/* xdp_queue_pairs may be 0, when xdp is already loaded. So add this. */
 	bool xdp_enabled;
 
+	/* XDP program kept across freeze/restore */
+	struct bpf_prog *frozen_xdp_prog;
+
 	/* VLAN IDs in the device filter table, added again after a reset */
 	unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
 
@@ -5812,6 +5815,34 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
 }
 
 static int init_vqs(struct virtnet_info *vi);
+static int virtnet_clear_guest_offloads(struct virtnet_info *vi);
+static void free_receive_bufs(struct virtnet_info *vi);
+
+static void virtnet_put_frozen_xdp(struct virtnet_info *vi)
+{
+	if (vi->frozen_xdp_prog) {
+		bpf_prog_put(vi->frozen_xdp_prog);
+		vi->frozen_xdp_prog = NULL;
+	}
+}
+
+static void virtnet_restore_xdp(struct virtnet_info *vi)
+{
+	struct bpf_prog *prog = vi->frozen_xdp_prog;
+	int i;
+
+	if (!prog)
+		return;
+
+	vi->frozen_xdp_prog = NULL;
+	bpf_prog_add(prog, vi->max_queue_pairs - 1);
+	for (i = 0; i < vi->max_queue_pairs; i++)
+		rcu_assign_pointer(vi->rq[i].xdp_prog, prog);
+
+	/* The reset turned the guest offloads back on */
+	if (virtnet_clear_guest_offloads(vi))
+		netdev_warn(vi->dev, "Failed to disable guest offloads for XDP\n");
+}
 
 static void virtnet_restore_vlans(struct virtnet_info *vi)
 {
@@ -5832,7 +5863,7 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
 	err = init_vqs(vi);
 	if (err)
-		return err;
+		goto err_put_xdp;
 
 	err = virtnet_create_page_pools(vi);
 	if (err)
@@ -5844,12 +5875,13 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
 	virtnet_send_mac_address(vi, vi->dev->dev_addr);
 	virtnet_restore_vlans(vi);
+	virtnet_restore_xdp(vi);
 
 	if (netif_running(vi->dev))
 		err = virtnet_open(vi->dev);
 	rtnl_unlock();
 	if (err)
-		goto err_destroy_pools;
+		goto err_free_bufs;
 
 	netif_tx_lock_bh(vi->dev);
 	netif_device_attach(vi->dev);
@@ -5858,7 +5890,10 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 	enable_rx_mode_work(vi);
 	return 0;
 
-err_destroy_pools:
+err_free_bufs:
+	/* Drop the XDP program first, so ndo_xdp_xmit() stops using the queues */
+	free_receive_bufs(vi);
+	synchronize_net();
 	virtio_reset_device(vdev);
 	free_unused_bufs(vi);
 	virtnet_destroy_page_pools(vi);
@@ -5868,6 +5903,10 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 err_del_vqs:
 	virtio_reset_device(vdev);
 	virtnet_del_vqs(vi);
+err_put_xdp:
+	rtnl_lock();
+	virtnet_put_frozen_xdp(vi);
+	rtnl_unlock();
 	return err;
 }
 
@@ -6111,6 +6150,21 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 	u16 xdp_qp = 0, curr_qp;
 	int i, err;
 
+	/* Suspended: the queues are gone, only forget the program */
+	if (vi->frozen_xdp_prog) {
+		if (prog) {
+			NL_SET_ERR_MSG_MOD(extack, "Device is suspended");
+			return -EBUSY;
+		}
+		virtnet_put_frozen_xdp(vi);
+		vi->curr_queue_pairs -= vi->xdp_queue_pairs;
+		vi->xdp_queue_pairs = 0;
+		netif_set_real_num_rx_queues(dev, vi->curr_queue_pairs);
+		xdp_features_clear_redirect_target(dev);
+		vi->xdp_enabled = false;
+		return 0;
+	}
+
 	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS)
 	    && (virtio_has_feature(vi->vdev, VIRTIO_NET_F_GUEST_TSO4) ||
 	        virtio_has_feature(vi->vdev, VIRTIO_NET_F_GUEST_TSO6) ||
@@ -7277,6 +7331,7 @@ static void virtnet_remove(struct virtio_device *vdev)
 	net_failover_destroy(vi->failover);
 
 	remove_vq_common(vi);
+	virtnet_put_frozen_xdp(vi);
 
 	free_netdev(vi->dev);
 }
@@ -7287,6 +7342,14 @@ static __maybe_unused int virtnet_freeze(struct virtio_device *vdev)
 
 	virtnet_cpu_notif_remove(vi);
 	virtnet_freeze_down(vdev);
+
+	/* remove_vq_common() drops the XDP program, keep it for restore */
+	rtnl_lock();
+	vi->frozen_xdp_prog = rtnl_dereference(vi->rq[0].xdp_prog);
+	if (vi->frozen_xdp_prog)
+		bpf_prog_inc(vi->frozen_xdp_prog);
+	rtnl_unlock();
+
 	remove_vq_common(vi);
 
 	return 0;
-- 
2.43.0



