Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344625;
	b=mIzlZ33xg/ONMFABsxmg7MAajTYPH3twssdwwezTKwZndfGgxt8U8zanbHUaLdZ1dkSt
	 OgL/UVHu2ce9GpNOBCtN9pRQGhzt2ySTd2c7Dx9Diqe1DNCe4z9Nx4uTSJpSUgMZS179u
	 PA8jQSKtAA73r0CnTN8xPoPRlLuLrlagPg5QVCdi9zTyN7Bv/h432ap3sz22PLK92ZWAj
	 j9SYUyhqbD1BuN0ppQdVHCNRAbXFTZxbIGbCQvsmrKvzPK17XBbIfdTUlbGxh2Cx6vSuw
	 no04Uw93cEp1Gihgj4HnUVEdjGru2rTlN1Wg8CJF6Q31z5HdVjxIAK4fZpQfwW2dqgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344625;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ipjJW2LraRR4WTBdeZIigWzIR2ApCsl0SMJl0sBvdck=;
	b=hqMbcodZPLBi0UyB3eui5NNnxUgMubf2H/rAhecaiDXlvaZGN6b+VVlbbQjhSt3i5V64
	 GPOnWWIMPdUuTouPlQfVUAjOWgetxekWe+ikGaTFk8EaAHEB1mFPMxfl++0s/bFzeDKqX
	 KsInNjSg3y1FTnDoIWKzTZ0Z9LlUjXQct4lW3N0+c+5yCy/Te+2DD9eqpPitNikGbKYq/
	 fo74Pxt9Qw9ZIspjV1bRgSW0UCPaTmzmJhL4bhjwmmQgT5NPQPmW6D+pcDh6NlYgkvNl8
	 6TQNpWu22myruyEhp+PDAtmCn3jCtBKX+a+O/bM/Jk5rgYTOrA4NR2M/GEAgP8O5qlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=cjuGD8ZW;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D657606A31F
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 04:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D657606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=cjuGD8ZW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=cjuGD8ZWTygbsMVMGVuPlsQxbNCVBjCs/K7HiSK/QL9TBsYkUqxORA9e8W3saL/KZidFN3RrPNJ6T
	 JnerGyifhGtzfn+i4h1PZbrYMkT2TLPXuVM2jMDKAGFswnr/zDs1CCRXOdG+yzI7xEt62oc4WxnQRf
	 CVjRx0Y1VuAwG+3k=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b308f9ec70-3a38f;
	Sun, 27 Dec 2026 12:10:19 +0800 (CST)
X-RM-TRANSID:2ee36b308f9ec70-3a38f
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b308f9fd9b-1ec4e;
	Sun, 27 Dec 2026 12:10:19 +0800 (CST)
X-RM-TRANSID:2ee66b308f9fd9b-1ec4e
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev
Subject: Re: [PATCH net v2] virtio_net: fix teardown and queue access after a failed restore
Date: Sat, 26 Dec 2026 20:10:05 -0800
Message-ID: <20261227041007.14042-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <OS3PR01MB10251117FA7F17F9A35C844D4E7512@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <OS3PR01MB10251117FA7F17F9A35C844D4E7512@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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

Hi Jiaming,

I tested your v2 alone on net, in an x86 KVM guest with KASAN and a forced
virtnet_find_vqs() failure on restore, with and without XDP. Stats, a
second suspend, link down, unbind and bind all work.

Tested-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

v6 of my series "virtio_net: restore the receive filters and XDP on resume"
touches the same code. If it goes in first, the diff below is what is left
of your patch on top of it; feel free to use it. If yours goes in first, I
will rebase.

Thanks,
Haishuang

---
diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 19b9ac68d37a..6115cab14b4e 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1514,7 +1514,7 @@ static int virtnet_xsk_wakeup(struct net_device *dev, u32 qid, u32 flag)
 {
 	struct virtnet_info *vi = netdev_priv(dev);
 
-	if (!netif_running(dev))
+	if (!netif_running(dev) || !netif_device_present(dev))
 		return -ENETDOWN;
 
 	if (qid >= vi->curr_queue_pairs)
@@ -3628,6 +3628,10 @@ static bool virtnet_send_command_reply(struct virtnet_info *vi, u8 class, u8 cmd
 	/* Caller should know better */
 	BUG_ON(!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_VQ));
 
+	/* A restore failed */
+	if (!vi->cvq)
+		return false;
+
 	mutex_lock(&vi->cvq_lock);
 	vi->ctrl->status = ~0;
 	vi->ctrl->hdr.class = class;
@@ -3876,6 +3880,9 @@ static int virtnet_close(struct net_device *dev)
 	struct virtnet_info *vi = netdev_priv(dev);
 	int i;
 
+	if (!netif_device_present(dev))
+		return 0;
+
 	/* Prevent the config change callback from changing carrier
 	 * after close
 	 */
@@ -5905,6 +5912,11 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
 	if (netif_running(vi->dev))
 		err = virtnet_open(vi->dev);
+	else
+		/* The device may have been closed while detached, leaving the
+		 * queues stopped by detach. Attach only wakes a running device.
+		 */
+		netif_tx_start_all_queues(vi->dev);
 	if (err) {
 		rtnl_unlock();
 		goto err_destroy_pools;
@@ -6604,6 +6616,7 @@ static void virtnet_del_vqs(struct virtnet_info *vi)
 	virtnet_clean_affinity(vi);
 
 	vdev->config->del_vqs(vdev);
+	vi->cvq = NULL;
 }
 
 /* How large should a single buffer be so a queue full of these can fit at
@@ -7393,8 +7406,10 @@ static void remove_vq_common(struct virtnet_info *vi)
 static void virtnet_remove(struct virtio_device *vdev)
 {
 	struct virtnet_info *vi = vdev->priv;
+	bool frozen = !netif_device_present(vi->dev);
 
-	virtnet_cpu_notif_remove(vi);
+	if (!frozen)
+		virtnet_cpu_notif_remove(vi);
 
 	/* Make sure no work handler is accessing the device. */
 	flush_work(&vi->config_work);
@@ -7406,7 +7421,10 @@ static void virtnet_remove(struct virtio_device *vdev)
 
 	net_failover_destroy(vi->failover);
 
-	remove_vq_common(vi);
+	if (frozen)
+		virtio_reset_device(vdev);
+	else
+		remove_vq_common(vi);
 	virtnet_free_queues(vi);
 
 	free_netdev(vi->dev);
@@ -7416,6 +7434,9 @@ static __maybe_unused int virtnet_freeze(struct virtio_device *vdev)
 {
 	struct virtnet_info *vi = vdev->priv;
 
+	if (!netif_device_present(vi->dev))
+		return 0;
+
 	virtnet_cpu_notif_remove(vi);
 	virtnet_freeze_down(vdev);
 


