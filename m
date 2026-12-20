Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771695;
	b=sDY9qxfN0gBClTnu4y7mNIAEcnejZ+2PPkXTVnDd/DYDay4R1yf3+HMnva/3pAK66yOX
	 W6L863vooAhpuN9UqQA2Y9OmL4lXMwNazQS9dUJ7e+1qJuozjCO9r0SM+1FGEm+IyADU+
	 9sAraZT5osxalJtxn40S9335gmoboKVYyKlDrdfLvMNP4ZOWJDgkIROP7+stuLa3vKBVo
	 YFO54NQ3a/yS2hnU/gYBp4Sda0+c2UxT2dWpOih2B7QEwY1LeF2h/zlIN1hvsDPP10gDT
	 +auZwvoZE3MNSJtNSEAWY7ZoUDK9XW0VhBEytTja1LkfKeGqNQwInDkK4l98IuBRzdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771695;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=I5ObyFGaVPhz0TcS8FSrpdAnp+5hZ41oVZNGZnlTKAk=;
	b=S4o6ovuS9OngG8F3/V3JljTYPU+TPkwhLcWNYT2TKe42NUsQ7h3oJgMmoho9cky5GAm7
	 uHy7EQCdMJJiSkIssTyqWhLUk1W4y6wOfZsGJrG9xxptREZJ/+qDu4qHuGDq5EQHFfCon
	 4cS5bC6Xnz32Kd76Dim8fioSvdcxY7FOVdYCqFBPziEqUUhkaqmSZQp/Izra8o5xAubyH
	 KuRlqWrvs/yCNmAlWxT1e3KY3awjyacx4otqWzlqGyyvIsrSZ0gVnWQKUbjbx1yQM+zN4
	 jBmgUTs4LkblvYB5yVfN5KGmsaQxrbvps2PVqe/7vveAGVsRa0JPSM2noDXtKBPwR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=QYNHgJ08;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D721606A332
	for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 13:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D721606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=QYNHgJ08
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=QYNHgJ08toPBs3lrnbpbAg5xfjsiH7JTj5sm/KinfFcHOPXITufbhVrClTVuaBINPsn/tMt4b9oYU
	 8xqALAWxbyikiO8n3++shzdFnYnNFQOYxf6161wSdyarfU74VL7BB41zz5tlzbRCjXr6NtKIQgFEg7
	 td3UqWZYTbbytG1E=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b27d1a422b-0f1bb;
	Sun, 20 Dec 2026 21:01:25 +0800 (CST)
X-RM-TRANSID:2ee16b27d1a422b-0f1bb
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b27d18ee6d-ce0af;
	Sun, 20 Dec 2026 21:01:25 +0800 (CST)
X-RM-TRANSID:2ee46b27d18ee6d-ce0af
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
Subject: [PATCH net v4 2/3] virtio_net: restore the VLAN filter table on resume
Date: Sun, 20 Dec 2026 05:01:02 -0800
Message-ID: <20261220130103.12506-3-yanhaishuang@cmss.chinamobile.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suspend resets the device, emptying its VLAN filter table, and
virtnet_restore() doesn't re-add the VLAN IDs, so the device drops tagged
packets once promiscuous mode is off.

Track the IDs added through ndo_vlan_rx_add_vid() and re-add them before
the queues are enabled. The core VLAN list can't be used: it is only
pushed through 8021q.ko, which a VLAN-filtering bridge doesn't load, and
it also holds 802.1ad IDs that virtio_net never sees.

Found by code review, reproduced in QEMU: after an s2idle cycle ARP on
VLAN 100 got no reply; with the fix all are answered.

Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to support S4")
Cc: stable@vger.kernel.org
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Tested-by: Kees Cook <kees@kernel.org>
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/virtio_net.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index cb336f9cc5b3..99d74e66d3ee 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -473,6 +473,9 @@ struct virtnet_info {
 
 	struct virtio_net_rss_config_hdr *rss_hdr;
 
+	/* VLAN IDs in the device filter table, added again after a reset */
+	unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
+
 	/* Must be last as it ends in a flexible-array member. */
 	TRAILING_OVERLAP(struct virtio_net_rss_config_trailer, rss_trailer, hash_key_data,
 		u8 rss_hash_key_data[NETDEV_RSS_KEY_LEN];
@@ -3996,6 +3999,7 @@ static int virtnet_vlan_rx_add_vid(struct net_device *dev,
 	if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
 				  VIRTIO_NET_CTRL_VLAN_ADD, &sg))
 		dev_warn(&dev->dev, "Failed to add VLAN ID %d.\n", vid);
+	set_bit(vid, vi->active_vlans);
 	return 0;
 }
 
@@ -4006,6 +4010,8 @@ static int virtnet_vlan_rx_kill_vid(struct net_device *dev,
 	__virtio16 *_vid __free(kfree) = NULL;
 	struct scatterlist sg;
 
+	clear_bit(vid, vi->active_vlans);
+
 	_vid = kzalloc_obj(*_vid);
 	if (!_vid)
 		return -ENOMEM;
@@ -5807,6 +5813,15 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
 
 static int init_vqs(struct virtnet_info *vi);
 
+static void virtnet_restore_vlans(struct virtnet_info *vi)
+{
+	unsigned int vid;
+
+	for_each_set_bit(vid, vi->active_vlans, VLAN_N_VID)
+		if (virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), vid))
+			netdev_warn(vi->dev, "Failed to restore VLAN ID %u\n", vid);
+}
+
 static int virtnet_restore_up(struct virtio_device *vdev)
 {
 	struct virtnet_info *vi = vdev->priv;
@@ -5825,6 +5840,7 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 	rtnl_lock();
 
 	virtnet_send_mac_address(vi, vi->dev->dev_addr);
+	virtnet_restore_vlans(vi);
 
 	if (netif_running(vi->dev))
 		err = virtnet_open(vi->dev);
-- 
2.43.0



