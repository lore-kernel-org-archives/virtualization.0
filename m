Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771695;
	b=tQiSZna4fXMGoowqRM8dHu+/FcRaFQp+mDzfop6oma7ohJKz6RrJmkbytjH+9a6wH7GC
	 dfJ6p/WRceen/iu5VvMfhITAJ2CSdQfwoLn4mp3JHPtMkDH0i4lIepqCZMuZFcSXZpFj0
	 v7aLxjx9GxAiUKqUdd1NfRc73OirEpApQaXxcNZEDqGkA+Aj0TR0s/qS7L0c22zViwfw9
	 KS5ptGsBKj1qprrmfL4VFxd7yH8B9BkBUIdeVbXYETqeTxhJ3WrZBKADjWzC5cyxDzejC
	 cEXxDyRfZD/bB/GYkWcFUsNImjdWaQ8rHDliL94F1JrRplbpa7PlPjFHrTpsEGybs9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771695;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ekqJWcVZQGJ+Y14EkiiLTxzBnv8FRWMIFUFGbtLpMUk=;
	b=gk4VX8ZbeQ7P98hoKijcSXLIdoh58F5vKKgUpiAFBvYgZtKvN3kt6oCLMy3ofD68EFmA
	 zK7Wdqld/6QENkIRTRHjfd0MgRwrXUcjZCnB27y9eRqy9Dnk2vMbY834guYxNenDAGArh
	 DQUgeLxSMBBM1ElI1sAYXLyc0mYEM2JpheKcbVz4OGO9W4jjewsY9uElmPHUKHh+7PnpE
	 fNKLGDgEFBg6nqFYWqEK2Kgnb1a691OKfeqBcwOfMBQ3GmtBGuw5uUOpAYLCmzmGbGSrW
	 9uYiIXEtIlPm8PjBx/CaYpWyyJl2mSjNa6jfqygjcMY5cHf4F4xHrvA8JlPm/lnC9Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=z0uhr6Kc;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41670606A333
	for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 13:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41670606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=z0uhr6Kc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=z0uhr6Kc42qZQzqCFRWEz/HoRtrPZ13BeOVi3ztO5OGCsMSHAiqCO0xN3MyCHd8UcuC7GPbU1nAd4
	 SdXj6ZpKpca0TRNUxbAyVNQrP4iLG6PzRkekLumkKYZJEFlRhnQN17vH5I+D13PQfWLr0HpKbNhijR
	 XsopX/DCBOuHcpVI=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b27d1a522d-0f1bd;
	Sun, 20 Dec 2026 21:01:26 +0800 (CST)
X-RM-TRANSID:2ee16b27d1a522d-0f1bd
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b27d18ee6d-ce0b0;
	Sun, 20 Dec 2026 21:01:26 +0800 (CST)
X-RM-TRANSID:2ee46b27d18ee6d-ce0b0
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Kees Cook <kees@kernel.org>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	bpf@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v4 3/3] virtio_net: keep the XDP program across suspend
Date: Sun, 20 Dec 2026 05:01:03 -0800
Message-ID: <20261220130103.12506-4-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com>
References: <20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com>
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
on. A detach while suspended drops the kept program and refuses attach.
If restore fails, release the program, removing it from the queues before
they are freed.

Found by code review, reproduced in QEMU: with the fix XDP_DROP still
drops and XDP_PASS sees every packet after resume, and rx-gro-hw can be
turned off after detaching.

Fixes: f600b6905015 ("virtio_net: Add XDP support")
Cc: stable@vger.kernel.org
Tested-by: Kees Cook <kees@kernel.org>
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/virtio_net.c | 69 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 66 insertions(+), 3 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 99d74e66d3ee..4aea1d87f9c7 100644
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
@@ -5829,7 +5860,7 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
 	err = init_vqs(vi);
 	if (err)
-		return err;
+		goto err_put_xdp;
 
 	err = virtnet_create_page_pools(vi);
 	if (err)
@@ -5841,12 +5872,13 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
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
@@ -5855,7 +5887,10 @@ static int virtnet_restore_up(struct virtio_device *vdev)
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
@@ -5865,6 +5900,10 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 err_del_vqs:
 	virtio_reset_device(vdev);
 	virtnet_del_vqs(vi);
+err_put_xdp:
+	rtnl_lock();
+	virtnet_put_frozen_xdp(vi);
+	rtnl_unlock();
 	return err;
 }
 
@@ -6108,6 +6147,21 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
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
@@ -7274,6 +7328,7 @@ static void virtnet_remove(struct virtio_device *vdev)
 	net_failover_destroy(vi->failover);
 
 	remove_vq_common(vi);
+	virtnet_put_frozen_xdp(vi);
 
 	free_netdev(vi->dev);
 }
@@ -7284,6 +7339,14 @@ static __maybe_unused int virtnet_freeze(struct virtio_device *vdev)
 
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



