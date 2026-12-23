Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018708;
	b=4XjFUQzQ0xdDeD48tbVvTZ56t7IksVC9qxf1r5ZJdfhD92GERUTHEVOHm2luDmBTGg2W
	 SUY3YkhB+/OJPcpzgluEWLheQyhxJ8qFxigcBGpeEy6tw1ccBTC8L+1X8zZA+g23+nBnf
	 h5PVWI+dYo/3xmNgWEYAJ9/OqWQDHgbo7DrkVcrkkiZn4jHyVFwGOwTtd0759gJXuhf1f
	 w1QpPeEDUKq3rv4CyCIFejFHbdg5Z/MZ3gbmLu/KGogqNzl1U/vcsFzcVdqyBx/vDYlCc
	 OK1qs7TdF3owuXMvP56aJE64F9iyGe82LGJVYbkvIJPvLMNWFKCuxOUbbXOEAYvxSWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018708;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8wPrTEAciGz9qaQkfRGLnMG9sOFf4QVfQAk40DPlLbI=;
	b=pLs6EwFD1PoQMIdqziZgAwSf4MJGWxcgeH0dvDNBf+3kFJ1lUX4evB1nwPXxuwz4GWD6
	 sk0xebngucHZ2e4ZlZl3WnMkNhNfhjDJxPrSpKCbiX33bIA4CjEcb5CrC3Vs671ytwYJV
	 NJ4yZFodIxU0rBH6bJEX87JdpAMqOjLT7JBKX44Guf+rOr2AIHqvgoXzOjZjW5Mbdv4Ci
	 wl+A2WIQLd31xhQqfRz2SITOSNiwuAC9sTS9b8Z/2O1H1F4qDiR9ryHJYAWICgDpKfOId
	 WqqbMEYsSbskS14vrCOSSAfYIhfm5jCYirwsbIi9q+HCvH8q8fI2qNWj3Z+CX8U2diw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="qGxmBTL/";
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EF01606A33D
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 09:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF01606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=qGxmBTL/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=qGxmBTL/1S19QG3Doag1Abl1UUO/2PNNMxqQ0yJa1lVIdK4wO5/oasxR+utDcbeTntDOS30iOlzmW
	 XnT7/vJC/KTfo7kWVFkoZYQYH8LiGt/a9gSwCzrxNfcvJIkgdd2EBtE+/FEe5KgqC10CGHvlskfxQf
	 PNjsTr6KcNjS3Jk0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b2b96702b5-2d32d;
	Wed, 23 Dec 2026 17:37:54 +0800 (CST)
X-RM-TRANSID:2ee16b2b96702b5-2d32d
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr10-12010 (RichMail) with SMTP id 2eea6b2b9665cbf-802ef;
	Wed, 23 Dec 2026 17:37:54 +0800 (CST)
X-RM-TRANSID:2eea6b2b9665cbf-802ef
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
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v5 3/3] virtio_net: keep the XDP program across suspend
Date: Wed, 23 Dec 2026 01:37:44 -0800
Message-ID: <20261223093744.5708-4-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093744.5708-1-yanhaishuang@cmss.chinamobile.com>
References: <20261223093744.5708-1-yanhaishuang@cmss.chinamobile.com>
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

virtnet_freeze() drops the XDP program with the receive queues and
virtnet_restore() never reinstalls it, so after resume packets bypass the
program (e.g. an XDP_DROP filter stops dropping). Detaching it then leaves
vi->xdp_enabled set, and "ethtool -K eth0 rx-gro-hw off" fails -EBUSY.

Keep a reference at freeze and install it on all queues before the device
is opened at restore, clearing the guest offloads the reset turned back
on. While the device is detached (suspended, or after a failed restore)
the queues are gone: ndo_xdp_xmit() returns -ENXIO, a detach only drops
the kept program, and an attach is refused. If restore fails, release the
program before the queues are freed.

Found by code review, reproduced in QEMU: with the fix XDP_DROP still
drops and XDP_PASS sees every packet after resume, and rx-gro-hw can be
turned off after detaching.

Fixes: f600b6905015 ("virtio_net: Add XDP support")
Cc: stable@vger.kernel.org
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/virtio_net.c | 100 ++++++++++++++++++++++++++++++++++++---
 1 file changed, 94 insertions(+), 6 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 3885eb95dc66..5a0a4ce3eb6b 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -401,6 +401,9 @@ struct virtnet_info {
 	/* xdp_queue_pairs may be 0, when xdp is already loaded. So add this. */
 	bool xdp_enabled;
 
+	/* XDP program kept across freeze/restore */
+	struct bpf_prog *frozen_xdp_prog;
+
 	/* I like... big packets and I cannot lie! */
 	bool big_packets;
 
@@ -1688,6 +1691,16 @@ static int virtnet_xdp_xmit(struct net_device *dev,
 	return ret;
 }
 
+static int virtnet_ndo_xdp_xmit(struct net_device *dev, int n,
+				struct xdp_frame **frames, u32 flags)
+{
+	/* The queues are freed while the device is suspended */
+	if (unlikely(!netif_device_present(dev)))
+		return -ENXIO;
+
+	return virtnet_xdp_xmit(dev, n, frames, flags);
+}
+
 static void put_xdp_frags(struct receive_queue *rq, struct xdp_buff *xdp)
 {
 	struct skb_shared_info *shinfo;
@@ -5812,6 +5825,36 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
 }
 
 static int init_vqs(struct virtnet_info *vi);
+static int virtnet_set_guest_offloads(struct virtnet_info *vi, u64 offloads);
+static void _free_receive_bufs(struct virtnet_info *vi);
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
+	/* The reset turned all guest offloads back on, whatever
+	 * vi->guest_offloads says, so clear them unconditionally.
+	 */
+	if (vi->guest_offloads_capable && virtnet_set_guest_offloads(vi, 0))
+		netdev_warn(vi->dev, "Failed to disable guest offloads for XDP\n");
+}
 
 static void virtnet_restore_vlans(struct virtnet_info *vi)
 {
@@ -5847,7 +5890,7 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
 	err = init_vqs(vi);
 	if (err)
-		return err;
+		goto err_put_xdp;
 
 	err = virtnet_create_page_pools(vi);
 	if (err)
@@ -5859,16 +5902,25 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
 	virtnet_send_mac_address(vi, vi->dev->dev_addr);
 	virtnet_restore_vlans(vi);
+	virtnet_restore_xdp(vi);
 
-	if (netif_running(vi->dev))
+	if (netif_running(vi->dev)) {
 		err = virtnet_open(vi->dev);
-	rtnl_unlock();
-	if (err)
-		goto err_destroy_pools;
+		if (err) {
+			/* Drop the XDP program before the queues are freed */
+			_free_receive_bufs(vi);
+			rtnl_unlock();
+			goto err_destroy_pools;
+		}
+	}
 
+	/* Attach under RTNL, so virtnet_xdp_set() never sees the device
+	 * absent while the queues are back in use.
+	 */
 	netif_tx_lock_bh(vi->dev);
 	netif_device_attach(vi->dev);
 	netif_tx_unlock_bh(vi->dev);
+	rtnl_unlock();
 
 	enable_rx_mode_work(vi);
 	return 0;
@@ -5883,6 +5935,10 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 err_del_vqs:
 	virtio_reset_device(vdev);
 	virtnet_del_vqs(vi);
+err_put_xdp:
+	rtnl_lock();
+	virtnet_put_frozen_xdp(vi);
+	rtnl_unlock();
 	return err;
 }
 
@@ -6126,6 +6182,25 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 	u16 xdp_qp = 0, curr_qp;
 	int i, err;
 
+	/* Suspended, or the restore failed: the queues are gone, only
+	 * forget the program.
+	 */
+	if (!netif_device_present(dev)) {
+		if (prog) {
+			NL_SET_ERR_MSG_MOD(extack, "Device is suspended");
+			return -EBUSY;
+		}
+		/* Let a running ndo_xdp_xmit() finish with the old counts */
+		synchronize_net();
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
@@ -6364,7 +6439,7 @@ static const struct net_device_ops virtnet_netdev = {
 	.ndo_vlan_rx_add_vid = virtnet_vlan_rx_add_vid,
 	.ndo_vlan_rx_kill_vid = virtnet_vlan_rx_kill_vid,
 	.ndo_bpf		= virtnet_xdp,
-	.ndo_xdp_xmit		= virtnet_xdp_xmit,
+	.ndo_xdp_xmit		= virtnet_ndo_xdp_xmit,
 	.ndo_xsk_wakeup         = virtnet_xsk_wakeup,
 	.ndo_features_check	= virtnet_features_check,
 	.ndo_get_phys_port_name	= virtnet_get_phys_port_name,
@@ -7301,6 +7376,7 @@ static void virtnet_remove(struct virtio_device *vdev)
 	net_failover_destroy(vi->failover);
 
 	remove_vq_common(vi);
+	virtnet_put_frozen_xdp(vi);
 
 	free_netdev(vi->dev);
 }
@@ -7311,6 +7387,18 @@ static __maybe_unused int virtnet_freeze(struct virtio_device *vdev)
 
 	virtnet_cpu_notif_remove(vi);
 	virtnet_freeze_down(vdev);
+
+	/* remove_vq_common() drops the XDP program, keep it for restore,
+	 * unless it was detached after the device was detached above.
+	 */
+	rtnl_lock();
+	if (vi->xdp_enabled) {
+		vi->frozen_xdp_prog = rtnl_dereference(vi->rq[0].xdp_prog);
+		if (vi->frozen_xdp_prog)
+			bpf_prog_inc(vi->frozen_xdp_prog);
+	}
+	rtnl_unlock();
+
 	remove_vq_common(vi);
 
 	return 0;
-- 
2.43.0



