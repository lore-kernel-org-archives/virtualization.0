Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965206;
	b=FpDEJO5PQS8R2zFrq7NKBsRn1RiaGjajdnZuUyck8SMMBiATu5OLmeew8cr0HceE+1H1
	 yjHqYzKEP8v9WFpqt2gTynf+9HT8kKJi0LQD10bQTIsQ8zoKsOn2Nal8/3S2PRkg+q5y3
	 jn/uWozPZR+QfEwrFZ3YW8GgkP3HiOaLv0ZV/9dqMkL18Dc4fHszLqIBFKSD9zyRpepkA
	 +G0EzqooCRQ8pimHmX5L7K4pU7QZxatRMQKX8csRl+2dtq4VZ7fuut6UJLJrkcqZ1A/xF
	 dKvpBPJ1z0NEeNjwkHGjrUquBgHe+lr0sPeG+pWBXqYIpgpNpgDsNORHIrzaIhs6A2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965206;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mbdJgIMegGRatJLRX20RyW3aiAett+ODALp9jCT7KIw=;
	b=f2chs8zT/fcXIqfDZoSpWeXmPVK0t5mu5MxDI/LHEDHyI4CtxM1GrLrQqenAV4Gys9HS
	 wbLcFc0X3i51ee/y2LZbL46k33sGL7DiM+RREzcJJbWKTZc+bmjByFlGzE9ma13++5yV6
	 hJCWbdoKKj9G4syTGxQASX8xEDOFGlhOI5CTiXMfj9ML3gvPFtr1H915GXWaDrwWJZRL2
	 hh23Gd07EoMe2VPAqj2KSTU5OF1I4EkCNrXZNTGOsl8KjtlaL5yh1JH0QNsyC/1GhKi3i
	 0m6WKa+VbPcnrJtIMz+oc+013x8pT9ZJfQkr7pEeBVg9NDDicSAI+kVkmVbpj6RFJzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=YTmA4k8m;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02DC7606A687
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 05:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02DC7606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=YTmA4k8m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=YTmA4k8mZG4In1uHk7h3K4VRZY4rw5dg+NSuyQ0AcMBleuktrqnysdDaMu3IZeIeaUXDUgIV6lz2V
	 OKnBq+3X2V1FnkDtQxOxdqTYW+hwrMdADmIk6zux2ZwmU72xWNEwhOR8Zvp4lt4BysE+gP1DmDIxIh
	 bYoneqD8hOCONMhg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b1b8353fe0-1e3dd;
	Fri, 11 Dec 2026 13:00:03 +0800 (CST)
X-RM-TRANSID:2ee26b1b8353fe0-1e3dd
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b1b8337814-a417e;
	Fri, 11 Dec 2026 13:00:03 +0800 (CST)
X-RM-TRANSID:2ee76b1b8337814-a417e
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
Subject: [PATCH net 2/2] virtio_net: restore the VLAN filter table on resume
Date: Thu, 10 Dec 2026 20:59:32 -0800
Message-ID: <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com>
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

Suspend resets the device, which empties its VLAN filter table.
virtnet_restore() doesn't add the VLAN IDs again, so once promiscuous
mode is off the device drops all tagged packets.

Add the VLAN IDs again with vlan_for_each() before the queues are
enabled.

Found by code review and reproduced in QEMU without kernel changes:

  ip link set eth0 up
  ip link add link eth0 name eth0.100 type vlan id 100
  ip link set eth0.100 up
  rtcwake -m freeze -s 3

After resume, ARP requests on VLAN 100 got no reply and query-rx-filter
showed an empty table. With the fix all are answered and the table is
the same as before suspend, also when eth0 is down during suspend. Also
tested with S3 and hibernation. The virtio_net selftest passes.

Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to support S4")
Cc: stable@vger.kernel.org
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/virtio_net.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index da6dd52c58ed..332d2b6a0bbd 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -4020,6 +4020,13 @@ static int virtnet_vlan_rx_kill_vid(struct net_device *dev,
 	return 0;
 }
 
+static int virtnet_restore_vid(struct net_device *vdev, int vid, void *arg)
+{
+	struct virtnet_info *vi = arg;
+
+	return virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), vid);
+}
+
 static void virtnet_clean_affinity(struct virtnet_info *vi)
 {
 	int i;
@@ -5825,8 +5832,12 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
 	rtnl_lock();
 
-	/* The reset reverted the MAC address to the device's default. */
+	/* The reset reverted the MAC address to the device's default and
+	 * emptied the VLAN filter table.
+	 */
 	virtnet_send_mac_address(vi, vi->dev->dev_addr);
+	if (vi->dev->features & NETIF_F_HW_VLAN_CTAG_FILTER)
+		vlan_for_each(vi->dev, virtnet_restore_vid, vi);
 
 	if (netif_running(vi->dev))
 		err = virtnet_open(vi->dev);
-- 
2.43.0



