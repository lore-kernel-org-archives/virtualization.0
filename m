Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264661;
	b=Pbj2zapyquoY1Hq47sBRUUo+wVeQ6nxdzt1L1aGX8nbfbPwQ1BUrsbuLIDlEzIb2Z7i+
	 M0smGQPHGIIYgZA6wfpNg+zrwZlcmgRsb8q5CZbcbvmIfHulVh/uECA3pz5N3bDPwA82m
	 8U+laQw634n4JwM3BlkfQVzBoISx+XUf9Xd1NLY026TOk+DEbKz7+oBK5m7DOPH1RrrWa
	 TXEAaSts1l1r55thETDzYoUGAJd+PzuFYEc/5npUSJd7E3GxwNZPu7icd9SbDmdl0zO0W
	 lT/sVJJmFqR8xbW7/JEhL3iY48/C78Ln4tJLcP6MRgxu/Xn3cTdYRUffMLdZxnvErjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264661;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=I0P8T5V5c4Vv6IJmu55Z6+1wX/YjGXu/Vbh6niAeInk=;
	b=pFOuTGKE8T6UEJOSOnzZQQ/N1ffB2hkLxMvaFPGC2SK55r0zuNtl+PgAib6xDtVgVcA3
	 1XLZJjmst568ZqDgQGsdhmyMvWHi7qFqKaH72iu/XZe0BYRC0nhr4Ql5icH0Bi/KG6mtB
	 mNZtGBKEZe8lhJ2DVC1xW/LN3VARfcdH9nPXrZmRl/DbYi7MX1YXW0N3SSxmC/hPYTZUW
	 dud4B4szSQBkZn2PFiBan8E9h8Crh3EX/r0KBjAX1FbfaAkCjn+yAuj+rdXVT4FGqRy3N
	 5RAzfMrCy8oCZiNklbETu01eZD3m7LFA1QtNFChvPGpxrJyXDiQ4QunOs+eDCUhbUIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DP27qhUW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD3A606A329
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 16:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFD3A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DP27qhUW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797264659;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=I0P8T5V5c4Vv6IJmu55Z6+1wX/YjGXu/Vbh6niAeInk=;
	b=DP27qhUW0bNT1bwgfhrHZfPEWR8apEzF4XLJohKT2LOIP60nwXMhHfIz7fp/Nt61DJvtyt
	cbBKYTNFyu6JqK2roEnGoUOFThS0Q3+7GXyXsUtIWwX13gu3b9HRAJP0VpDjWaOEJuauSB
	VHUXL4xMfThRTxdC4V8Uy/G7bs15W0o=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-296-CeZerr8bO1Wmkltmwh6z9A-1; Mon,
 14 Dec 2026 16:10:54 +0000
X-MC-Unique: CeZerr8bO1Wmkltmwh6z9A-1
X-Mimecast-MFC-AGG-ID: CeZerr8bO1Wmkltmwh6z9A_1797264653
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D72F8195604F;
	Mon, 14 Dec 2026 16:10:52 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 178F91800351;
	Mon, 14 Dec 2026 16:10:50 +0000 (UTC)
From: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
To: mst@redhat.com
Cc: lvivier@redhat.com,
	linux-kernel@vger.kernel.org,
	Jason Wang <jasowangio@gmail.com>,
	kdutta@redhat.com,
	virtualization@lists.linux.dev
Subject: [PATCH] virtio_net: don't send guest offloads commands without the feature
Date: Mon, 14 Dec 2026 17:10:49 +0100
Message-ID: <20261214161049.1401125-1-eperezma@redhat.com>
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
X-Mimecast-MFC-PROC-ID: vchR20YoK0loPb1CMMcKhexT7_KDBh-TzS9L-EA8Ebw_1797264653
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

virtnet_xdp_set() turns the guest offloads off when an XDP program is
attached and back on when it is detached, sending
VIRTIO_NET_CTRL_GUEST_OFFLOADS_SET whenever vi->guest_offloads is not
zero. Since VIRTIO_NET_F_GUEST_HDRLEN is part of vi->guest_offloads,
that also happens when the device offers it without
VIRTIO_NET_F_CTRL_GUEST_OFFLOADS. But the virtio spec only lets the
driver send the offloads commands when VIRTIO_NET_F_CTRL_GUEST_OFFLOADS
is negotiated.

Only send the command when VIRTIO_NET_F_CTRL_GUEST_OFFLOADS is
negotiated.

This was discovered in the work of enabling CVQ for VDUSE devices, by
removing the rtnl in the path of sending the different CVQ commands.

Tested by:
* Create a VDUSE net device able to handle CVQ commands.  Manually
  comment out the CVQ block in VDUSE kernel module.  It just prints the
  CVQ commands received.  Enable or disable the
  VIRTIO_NET_F_GUEST_HDRLEN feature.
* Load it with virtio-vdpa, and load and unload an xdp program on it
  with "ip link set "$IF" xdp obj "$XDP" sec xdp" and "ip link set "$IF"
  xdp off"

Fixes: be50da3e9d4a ("net: virtio_net: implement exact header length guest feature")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Eugenio Pérez <eperezma@redhat.com>
---
 drivers/net/virtio_net.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 2c056d4e57bc..a21c596d54bb 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -5871,7 +5871,8 @@ static int virtnet_clear_guest_offloads(struct virtnet_info *vi)
 {
 	u64 offloads = 0;
 
-	if (!vi->guest_offloads)
+	if (!vi->guest_offloads ||
+	    !virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS))
 		return 0;
 
 	return virtnet_set_guest_offloads(vi, offloads);
@@ -5881,7 +5882,8 @@ static int virtnet_restore_guest_offloads(struct virtnet_info *vi)
 {
 	u64 offloads = vi->guest_offloads;
 
-	if (!vi->guest_offloads)
+	if (!vi->guest_offloads ||
+	    !virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS))
 		return 0;
 
 	return virtnet_set_guest_offloads(vi, offloads);
-- 
2.56.1

