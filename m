Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965201;
	b=nrlHtacq8SjBOGorHA0iQlqz/8WPQr4XkR+FqNhFjK74oEaOsah0uksg5D2GrNHAhXsS
	 cHC12ChTJ+Y84Y3ruWDSGekANdXXb3Zyqia8O4/tG5H6+u3byeGAOv+GCaxNR9LwOLhop
	 Y8cnsQZH4spTajdTmcEsTEOiCx/TtbqAqHUci8uLpuj3GkUiBnWba7+LQx1caHXbYuLJX
	 Hb632Z/kIGv/dpEn1JRq8e50T2SHRUMSn88wGZ2XElg+6RJpfLGtCfw8klwWek8GDkj+N
	 MZhoPugzF4rNhcO0EmufspL09VjiEjxIz4aD8FL6et5wPizN75usjdw2g3/H+GEdEDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965201;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eQuR7/9SpNfU0lRF8R7DNlUGzdTHYmGN2ztRLO0FgME=;
	b=UpQT6dsTVcf6ByFTJWwE2gEDEYLRJFkGp72Z88nTIhSSss/zJI+ho50Ln45I6QYh+3Tp
	 /eWIz3kczfydSlucF+iFPMvaHJTeJmUR0HGpvtW6Q2eNFiXoUm5XJFE8YoUHi/r4VGnRZ
	 2B7kjfsHWao8fUtrErYPXrqnBtTMSxA0afl2Vqz5B1GXkulNIzPID1wM5AyPL4KOWApe6
	 VoiClw/dDU7DXawxGEvno4bkZHd/2DQxTqUpq55cwn3mhG2xkVlqWd1qILNfZ5UlyQSK+
	 iD2RHqKdOG/gp30HpGvM6gSOBcJh5b070P/sjfeSCicVD7ampFK7B9fujFkHWfZtOFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="PHQh/XCa";
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B6A4606A32F
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 05:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B6A4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=PHQh/XCa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=PHQh/XCaFR3UarDqDSHCUb9mVCZtVhOeZRQDX15VsSEnbZ87ib7j01iCSay7p7Ognn+ixkrDAeH/j
	 0sUwJfXfLFlBAqaRmLqEdXEA8K9J8HASnResCsDix341kWPJVSNQkgtwSkzBqAQ9qYusv3d4DnhQzE
	 1zMv5vK8ElZOMDkg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b1b834c299-e3023;
	Fri, 11 Dec 2026 12:59:58 +0800 (CST)
X-RM-TRANSID:2ee76b1b834c299-e3023
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b1b8337814-a4176;
	Fri, 11 Dec 2026 12:59:58 +0800 (CST)
X-RM-TRANSID:2ee76b1b8337814-a4176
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
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net 1/2] virtio_net: restore the MAC address on resume
Date: Thu, 10 Dec 2026 20:59:31 -0800
Message-ID: <20261211045934.3948-2-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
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

Suspend resets the device, which puts its MAC address back to the
default. virtnet_restore() doesn't send the address set by the user
again, so the device filters on the wrong one and drops unicast packets
for the interface.

Since commit 123470748205 ("virtio_net: atomically disable rx mode
work") this shows up right after resume. Before, a device that comes out
of reset in promiscuous mode, like QEMU's, hid it until the next rx mode
update.

Send the address again before the queues are enabled. Move the code that
does this out of virtnet_set_mac_address() so that both can use it.

Found by code review and reproduced in QEMU without kernel changes:

  ip link set eth0 address 02:11:22:33:44:55
  ip link set eth0 up
  rtcwake -m freeze -s 3

After resume, unicast ARP requests to the new address got no reply and
query-rx-filter showed the default MAC. With the fix all are answered.
Also tested with S3 and hibernation, and with legacy devices with and
without VIRTIO_NET_F_CTRL_MAC_ADDR. The virtio_net selftest passes.

Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to support S4")
Cc: stable@vger.kernel.org
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/virtio_net.c | 65 ++++++++++++++++++++++++----------------
 1 file changed, 39 insertions(+), 26 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 1cd64f9e12e7..da6dd52c58ed 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -3667,45 +3667,55 @@ static bool virtnet_send_command(struct virtnet_info *vi, u8 class, u8 cmd,
 	return virtnet_send_command_reply(vi, class, cmd, out, NULL);
 }
 
-static int virtnet_set_mac_address(struct net_device *dev, void *p)
+/* addr must be suitable for DMA */
+static int virtnet_send_mac_address(struct virtnet_info *vi, const u8 *addr)
 {
-	struct virtnet_info *vi = netdev_priv(dev);
 	struct virtio_device *vdev = vi->vdev;
-	int ret;
-	struct sockaddr *addr;
 	struct scatterlist sg;
 
-	if (virtio_has_feature(vi->vdev, VIRTIO_NET_F_STANDBY))
-		return -EOPNOTSUPP;
-
-	addr = kmemdup(p, sizeof(*addr), GFP_KERNEL);
-	if (!addr)
-		return -ENOMEM;
-
-	ret = eth_prepare_mac_addr_change(dev, addr);
-	if (ret)
-		goto out;
-
 	if (virtio_has_feature(vdev, VIRTIO_NET_F_CTRL_MAC_ADDR)) {
-		sg_init_one(&sg, addr->sa_data, dev->addr_len);
+		sg_init_one(&sg, addr, ETH_ALEN);
 		if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_MAC,
 					  VIRTIO_NET_CTRL_MAC_ADDR_SET, &sg)) {
 			dev_warn(&vdev->dev,
 				 "Failed to set mac address by vq command.\n");
-			ret = -EINVAL;
-			goto out;
+			return -EINVAL;
 		}
 	} else if (virtio_has_feature(vdev, VIRTIO_NET_F_MAC) &&
 		   !virtio_has_feature(vdev, VIRTIO_F_VERSION_1)) {
 		unsigned int i;
 
 		/* Naturally, this has an atomicity problem. */
-		for (i = 0; i < dev->addr_len; i++)
+		for (i = 0; i < ETH_ALEN; i++)
 			virtio_cwrite8(vdev,
 				       offsetof(struct virtio_net_config, mac) +
-				       i, addr->sa_data[i]);
+				       i, addr[i]);
 	}
 
+	return 0;
+}
+
+static int virtnet_set_mac_address(struct net_device *dev, void *p)
+{
+	struct virtnet_info *vi = netdev_priv(dev);
+	int ret;
+	struct sockaddr *addr;
+
+	if (virtio_has_feature(vi->vdev, VIRTIO_NET_F_STANDBY))
+		return -EOPNOTSUPP;
+
+	addr = kmemdup(p, sizeof(*addr), GFP_KERNEL);
+	if (!addr)
+		return -ENOMEM;
+
+	ret = eth_prepare_mac_addr_change(dev, addr);
+	if (ret)
+		goto out;
+
+	ret = virtnet_send_mac_address(vi, addr->sa_data);
+	if (ret)
+		goto out;
+
 	eth_commit_mac_addr_change(dev, p);
 	ret = 0;
 
@@ -5813,13 +5823,16 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
 	virtio_device_ready(vdev);
 
-	if (netif_running(vi->dev)) {
-		rtnl_lock();
+	rtnl_lock();
+
+	/* The reset reverted the MAC address to the device's default. */
+	virtnet_send_mac_address(vi, vi->dev->dev_addr);
+
+	if (netif_running(vi->dev))
 		err = virtnet_open(vi->dev);
-		rtnl_unlock();
-		if (err)
-			goto err_destroy_pools;
-	}
+	rtnl_unlock();
+	if (err)
+		goto err_destroy_pools;
 
 	netif_tx_lock_bh(vi->dev);
 	netif_device_attach(vi->dev);
-- 
2.43.0



