Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018709;
	b=MierHnpH5oOx7x7awzqTPFf4vIvJhLaTT+76b53r7TkA7zu9Sy/ASFUDgomT69kPwCPm
	 or7EbAS1EGdnfkeuF3sMT+UEVKy03ouHbHg+HxuDGNpVTJkfuAsLlvNoBB0kRD/gMW6BC
	 X5epRFbCmU6gNiGVM7fmJMfJaI8VJ8uMtqcUDJF/VJwlC9xpJdygHNxW2JHMkJMWSD2uk
	 DsRpyivnYFBcPcNT6t/omNNb2S17o8ixIJclE9t64TS7qkF2Ap9llskeEUe8wPASgXXDE
	 e84Cr4Gda7Va+APsWvqbSTqOVhMu3NaCG7+gZVWrfEO9u8h9xlr7qyONkUgzsBbgwmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018709;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8wCL2RbBydDuntwvNFzss+q41AE0kStgtLklyFqcev8=;
	b=Jm2tiBXTXfK6o5PxbdEu1+vpiLviq6yJDqyN7ltv57ZfrVy3CjDn9d6WVpBsX9whEjoO
	 TQPX0Tt+OVNdOEEpXqnGVDQ2JiULx6v8IDtSqRKNwc+emid1g6Ea4fZRcQpzzbxUBokI1
	 9rLBg7Ddv2+wMjgh3vTpfSMYqcFdkEyln1txrYfMrdL/j94y2kJYXiSkgJZe+wRRKbMoL
	 oVd2h1CoF1jrKWM157xO+qr7qTfdts/XJhW4eKHVwT7rU54uM7XeGjN0KRtWz7T6brc3T
	 B7aIWuRAzO7t0fZ3iMwETGPy5jgZIkUSKClyB0okIK/HSoAb8HQgKVmUAayqo+y1DVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ECEisIY9;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB1C2606A6A2
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 09:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB1C2606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ECEisIY9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=ECEisIY9S6BRMxNbETmXgAY8MwzswRKQBeVHMT/D6WObEtpMbnufzjcwMKIILO5IPekxR/CTd8sft
	 YDDsTrw1SHs9zQxDb1G4eKR6DoncU/yhNEKvFJE9CwvZm0FOR/hkQABBVw7HXcpJAYWTL0NU7spVRj
	 ADP2WHvCRdDtj6k8=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b2b966c5ca-56425;
	Wed, 23 Dec 2026 17:37:52 +0800 (CST)
X-RM-TRANSID:2ee96b2b966c5ca-56425
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr10-12010 (RichMail) with SMTP id 2eea6b2b9665cbf-802e8;
	Wed, 23 Dec 2026 17:37:51 +0800 (CST)
X-RM-TRANSID:2eea6b2b9665cbf-802e8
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
Subject: [PATCH net v5 2/3] virtio_net: restore the VLAN filter table on resume
Date: Wed, 23 Dec 2026 01:37:43 -0800
Message-ID: <20261223093744.5708-3-yanhaishuang@cmss.chinamobile.com>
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

Suspend resets the device, emptying its VLAN filter table, and
virtnet_restore() doesn't re-add the VLAN IDs, so the device drops tagged
packets once promiscuous mode is off.

Track the IDs added through ndo_vlan_rx_add_vid() in a bitmap allocated at
probe and re-add them before the queues are enabled, stopping early if the
control queue breaks. The core VLAN list can't be used: it is only pushed
through 8021q.ko, which a VLAN-filtering bridge doesn't load, and it also
holds 802.1ad IDs that virtio_net never sees.

Found by code review, reproduced in QEMU: after an s2idle cycle ARP on
VLAN 100 got no reply; with the fix all are answered.

Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to support S4")
Cc: stable@vger.kernel.org
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/virtio_net.c | 43 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index cb336f9cc5b3..3885eb95dc66 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -473,6 +473,9 @@ struct virtnet_info {
 
 	struct virtio_net_rss_config_hdr *rss_hdr;
 
+	/* VLAN IDs in the device filter table, added again after a reset */
+	unsigned long *active_vlans;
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
@@ -5807,6 +5813,33 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
 
 static int init_vqs(struct virtnet_info *vi);
 
+static void virtnet_restore_vlans(struct virtnet_info *vi)
+{
+	__virtio16 *_vid __free(kfree) = NULL;
+	struct scatterlist sg;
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
+		if (virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
+					 VIRTIO_NET_CTRL_VLAN_ADD, &sg))
+			continue;
+		netdev_warn(vi->dev, "Failed to restore VLAN ID %u\n", vid);
+		if (virtqueue_is_broken(vi->cvq))
+			break;
+	}
+}
+
 static int virtnet_restore_up(struct virtio_device *vdev)
 {
 	struct virtnet_info *vi = vdev->priv;
@@ -5825,6 +5858,7 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 	rtnl_lock();
 
 	virtnet_send_mac_address(vi, vi->dev->dev_addr);
+	virtnet_restore_vlans(vi);
 
 	if (netif_running(vi->dev))
 		err = virtnet_open(vi->dev);
@@ -7035,6 +7069,15 @@ static int virtnet_probe(struct virtio_device *vdev)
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



