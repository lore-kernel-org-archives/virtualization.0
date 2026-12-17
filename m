Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524209;
	b=UPTtNU+wsCJw3S4Atl8iJ9FqCaMoXdyCAPEewA2nRUyM4HlK0/732UkLMUNC0Wuwzapp
	 81LirVDot7GIlUjrObomyff4fNrmrkgHthHdclr57Nd8C81d1CaLj6UHgbUjF+7eGcDfS
	 DPvfNHbBwuPsKvxHcXGnznBbeNJQrWPysdUAKfnxDSKbWtys63hAVa5TeGHuBAH/mffuZ
	 UtPL6xQ2vofmA+VYRDEin22NitXsRvVl1THcYpKIedhsgZew2fkUkeWF/bQBd/EIBMCLn
	 LhUmHfjXFJdpQE+bDesGAsSn/tZ997Ic2yvTVnkf215BD3p1Cc44hDPUxnMQb6jznDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524209;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=aeQIRYzXHtFapMXjmF1tsbrD0DWHYzPPhwdENSpQbIs=;
	b=2e1vg0zWTXnfsvP/0Ws/sVdDq8M9yZVqjAjPiBT2QsQIS7GA24sXy8H+MuoV6FqD+Bwe
	 upc3FMrZgEfEbHNq16D7/K50Z8ChsqUQ93Om01mJmzXIp11p+ErgMtz8JE9danjnnHi/f
	 HWbigDAqf1An/oMdvCQBTk8617Q0ucuhADytcCVcGjQDuGJIEaZ+yaeg8y0zehoWhu5aK
	 e8IVx1KPLhQxZJ8ukstUqgmeLHSSetfYHstFTgIWf37bkKzrrDNypiMxinZ39nLgAl/DR
	 ROC3Pbigsr4lt01MBtHZ03QrZInJEycRFtf3AxcIli/2n68GLaR0Bu+Rw/Zxwecsp3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UjqufZue;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4ED606A338
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4ED606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UjqufZue
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797524207;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aeQIRYzXHtFapMXjmF1tsbrD0DWHYzPPhwdENSpQbIs=;
	b=UjqufZueeTDW1Qu1Lpfieism5LouQoJF/UKTJtq+cIuJssh8GG05WYLIgpB470UbBCHp6a
	Wdz9Yzrn79VRKRS1YS0c25v0HLPtiZGtE7MK8lreLd1yNTE4ygDQ0HQXS0dAI9vULXji8W
	505KrOh9fn3obEt7if1CgJsHU5a+yl0=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-661-0KDpKU5yPPi3wxjBwjRdxw-1; Thu,
 17 Dec 2026 16:16:43 +0000
X-MC-Unique: 0KDpKU5yPPi3wxjBwjRdxw-1
X-Mimecast-MFC-AGG-ID: 0KDpKU5yPPi3wxjBwjRdxw_1797524202
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DD38B19560BD;
	Thu, 17 Dec 2026 16:16:41 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id EFEA530000E7;
	Thu, 17 Dec 2026 16:16:38 +0000 (UTC)
From: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
To: mst@redhat.com
Cc: virtualization@lists.linux.dev,
	Jason Wang <jasowangio@gmail.com>,
	kdutta@redhat.com,
	Yongji Xie <xieyongji@bytedance.com>,
	lvivier@redhat.com,
	Maxime Coquelin <mcoqueli@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Dragos Tatulea DE <dtatulea@nvidia.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] virtio_net: break the device if an announcement blocks removal
Date: Thu, 17 Dec 2026 17:16:28 +0100
Message-ID: <20261217161629.2443530-3-eperezma@redhat.com>
In-Reply-To: <20261217161629.2443530-1-eperezma@redhat.com>
References: <20261217161629.2443530-1-eperezma@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: ZkzfbtcyAmOe34jKBO6JGHOd0eqyS6A7eCBVnD0e8rs_1797524202
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

virtnet_remove() flushes the announce work, which waits for the device to
answer VIRTIO_NET_CTRL_ANNOUNCE_ACK.  The control virtqueue is polled
without a timeout, so a device that never answers blocks the removal
forever.  For a VDUSE device removed with "vdpa dev del" the removal runs
with the global vdpa_dev_lock held, so the vdpa management of every other
device blocks too.  virtnet_freeze_down() flushes the same work, so it has
the same problem on the transports that support suspend, like virtio-pci
and virtio-mmio.

The config work does not use the control virtqueue, so it can always be
flushed.  After that the announce work cannot be queued again, as the
virtio core disables the config change notifications before calling
remove() or freeze(), and only the config work queues it.  If the announce
work is still busy at that point it may be waiting for the device, so
break the device.  The polling loop already stops when the virtqueue is
broken, and the device is reset and its virtqueues deleted right after.
A healthy device is only broken if the announce work races with the
removal, and the only effect is that its acknowledgement fails.

Breaking the device can leave the ANNOUNCE_ACK queued on the control
virtqueue; the control virtqueue buffers are drained in free_unused_bufs()
by a separate fix so their mappings are not leaked.

Co-Authored-By: Claude Code <noreply@anthropic.com>
Signed-off-by: Eugenio Pérez <eperezma@redhat.com>
---
 drivers/net/virtio_net.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index b296e91a38db..3516b48ca8a3 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -5757,13 +5757,20 @@ static const struct netdev_stat_ops virtnet_stat_ops = {
 	.get_base_stats		= virtnet_get_base_stats,
 };
 
+static void virtnet_flush_config_works(struct virtnet_info *vi)
+{
+	flush_work(&vi->config_work);
+	if (work_busy(&vi->announce_work))
+		virtio_break_device(vi->vdev);
+	flush_work(&vi->announce_work);
+}
+
 static void virtnet_freeze_down(struct virtio_device *vdev)
 {
 	struct virtnet_info *vi = vdev->priv;
 
 	/* Make sure no work handler is accessing the device */
-	flush_work(&vi->config_work);
-	flush_work(&vi->announce_work);
+	virtnet_flush_config_works(vi);
 	disable_rx_mode_work(vi);
 
 	if (netif_running(vi->dev)) {
@@ -7245,8 +7252,7 @@ static void virtnet_remove(struct virtio_device *vdev)
 	virtnet_cpu_notif_remove(vi);
 
 	/* Make sure no work handler is accessing the device. */
-	flush_work(&vi->config_work);
-	flush_work(&vi->announce_work);
+	virtnet_flush_config_works(vi);
 	disable_rx_mode_work(vi);
 
 	virtnet_free_irq_moder(vi);
-- 
2.56.1

