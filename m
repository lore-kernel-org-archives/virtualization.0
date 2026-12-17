Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524214;
	b=TDayNE/p/enB0S31PWxMusuD41WLYTee9HuTzFexkkc5waB5h92vxv/iudqIjXQvs+sH
	 1E9mDKNTSt9K3tTUSkaHqEswfG9QLonWS1OHdDCFkS37/+vNYznJuLCK+9xU7eNmr81MC
	 SB68MMt1HSHgYh49gN3c2FQsP5GG4fgYwYNLUoCI5a+8guVCEnFIWGJcxPD/25Xgnex9B
	 hRjbbz0hO4GYbp8xFVcae54K0sS3Ow3pDP21CpAwwy9zoD1qiRElbMNMQSmGaSz+iblpz
	 qrDxDtfjCtzBh0r3YIDbVPFIh7K3j/WkFkggq9UM7065C46eUu+u43DHgXzwjKUsdeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524214;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZBedHCCC0/n74j9mHph6nDVdYNlHmsl18e4D1lJ9gUQ=;
	b=T2r/ZQ1vZCmAqoGoHM1uKfEiFKK0N6UbmVWk7eyf2gAeY8H6pUI5pebX3+HxyQ64rDRk
	 ADh9eyL238nFXI3iI1+pbxaWKQDWG1D2z9F85PygTzbPVq3yX6MOUydXQKwT2urc2rqCF
	 e49RixEnaLEhzyrC9sw/aCSUIrqQTS/aXkq9aDR559bEwEf3DHWOU5ulWm81LB9JK9fHa
	 t1HRIjQop27ldlWWWwsrbFQtr2pSPecdnKcIztwpoYn0k59hXY9SYvPMQ/lZf8RYwNJ22
	 oD4kCU5pwTcsQnsVe5r1+NPb6z49Ok9mWX0eYCAnxxKlZfU+jvaUNgB9knWxf5HxWtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YiC8iFMW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BF4606A334
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59BF4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YiC8iFMW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797524213;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZBedHCCC0/n74j9mHph6nDVdYNlHmsl18e4D1lJ9gUQ=;
	b=YiC8iFMWEKSXAESsWGG4AhaXWCiBTUdhwFuorrAuQ9Qsdf8Z3RaN76/dd/+azHCjCqB2+r
	DRjkz4zPnk/hkSYE8JzCjWRdtEBMHe8f6rbcdk4a2AmjtURTpQ4JHW9gIrPOSYXfEUgL3J
	FTZmZe8hQA+duAsK0jVsDb0UhHcx6/0=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-32-KECgLn38MfC3sKnMMqBePQ-1; Thu,
 17 Dec 2026 16:16:46 +0000
X-MC-Unique: KECgLn38MfC3sKnMMqBePQ-1
X-Mimecast-MFC-AGG-ID: KECgLn38MfC3sKnMMqBePQ_1797524205
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 11E94195605A;
	Thu, 17 Dec 2026 16:16:45 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 4CE323001076;
	Thu, 17 Dec 2026 16:16:42 +0000 (UTC)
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
Subject: [PATCH 3/3] vduse: allow the virtio-net control virtqueue for link announcements
Date: Thu, 17 Dec 2026 17:16:29 +0100
Message-ID: <20261217161629.2443530-4-eperezma@redhat.com>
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
X-Mimecast-MFC-PROC-ID: RfM05hQb5UPCaIp85_6WFsvmUVyjuqidKhY68ju7sFs_1797524205
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VDUSE does not accept VIRTIO_NET_F_CTRL_VQ since commit 56e71885b034
("vduse: Temporarily fail if control queue feature requested").
virtio-net waits forever for the device to answer a control virtqueue
command, often while holding rtnl_lock, so a userspace device that never
answers could block rtnl_lock forever.

The link announcement acknowledgment is sent without rtnl_lock held,
and nothing waits for it with rtnl_lock held.  When it blocks the
removal of the device, virtio-net breaks the device.  Allow
VIRTIO_NET_F_CTRL_VQ when VIRTIO_NET_F_GUEST_ANNOUNCE is the only
control virtqueue feature the device offers, so VDUSE devices can
announce themselves after a live migration.

The check uses an allowlist: when a device asks for
VIRTIO_NET_F_CTRL_VQ, every feature it offers must be in the list.
Unknown features, including future ones, are rejected, so a new
feature that sends control commands is not allowed by mistake.  Devices
without VIRTIO_NET_F_CTRL_VQ are not affected.

The VDUSE instance opts in through the new VDUSE_F_NET_CTRL_VQ feature:
VDUSE_GET_FEATURES advertises it and VIRTIO_NET_F_CTRL_VQ is only
accepted from instances that negotiated it with VDUSE_SET_FEATURES, so
userspace can discover the support before creating the device instead of
parsing a VDUSE_CREATE_DEV error, and an instance that does not implement
the control virtqueue cannot offer it by accident.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Eugenio Pérez <eperezma@redhat.com>
---
 Documentation/userspace-api/vduse.rst |  5 +++
 drivers/vdpa/vdpa_user/vduse_dev.c    | 46 +++++++++++++++++++++++----
 include/uapi/linux/vduse.h            |  3 ++
 3 files changed, 48 insertions(+), 6 deletions(-)

diff --git a/Documentation/userspace-api/vduse.rst b/Documentation/userspace-api/vduse.rst
index d316857ca5bd..038427cd1c0c 100644
--- a/Documentation/userspace-api/vduse.rst
+++ b/Documentation/userspace-api/vduse.rst
@@ -160,6 +160,11 @@ The following control message types may be delivered via read(2) on
 - VDUSE_SUSPEND: Notify userspace that the device is being suspended (when
   VDUSE_F_SUSPEND is negotiated).
 
+- VDUSE_F_NET_CTRL_VQ: The VDUSE instance supports the virtio-net control
+  virtqueue. VIRTIO_NET_F_CTRL_VQ is only accepted from instances that
+  negotiated this feature, and only for the virtio-net features that do
+  not send other control commands.
+
 After DRIVER_OK status bit is set via the VDUSE_SET_STATUS message, userspace is
 able to start the dataplane processing as follows:
 
diff --git a/drivers/vdpa/vdpa_user/vduse_dev.c b/drivers/vdpa/vdpa_user/vduse_dev.c
index f953353b50b4..38c918797042 100644
--- a/drivers/vdpa/vdpa_user/vduse_dev.c
+++ b/drivers/vdpa/vdpa_user/vduse_dev.c
@@ -55,7 +55,8 @@
 
 /* Supported VDUSE features */
 static const uint64_t vduse_features = BIT_U64(VDUSE_F_QUEUE_READY) |
-				       BIT_U64(VDUSE_F_SUSPEND);
+				       BIT_U64(VDUSE_F_SUSPEND) |
+				       BIT_U64(VDUSE_F_NET_CTRL_VQ);
 
 /*
  * VDUSE instance have not asked the vduse API version, so assume 0.
@@ -2187,7 +2188,37 @@ static bool device_is_allowed(u32 device_id)
 	return false;
 }
 
-static bool features_is_valid(struct vduse_dev_config *config)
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
+	 BIT_ULL(VIRTIO_NET_F_GUEST_USO4)				|	\
+	 BIT_ULL(VIRTIO_NET_F_GUEST_USO6)				|	\
+	 BIT_ULL(VIRTIO_NET_F_HOST_USO)					|	\
+	 BIT_ULL(VIRTIO_NET_F_GUEST_HDRLEN)				|	\
+	 BIT_ULL(VIRTIO_NET_F_RSC_EXT)					|	\
+	 BIT_ULL(VIRTIO_NET_F_STANDBY)					|	\
+	 BIT_ULL(VIRTIO_NET_F_SPEED_DUPLEX))
+
+static bool features_is_valid(struct vduse_dev_config *config,
+			      u64 instance_features)
 {
 	if (!(config->features & BIT_ULL(VIRTIO_F_ACCESS_PLATFORM)))
 		return false;
@@ -2197,7 +2228,9 @@ static bool features_is_valid(struct vduse_dev_config *config)
 			(config->features & BIT_ULL(VIRTIO_BLK_F_CONFIG_WCE)))
 		return false;
 	else if ((config->device_id == VIRTIO_ID_NET) &&
-			(config->features & BIT_ULL(VIRTIO_NET_F_CTRL_VQ)))
+			(config->features & BIT_ULL(VIRTIO_NET_F_CTRL_VQ)) &&
+			(!(instance_features & BIT_U64(VDUSE_F_NET_CTRL_VQ)) ||
+			 (config->features & ~VDUSE_NET_CVQ_ALLOWED_FEATURES)))
 		return false;
 
 	if ((config->device_id == VIRTIO_ID_NET) &&
@@ -2208,7 +2241,7 @@ static bool features_is_valid(struct vduse_dev_config *config)
 }
 
 static bool vduse_validate_config(struct vduse_dev_config *config,
-				  u64 api_version)
+				  u64 api_version, u64 instance_features)
 {
 	if (!is_mem_zero((const char *)config->reserved,
 			 sizeof(config->reserved)))
@@ -2243,7 +2276,7 @@ static bool vduse_validate_config(struct vduse_dev_config *config,
 	if (!device_is_allowed(config->device_id))
 		return false;
 
-	if (!features_is_valid(config))
+	if (!features_is_valid(config, instance_features))
 		return false;
 
 	return true;
@@ -2454,7 +2487,8 @@ static long vduse_ioctl(struct file *file, unsigned int cmd,
 		ret = -EINVAL;
 		if (control->api_version == VDUSE_API_VERSION_NOT_ASKED)
 			control->api_version = VDUSE_API_VERSION;
-		if (!vduse_validate_config(&config, control->api_version))
+		if (!vduse_validate_config(&config, control->api_version,
+					   control->vduse_features))
 			break;
 
 		buf = vmemdup_user(argp + size, config.config_size);
diff --git a/include/uapi/linux/vduse.h b/include/uapi/linux/vduse.h
index 2fb458ea7ef9..106a3aa5101a 100644
--- a/include/uapi/linux/vduse.h
+++ b/include/uapi/linux/vduse.h
@@ -20,6 +20,9 @@
 /* The VDUSE instance expects a request for suspend */
 #define VDUSE_F_SUSPEND		1
 
+/* The VDUSE instance supports the virtio-net control virtqueue */
+#define VDUSE_F_NET_CTRL_VQ		2
+
 /*
  * Get the version of VDUSE API that kernel supported (VDUSE_API_VERSION).
  * This is used for future extension.
-- 
2.56.1

