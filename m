Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513923;
	b=A7iJEq1xEadXdmKaYadVAd7gGxxHFaDZntdOKHMMyz0NcPY76AFOuPRkVVk0iwDeiFgg
	 kX+QVLv6PNyhBoNyF3fvLVa/5u1ZO7M1WFq++pr4LIfgpVt4xeLmAy5Rgx18NmtFCACsL
	 BNFCDYRAXfuN4jsWIsDYnkJc9WqLJBbgd7dZfhfihYivA4nIuKLbUpDBoxSuAf8fttuGa
	 OZgICSHrQ5bdOnzR04M/qYl5DFEcxLH+H2CQlORzzxpVdo3KXUg8DT+JL0A937iG9nT01
	 NSOqz2RSFWNDhlg5KdiQ7bZIfYF4EtSHH8GO+y2d7VIAl+9nSxQyEW4dWsezM3csspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513923;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4ZtIQd36HPSwWdk4ysR03M79AAwVo9RvaxWJY2JCXgE=;
	b=Fhw5ExjshjPFXXcGafSnbWcPx2fEggR4UkDTort3TlqZjRZKdHRrrg577w2sPJEgIKPd
	 r2LpWvVB1h2zV8hzLgqSyx7ZKEYzKBiFgeuco+sk6QSObK5oTPzBjNngDqkU6KSpzgAXI
	 F6g90JxpT+b9UkvMg4qKJprD4cVkEL9zxx2YjUmk9YnYJnVtFH27/cEuQdk/Ots9z/xlx
	 IzXOwhwI7CG13sAqP+zvmYvpX1KZKo6ueHNPJpIgnj5ujQnSqboYBfVr6OfjpPCWjlHAx
	 u3UHBde9+LTd0hZLBbfCDXitakPTpIUt4oofs8gYokHVz8p/eRnYQiwDlSJOVwt3VHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=N9VCzFNZ;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F9D4606A69F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 03:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F9D4606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=N9VCzFNZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=N9VCzFNZpLEMT/hDwuKlhpBcg1iOiCA7/DCSKuhxEVEm5sFhw6BsU9MaKF8ea5UauJniGGHp2t9cI
	 1GME/SMizyMcCTqv7JjRgqbzUBvuiutcQHiGWfnPb8TEDsiePs4pgV9tBae40+g0cPdXD+mAynsVFc
	 rVIyyhFVKMiQDy7Q=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b3324f9eee-4a695;
	Tue, 29 Dec 2026 11:11:54 +0800 (CST)
X-RM-TRANSID:2ee36b3324f9eee-4a695
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b3324f2955-96782;
	Tue, 29 Dec 2026 11:11:53 +0800 (CST)
X-RM-TRANSID:2ee76b3324f2955-96782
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
	Kees Cook <kees@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v7 2/2] virtio_net: restore the VLAN filter table on resume
Date: Mon, 28 Dec 2026 19:11:47 -0800
Message-ID: <20261229031147.4958-3-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229031147.4958-1-yanhaishuang@cmss.chinamobile.com>
References: <20261229031147.4958-1-yanhaishuang@cmss.chinamobile.com>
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

Suspend resets the device, emptying its VLAN filter table, and
virtnet_restore() doesn't re-add the VLAN IDs, so the device drops tagged
packets once promiscuous mode is off.

Track the IDs added through ndo_vlan_rx_add_vid() in a bitmap allocated at
probe and re-add them before the device is opened. The core VLAN list
can't be used: it is only pushed through 8021q.ko, which a VLAN-filtering
bridge doesn't load, and it also holds 802.1ad IDs that virtio_net never
sees.

Found by code review, reproduced in QEMU: after an s2idle cycle ARP on
VLAN 100 got no reply; with the fix all are answered, also with S3 and
hibernation.

Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to support S4")
Cc: stable@vger.kernel.org
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/virtio_net.c | 51 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 1fab45cd8c5d..f7e1d926446b 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -475,6 +475,9 @@ struct virtnet_info {
 
 	struct virtio_net_rss_config_hdr *rss_hdr;
 
+	/* VLAN IDs requested by the stack, sent again after a device reset */
+	unsigned long *active_vlans;
+
 	/* Must be last as it ends in a flexible-array member. */
 	TRAILING_OVERLAP(struct virtio_net_rss_config_trailer, rss_trailer, hash_key_data,
 		u8 rss_hash_key_data[NETDEV_RSS_KEY_LEN];
@@ -3998,6 +4001,7 @@ static int virtnet_vlan_rx_add_vid(struct net_device *dev,
 	if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
 				  VIRTIO_NET_CTRL_VLAN_ADD, &sg))
 		dev_warn(&dev->dev, "Failed to add VLAN ID %d.\n", vid);
+	set_bit(vid, vi->active_vlans);
 	return 0;
 }
 
@@ -4008,6 +4012,8 @@ static int virtnet_vlan_rx_kill_vid(struct net_device *dev,
 	__virtio16 *_vid __free(kfree) = NULL;
 	struct scatterlist sg;
 
+	clear_bit(vid, vi->active_vlans);
+
 	_vid = kzalloc_obj(*_vid);
 	if (!_vid)
 		return -ENOMEM;
@@ -5824,6 +5830,39 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
 
 static int init_vqs(struct virtnet_info *vi);
 
+static void virtnet_restore_vlans(struct virtnet_info *vi)
+{
+	struct scatterlist sg;
+	bool failed = false;
+	__virtio16 *_vid;
+	unsigned int vid;
+
+	if (!vi->active_vlans || bitmap_empty(vi->active_vlans, VLAN_N_VID))
+		return;
+
+	_vid = kzalloc_obj(*_vid);
+	if (!_vid) {
+		netdev_warn(vi->dev, "Failed to restore the VLAN filter table\n");
+		return;
+	}
+	sg_init_one(&sg, _vid, sizeof(*_vid));
+
+	for_each_set_bit(vid, vi->active_vlans, VLAN_N_VID) {
+		*_vid = cpu_to_virtio16(vi->vdev, vid);
+		if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
+					  VIRTIO_NET_CTRL_VLAN_ADD, &sg))
+			failed = true;
+		if (virtqueue_is_broken(vi->cvq)) {
+			failed = true;
+			break;
+		}
+	}
+	kfree(_vid);
+
+	if (failed)
+		netdev_warn(vi->dev, "Failed to restore the VLAN filter table\n");
+}
+
 static int virtnet_restore_up(struct virtio_device *vdev)
 {
 	struct virtnet_info *vi = vdev->priv;
@@ -5839,6 +5878,9 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
 	virtio_device_ready(vdev);
 
+	/* The device is detached, so active_vlans can't change */
+	virtnet_restore_vlans(vi);
+
 	rtnl_lock();
 
 	virtnet_send_mac_address(vi, vi->dev->dev_addr);
@@ -7067,6 +7109,15 @@ static int virtnet_probe(struct virtio_device *vdev)
 		vi->curr_queue_pairs = num_online_cpus();
 	vi->max_queue_pairs = max_queue_pairs;
 
+	if (virtio_has_feature(vdev, VIRTIO_NET_F_CTRL_VLAN)) {
+		vi->active_vlans = devm_bitmap_zalloc(&vdev->dev, VLAN_N_VID,
+						      GFP_KERNEL);
+		if (!vi->active_vlans) {
+			err = -ENOMEM;
+			goto free;
+		}
+	}
+
 	/* Allocate/initialize the rx/tx queues, and invoke find_vqs */
 	err = init_vqs(vi);
 	if (err)
-- 
2.43.0



