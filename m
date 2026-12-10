Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920141;
	b=IM0PWixCq2a1VFVAJfSxskLJDlYV7bjsL88/DB4ORBa6QC97DXwGGq6KAVky6RMoEpkc
	 EGmzTLUexzD6WRKIdfs2mzO3PkHdkhKW2FulCvrqqLDUwJ6yPAnjDVeFLGB30YBj8ix/G
	 uqtsjdZrGFbUgHTI3bQCnTfji0+CUavKDeToD5jHXYV1RU/lxt91+9gDJXnfoXo4/Bh+3
	 1HYshbVal1XNOGPVZiAx2hKiIFdA2OH4s8r8BSj2IajnFt+oX1YszsP7Uw6JNADFgbLwW
	 G5POBhJ7Z0fB0eJ3fgAxF4XP+oUKhAtsuQiEw9Pk1Nzg8NFT+vdRn3Zv5HUOKr1rrGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920141;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=ID188e+y2UlMbLI8hEfbQhe2BKu0zmu0MAG3sHb70+s=;
	b=G5hyO++eTGU5jvUwjtgfOk6VZVKp8OJR/WABNs6SDLwf44cw98O9bp3Gl9HKv95o3GGT
	 rSDtO1ZZrDLn2fTjp5OT7ADVeZ3Tz+cFbDpWNECGuLtOU4aCD8ixKvIxVQC2wYgJGgmgP
	 ROiXOQiv4LemDC5GmEGecCyqvNgWmw9QCrYale2s0n8Eh44F0nVl4W7spsTtnZgdg0AZl
	 4TttrT4fDEJAT1WUulW7hG0Bs3X8ozVDISfQErEHj02tc5Ai7TAykp/PvwcpHOn+y57eY
	 c+lOgICcYjz+zE0ea0fLWBMO7b88bvxYyGh2afX94Rd4/H8DlhMkMW+8Sy6FpiD6mSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TUQzZdeh;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830E3606A31D
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 16:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TUQzZdeh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796920140;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ID188e+y2UlMbLI8hEfbQhe2BKu0zmu0MAG3sHb70+s=;
	b=TUQzZdehtzd+gvrj7USxartsjisFrS6jyrWVtJpH+8dbdk+d0OLa9o9aiMql/35yysHYVd
	p+ycDygvON+sQ/maWwdu6wVMzzjJ+RBeINp5fmcCyfolYHtjAqSDO+5EH18AJJ1Uri8W+6
	Qa6HO+OkJd4Acr3h4GAbQfjNaAcfqGY=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-685-ygqwuU8APLiTWPakDAATGA-1; Thu,
 10 Dec 2026 16:28:56 +0000
X-MC-Unique: ygqwuU8APLiTWPakDAATGA-1
X-Mimecast-MFC-AGG-ID: ygqwuU8APLiTWPakDAATGA_1796920135
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E77F91886BE7;
	Thu, 10 Dec 2026 16:28:54 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D555718009B1;
	Thu, 10 Dec 2026 16:28:52 +0000 (UTC)
From: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
To: mst@redhat.com
Cc: virtualization@lists.linux.dev,
	kdutta@redhat.com,
	linux-kernel@vger.kernel.org,
	Jason Wang <jasowangio@gmail.com>,
	lvivier@redhat.com
Subject: [PATCH] virtio_net: announce the link from its own work
Date: Thu, 10 Dec 2026 17:28:51 +0100
Message-ID: <20261210162851.743693-1-eperezma@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: I-QcW4rqBBkY2EuIlAjT38H46pXNQ48E8p35Zq3bJBk_1796920135
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

virtnet_config_changed_work() calls netdev_notify_peers(), which takes
rtnl_lock. Since commit df28de7b0050 ("virtio-net: synchronize operstate
with admin state on up/down"), virtnet_close() calls cancel_work_sync()
on that work with rtnl_lock held. If the device raises
VIRTIO_NET_S_ANNOUNCE right before the interface goes down, close waits
for the work and the work waits for rtnl_lock. Both hang, together with
every other task that needs rtnl_lock.

This can be reproduced with a QEMU virtio-net device. Start QEMU with
"-monitor unix:/tmp/mon.sock,server,nowait" and run in the host:

  while true; do echo announce_self | \
    socat - unix-connect:/tmp/mon.sock; done

while running in the guest:

  while true; do ip link set eth0 down; ip link set eth0 up; done

Move the announcement and its acknowledgment to a new work, and make the
config work only queue it. The config work no longer takes rtnl_lock, so
close can still wait for it. Nothing waits for the announce work with
rtnl_lock held: virtnet_remove() and virtnet_freeze_down() flush it
before taking rtnl_lock. They flush it after the config work, so an
announcement queued by the config work still runs before the control
virtqueue is freed, avoiding dangling pointers.

Fixes: df28de7b0050 ("virtio-net: synchronize operstate with admin state on up/down")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Eugenio Pérez <eperezma@redhat.com>
---
 drivers/net/virtio_net.c | 35 +++++++++++++++++++++++++++++++----
 1 file changed, 31 insertions(+), 4 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 1cd64f9e12e7..2c056d4e57bc 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -440,6 +440,9 @@ struct virtnet_info {
 	/* Work struct for config space updates */
 	struct work_struct config_work;
 
+	/* Work struct for link announcements, which need rtnl_lock */
+	struct work_struct announce_work;
+
 	/* Work struct for setting rx mode */
 	struct work_struct rx_mode_work;
 
@@ -5783,6 +5786,7 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
 
 	/* Make sure no work handler is accessing the device */
 	flush_work(&vi->config_work);
+	flush_work(&vi->announce_work);
 	disable_rx_mode_work(vi);
 
 	if (netif_running(vi->dev)) {
@@ -6327,6 +6331,29 @@ static const struct net_device_ops virtnet_netdev = {
 	.ndo_tx_timeout		= virtnet_tx_timeout,
 };
 
+static void virtnet_announce_work(struct work_struct *work)
+{
+	struct virtnet_info *vi =
+		container_of(work, struct virtnet_info, announce_work);
+	u16 v;
+
+	/*
+	 * The config work can queue the announce work again while it is
+	 * running, before it acks. Read the status again and returns if
+	 * VIRTIO_NET_S_ANNOUNCE is already clear, so the device does not get a
+	 * second acknowledgment for the same announcement.
+	 */
+	if (virtio_cread_feature(vi->vdev, VIRTIO_NET_F_STATUS,
+				 struct virtio_net_config, status, &v) < 0)
+		return;
+
+	if (!(v & VIRTIO_NET_S_ANNOUNCE))
+		return;
+
+	netdev_notify_peers(vi->dev);
+	virtnet_ack_link_announce(vi);
+}
+
 static void virtnet_config_changed_work(struct work_struct *work)
 {
 	struct virtnet_info *vi =
@@ -6337,10 +6364,8 @@ static void virtnet_config_changed_work(struct work_struct *work)
 				 struct virtio_net_config, status, &v) < 0)
 		return;
 
-	if (v & VIRTIO_NET_S_ANNOUNCE) {
-		netdev_notify_peers(vi->dev);
-		virtnet_ack_link_announce(vi);
-	}
+	if (v & VIRTIO_NET_S_ANNOUNCE)
+		schedule_work(&vi->announce_work);
 
 	/* Ignore unknown (future) status bits */
 	v &= VIRTIO_NET_S_LINK_UP;
@@ -6922,6 +6947,7 @@ static int virtnet_probe(struct virtio_device *vdev)
 	vdev->priv = vi;
 
 	INIT_WORK(&vi->config_work, virtnet_config_changed_work);
+	INIT_WORK(&vi->announce_work, virtnet_announce_work);
 	INIT_WORK(&vi->rx_mode_work, virtnet_rx_mode_work);
 	disable_work(&vi->rx_mode_work);
 
@@ -7238,6 +7264,7 @@ static void virtnet_remove(struct virtio_device *vdev)
 
 	/* Make sure no work handler is accessing the device. */
 	flush_work(&vi->config_work);
+	flush_work(&vi->announce_work);
 	disable_rx_mode_work(vi);
 
 	virtnet_free_irq_moder(vi);
-- 
2.56.1

