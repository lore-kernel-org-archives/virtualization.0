Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524791;
	b=2cM89OQFpJZggYW15i++FMKRJg4tuB7SWI918OOtYKsHAIjCH5b6gQBlIcRM7yVpUjlG
	 0XMv2OKVyg6WyrLQwkYoulEAtYBpjYlJ7xG495ZApjPyrgTHpQ/Hon/iKCDLQbHggPgVz
	 Nl8Quf/FW40xFFR8xbyeAQKiEUPcKpd12RpfFrmUdhdZYtV6fDAZwdoh9ydyA+VGXiRsz
	 XOKsdQrqYB/if0n3mvyb3Lo7v/zcF8Xtzw2NGOIxXiBWTZ/oFa8lGZo1Uv3A4hSvT97UR
	 uTlf37hhRVy+MkAg2rB8bS/4WIg+aWQkEXNdIsYtWkEP+QduRlafeSneagFdbJRrYkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524791;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=5EqokbOncPFqqk4LOmGhvVCVWP5Nhu4vZf+JYVvOJLY=;
	b=IruHou9QMyLIbBA7TMkP+qvJPmlMEcz5BsYAxa2NYfyfcM3HZIliyQhce30PfOjIt+MW
	 NK0CyTBjkSS9IgH6NmLQbREr0ko7v244NXmQAfd5CpADPpARU7tTITBoI+TBWZ/9zaEZI
	 Xc5AYw7YdpyRWJAkA2zNnIQ8vIQjKQRIKG4Al/ueMOFiO4iQVVoVn/b5iSCZ5ajhICYca
	 mLFDqGV2U5wHGVGMg97T2zzTyBZj8ySjZlnxnUfmy3ypHroYYCOsXCbejJ4qTkPw5yW6C
	 LOlwUjIh7FyRAd6fLfGBNcIpKOuBqMmIh3wjPxjbZe7gYg8xP7Tr+q0zop/Nh3giMbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.co.uk;
	spf=pass smtp.mailfrom=amazon.co.uk;
	dkim=pass header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=Eo2FcByC;
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883AB606A337
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 883AB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=Eo2FcByC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.co.uk; i=@amazon.co.uk; q=dns/txt;
  s=amazoncorp2; t=1797524791; x=1829060791;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=5EqokbOncPFqqk4LOmGhvVCVWP5Nhu4vZf+JYVvOJLY=;
  b=Eo2FcByC+cbmdH31l3Hnecq6wvKmFhBvaA/xDfL0bNO561DH+iGplAc/
   DXhEKDS+TyNSwyYKARD6wQOhr6ENuZQ5YlOyD0nkxMPr4iR+v0P7RtIp6
   AWUxV++DbjleTwxXfS0XjKNIN30okjznJzFiQD74LTDknX4Uk3SJ7wXLm
   dp+OG37gjpxXGlQOtF0qrRuQ5lIY+Zc/t5NlDd7tltdr8hjMyjFm3AjRy
   d6S9wsx7/3vtqgmqoWskRGL5ISgqOqH7Qq1lq1+PWN5M2b6vPkT4f8FTL
   pwtmQCmwzE8StlHq/3raOAhZrOc7I+BSDv2FQaMdIuvg0NCnQ4v6kPw4W
   g==;
X-CSE-ConnectionGUID: SaORdT4iTAK8fmS8MdyU3A==
X-CSE-MsgGUID: NCU8SjkMRDqoMS+mtzvAiw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37253420"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:26:29 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:30345]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.20:2525] with esmtp (Farcaster)
 id 702af95f-d206-48ff-b7b3-67df2d24a05b; Thu, 17 Dec 2026 16:26:29 +0000 (UTC)
X-Farcaster-Flow-ID: 702af95f-d206-48ff-b7b3-67df2d24a05b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:26:28 +0000
Received: from ip-10-13-227-24.amazon.com (10.13.227.24) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:26:25 +0000
From: Jasper Wise <jaspwise@amazon.co.uk>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>
CC: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, David Airlie <airlied@redhat.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, Dmitry Osipenko
	<dmitry.osipenko@collabora.com>, Gurchetan Singh
	<gurchetansingh@chromium.org>, Chia-I Wu <olvaffe@gmail.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, Maxime Ripard
	<mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter
	<simona@ffwll.ch>, <dri-devel@lists.freedesktop.org>,
	<virtualization@lists.linux.dev>, Alexander Graf <graf@amazon.com>,
	<nh-open-source@amazon.com>, Stefan Hajnoczi <stefanha@redhat.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v3 11/14] drm/virtio: decline VIRTIO_F_DMB
Date: Thu, 17 Dec 2026 16:19:21 +0000
Message-ID: <20261217161924.1174113-12-jaspwise@amazon.co.uk>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

A driver that negotiates VIRTIO_F_DMB places every buffer it makes
available, and all memory a request refers to, inside the Device Memory
Buffer region the device owns. The backing pages a driver attaches to a
resource are memory a request refers to, and the specification names them
as its example of it.

virtio_gpu_object_shmem_init() describes a resource's backing with an
ordinary shmem scatter-gather table, which drm_gem_shmem_get_pages_sgt()
allocates and maps against the PCI device, and it publishes either the
DMA address or the guest physical address of each entry depending on
virtio_gpu_use_dma_api(). The entry list itself would reach the device
inside the region; neither kind of address names a position in it, so a
device confined to the region cannot read the pages the entries name.

Placing that memory in the region is not a matter of mapping it elsewhere:
the region is sized for the virtqueues and the buffers, and a resource's
backing is routinely larger than it.

Decline the feature until virtio-gpu can place that memory in the region.
A device that offers VIRTIO_F_DMB is then driven as an ordinary one, and a
device that requires it fails negotiation rather than rendering from memory
it cannot reach.

Link: https://lore.kernel.org/virtio-comment/20261109143451.60558-1-jaspwise@amazon.co.uk/
Assisted-by: ClaudeCode:claude-opus-5 checkpatch sparse
Signed-off-by: Jasper Wise <jaspwise@amazon.co.uk>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 52c174f9bff7..28c4a2265822 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -163,6 +163,20 @@ static void virtio_gpu_config_changed(struct virtio_device *vdev)
 	schedule_work(&vgdev->config_changed_work);
 }
 
+static int virtio_gpu_validate(struct virtio_device *vdev)
+{
+	/*
+	 * A resource's backing pages are memory a request refers to, and a
+	 * driver that negotiates VIRTIO_F_DMB places that memory in the
+	 * region the device owns.  virtio_gpu_object_shmem_init() attaches
+	 * ordinary shmem pages instead, so decline the feature rather than
+	 * hand the device addresses it cannot reach.
+	 */
+	__virtio_clear_bit(vdev, VIRTIO_F_DMB);
+
+	return 0;
+}
+
 static struct virtio_device_id id_table[] = {
 	{ VIRTIO_ID_GPU, VIRTIO_DEV_ANY_ID },
 	{ 0 },
@@ -269,6 +283,7 @@ static struct virtio_driver virtio_gpu_driver = {
 	.feature_table_size = ARRAY_SIZE(features),
 	.driver.name = KBUILD_MODNAME,
 	.id_table = id_table,
+	.validate = virtio_gpu_validate,
 	.probe = virtio_gpu_probe,
 	.remove = virtio_gpu_remove,
 	.shutdown = virtio_gpu_shutdown,
-- 
2.50.1

