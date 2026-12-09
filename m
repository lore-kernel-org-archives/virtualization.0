Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834489;
	b=BpQYCRw+DfDcMwhoSPeZDctVS5CG+P4KnDsJpcQ9mKWRSi7ay1oY+RdCnGhs1l5CkyH7
	 eoEuuXfQC/0PXJBSO+iQlRh8KWfYLcE9sNkdB84WK2NuKorn/dMQzWRvEM9ladXxEMW71
	 x6YlMG5FogI67cIM6ofHvX8unmuD7qvzVLMeMut6H6xCz/LPg4R1K/Hhx07CTWYUMg3KP
	 /XGJwXQG94jRIRM6/Ce0LDCb7FvBLJ4KfauF13SIp3I5kYEzSa51dMBfKlnBYy13MzFIU
	 BnCfbzk249kKdBpgi6Xd3a32JCRLY7hnzBsxklMq1D1j3+nHC6FTIBrtCc+ngayq3tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834489;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=cWtpgSCv+1ZpRidgxsXuMYNP5szUtnYuF2X8e1FaxSw=;
	b=B5ebAlWj6bMOL9p8qWKCMZwg1hgpeQCD2vAoDDs1nrCN0WgbKNN85qDUdHHQJ+xiBYnR
	 HIoLdz4ZXrSg5SweQoa+YuQYSG7VOQGSGfjXHCtz036matlY7CzpiFTvhd52Bts5/wpUA
	 XHx+prEWsnFNZ87WrCplyfby2ip795lD21IUHMMZHO1mD2WgbPiMtfFgAYLKZ0Cg6qrEM
	 hxAjCdq5GI43pQgdrjgn5mgqybA5XSJiuVpCyt1xToVcrj9f2ksDbdiDE4o+Ja5pzVvpx
	 79tJBih2z5HdUc1Iq6bjaj+LrHQlvMvw7pc7DmpUAafVCQXRkU7upBEHLd3C1VY33gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WPWSKj24;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EAE60A382C
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 16:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23EAE60A382C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WPWSKj24
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796834489;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cWtpgSCv+1ZpRidgxsXuMYNP5szUtnYuF2X8e1FaxSw=;
	b=WPWSKj247DZipveVR4wwhJGPRNhEAPlSVVd14DFnP8Q/3ku/9aquIqXPg8skk1nosQLltN
	S4KEqlVP60zB0zndTUjc/pmSjJrAkasRs6EgQ8OsiZZUWCixBhW7F5gzyXGnH6NPO4LVaL
	xT8SccmtBeW/aO82FUAqCw5tohrUSAc=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-252-oqdZZ-6XN_SC407yVEuF0w-1; Wed,
 9 Dec 2026 16:41:24 +0000
X-MC-Unique: oqdZZ-6XN_SC407yVEuF0w-1
X-Mimecast-MFC-AGG-ID: oqdZZ-6XN_SC407yVEuF0w_1796834482
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 507AE18562E3;
	Wed,  9 Dec 2026 16:41:22 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 68F381803AC6;
	Wed,  9 Dec 2026 16:41:19 +0000 (UTC)
From: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
To: mst@redhat.com
Cc: Dragos Tatulea DE <dtatulea@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Yongji Xie <xieyongji@bytedance.com>,
	netdev <netdev@vger.kernel.org>,
	virtualization@lists.linux.dev,
	Jason Wang <jasowangio@gmail.com>,
	Maxime Coquelin <mcoqueli@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Subject: [RFC 4/4] vduse: allow the virtio-net control virtqueue for coalescing
Date: Wed,  9 Dec 2026 17:41:04 +0100
Message-ID: <20261209164104.205631-5-eperezma@redhat.com>
In-Reply-To: <20261209164104.205631-1-eperezma@redhat.com>
References: <20261209164104.205631-1-eperezma@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: 18EYD1LK-8RyNdyt7CEULBfssSI74z795TKPuYvoFC4_1796834482
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VDUSE does not accept VIRTIO_NET_F_CTRL_VQ since commit 56e71885b034
("vduse: Temporarily fail if control queue feature requested"). The
virtio-net driver waits forever for the device to answer a control
virtqueue command, often while holding rtnl_lock, so a userspace
device that never answers could block rtnl_lock forever.

Since commit "virtio_net: request ops lock", virtio-net no longer
holds rtnl_lock when it sends the notification coalescing commands.
Allow VIRTIO_NET_F_CTRL_VQ when the device only uses control
virtqueue features whose commands are never sent with rtnl_lock held:
VIRTIO_NET_F_NOTF_COAL, VIRTIO_NET_F_VQ_NOTF_COAL and
VIRTIO_NET_F_GUEST_ANNOUNCE.

The next step is to allow VIRTIO_NET_F_CTRL_MAC_ADDR and
VIRTIO_NET_F_MQ. Coalescing goes first because it needs fewer changes.

The check uses an allowlist: when a device asks for
VIRTIO_NET_F_CTRL_VQ, every feature it offers must be in the list.
Unknown features, including future ones, are rejected, so a new
feature that sends commands with rtnl_lock held is not allowed by
mistake. Devices without VIRTIO_NET_F_CTRL_VQ are not affected, as
virtio-net sends them no control virtqueue command. The check can
become a denylist once virtio-net keeps a reliable list of the
features that need rtnl_lock.

Co-Authored-By: Claude:claude-opus-5-5 <noreply@anthropic.com>
Signed-off-by: Eugenio Pérez <eperezma@redhat.com>
---
 drivers/vdpa/vdpa_user/vduse_dev.c | 41 +++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/drivers/vdpa/vdpa_user/vduse_dev.c b/drivers/vdpa/vdpa_user/vduse_dev.c
index 49a231bdf948..ac90bc96e248 100644
--- a/drivers/vdpa/vdpa_user/vduse_dev.c
+++ b/drivers/vdpa/vdpa_user/vduse_dev.c
@@ -2188,6 +2188,44 @@ static bool device_is_allowed(u32 device_id)
 	return false;
 }
 
+/*
+ * Features allowed with VIRTIO_NET_F_CTRL_VQ. The control virtqueue
+ * commands of the allowed CVQ features are never sent with rtnl_lock
+ * held, so a device that does not answer them cannot block rtnl_lock.
+ */
+#define VDUSE_NET_CVQ_ALLOWED_FEATURES					\
+	(GENMASK_ULL(VIRTIO_TRANSPORT_F_END - 1, VIRTIO_TRANSPORT_F_START) | \
+	 BIT_ULL(VIRTIO_F_NOTIFY_ON_EMPTY)				|	\
+	 BIT_ULL(VIRTIO_F_ANY_LAYOUT)					|	\
+	 BIT_ULL(VIRTIO_NET_F_CSUM)					|	\
+	 BIT_ULL(VIRTIO_NET_F_GUEST_CSUM)				|	\
+	 BIT_ULL(VIRTIO_NET_F_MTU)					|	\
+	 BIT_ULL(VIRTIO_NET_F_MAC)					|	\
+	 BIT_ULL(VIRTIO_NET_F_GSO)					|	\
+	 BIT_ULL(VIRTIO_NET_F_GUEST_TSO4)				|	\
+	 BIT_ULL(VIRTIO_NET_F_GUEST_TSO6)				|	\
+	 BIT_ULL(VIRTIO_NET_F_GUEST_ECN)				|	\
+	 BIT_ULL(VIRTIO_NET_F_GUEST_UFO)				|	\
+	 BIT_ULL(VIRTIO_NET_F_HOST_TSO4)				|	\
+	 BIT_ULL(VIRTIO_NET_F_HOST_TSO6)				|	\
+	 BIT_ULL(VIRTIO_NET_F_HOST_ECN)					|	\
+	 BIT_ULL(VIRTIO_NET_F_HOST_UFO)					|	\
+	 BIT_ULL(VIRTIO_NET_F_MRG_RXBUF)				|	\
+	 BIT_ULL(VIRTIO_NET_F_STATUS)					|	\
+	 BIT_ULL(VIRTIO_NET_F_CTRL_VQ)					|	\
+	 BIT_ULL(VIRTIO_NET_F_GUEST_ANNOUNCE)				|	\
+	 BIT_ULL(VIRTIO_NET_F_GUEST_UDP_TUNNEL_GSO_MAPPED)		|	\
+	 BIT_ULL(VIRTIO_NET_F_GUEST_UDP_TUNNEL_GSO_CSUM_MAPPED)	|	\
+	 BIT_ULL(VIRTIO_NET_F_VQ_NOTF_COAL)				|	\
+	 BIT_ULL(VIRTIO_NET_F_NOTF_COAL)				|	\
+	 BIT_ULL(VIRTIO_NET_F_GUEST_USO4)				|	\
+	 BIT_ULL(VIRTIO_NET_F_GUEST_USO6)				|	\
+	 BIT_ULL(VIRTIO_NET_F_HOST_USO)					|	\
+	 BIT_ULL(VIRTIO_NET_F_GUEST_HDRLEN)				|	\
+	 BIT_ULL(VIRTIO_NET_F_RSC_EXT)					|	\
+	 BIT_ULL(VIRTIO_NET_F_STANDBY)					|	\
+	 BIT_ULL(VIRTIO_NET_F_SPEED_DUPLEX))
+
 static bool features_is_valid(struct vduse_dev_config *config)
 {
 	if (!(config->features & BIT_ULL(VIRTIO_F_ACCESS_PLATFORM)))
@@ -2198,7 +2236,8 @@ static bool features_is_valid(struct vduse_dev_config *config)
 			(config->features & BIT_ULL(VIRTIO_BLK_F_CONFIG_WCE)))
 		return false;
 	else if ((config->device_id == VIRTIO_ID_NET) &&
-			(config->features & BIT_ULL(VIRTIO_NET_F_CTRL_VQ)))
+			(config->features & BIT_ULL(VIRTIO_NET_F_CTRL_VQ)) &&
+			(config->features & ~VDUSE_NET_CVQ_ALLOWED_FEATURES))
 		return false;
 
 	if ((config->device_id == VIRTIO_ID_NET) &&
-- 
2.56.1

