Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458429;
	b=DAcFK+FkVzWSRtX38Z7TZ3DPtUDst2wxZar1Kn8ybSsATKwYv1sAlhLNmrQpjy/2TUhU
	 K9WcOklzc6pRmo/RfyL63ccVg6eDCAj0bGS4E/bpNdWr8Ll+sHvBYtHebBJwKCm+xeNZu
	 wnJUB8qOX55GyJjsCQzNmyiL84vEyHUKmYKeNodZFjfaZzZ9BWn4PINKpkAF0UkE/RGxV
	 PD4amdsTokQ3FOCErTfAOmuRKsKj9wDrLixeChpTOyaaXWtZZlK205vqhAoV94ZWF3T2L
	 nShEL3iwXpZOC0d/p1z7h2I7wJ/5eCnHxBPKtSZCj27LdSIQe20y+GQbEjbryU0m21w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458429;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=NrSSpbbYqRE/VhmUX1gm/qXYql2mgBeUSvMxZZw15sw=;
	b=ZQBIvMRcfVI0VowVbskrTRDRUr2gnBkHpzOML2yksmWGwT/v9HXt0vcbvzQjEK6JXtzO
	 em/QFlYM6QGP31DcKaw51/kc19OiEnTjnLnwR648MGkoOTvNfC3cFyX27X4fqeNDLCPr3
	 ignR5vKBLFQpJOg+aS/IZRGF8esPybDLCkSxE5+vJYx3lqp6DO0tZUzzsbcHn7d14OqrH
	 rRYw6tZovjPM2dp08iPkZaSYLyRT/YqtPaVOYbsC+EmDwJMA/4JrUWmjylBTiN7QowSPl
	 eGBjtLO2Axhs+BQrdNs9aII+pf0Wwp2EzvF38fY/dt1GhNz0UBK/o6cCUVlDZNCGRig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GFGOEiyp;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1902A606A33B
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 22:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1902A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GFGOEiyp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797458426;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NrSSpbbYqRE/VhmUX1gm/qXYql2mgBeUSvMxZZw15sw=;
	b=GFGOEiypJnWogVNIlvWCcVm0l0GtSUWA7Xo9iIsOIcVeQbc4Dfuf+niY7EKGW5vBbmuw0u
	xzths1gxUCq/GCSIFkkjGdCVrI36bllUNClZM4XUN6MERBskzAgucznWyvIjOIfTaVVcpS
	ZLQGaRSGx25+g4eTc+VP2QG0KgO7/J0=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-689-L2jbRefrP52eLbSoHXyjBg-1; Wed,
 16 Dec 2026 22:00:22 +0000
X-MC-Unique: L2jbRefrP52eLbSoHXyjBg-1
X-Mimecast-MFC-AGG-ID: L2jbRefrP52eLbSoHXyjBg_1797458420
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9A385180054E;
	Wed, 16 Dec 2026 22:00:20 +0000 (UTC)
Received: from merkur.redhat.com (unknown [10.44.32.31])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id A28B2420;
	Wed, 16 Dec 2026 22:00:16 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: virtualization@lists.linux.dev
Cc: kwolf@redhat.com,
	mst@redhat.com,
	jasowangio@gmail.com,
	pbonzini@redhat.com,
	stefanha@redhat.com,
	eperezma@redhat.com,
	rjones@redhat.com,
	borntraeger@linux.ibm.com,
	manos.pitsidianakis@linaro.org,
	xuanzhuo@linux.alibaba.com,
	axboe@kernel.dk,
	linux-block@vger.kernel.org
Subject: [RFC PATCH 1/3] virtio-blk: Update header for VIRTIO_BLK_F_EXT_GET_ID
Date: Wed, 16 Dec 2026 23:00:00 +0100
Message-ID: <20261216220002.165095-2-kwolf@redhat.com>
In-Reply-To: <20261216220002.165095-1-kwolf@redhat.com>
References: <20261216220002.165095-1-kwolf@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: eWjFBb8-W7EjdJFP2mQMwgXemibP3MpZuGli6GplFYQ_1797458420
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Add the definitions that were added to the virtio spec for
VIRTIO_BLK_F_EXT_GET_ID.

Signed-off-by: Kevin Wolf <kwolf@redhat.com>
---
 include/uapi/linux/virtio_blk.h | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/virtio_blk.h b/include/uapi/linux/virtio_blk.h
index 3744e4da1b2a..2b1ad857fa0d 100644
--- a/include/uapi/linux/virtio_blk.h
+++ b/include/uapi/linux/virtio_blk.h
@@ -42,6 +42,7 @@
 #define VIRTIO_BLK_F_WRITE_ZEROES	14	/* WRITE ZEROES is supported */
 #define VIRTIO_BLK_F_SECURE_ERASE	16 /* Secure Erase is supported */
 #define VIRTIO_BLK_F_ZONED		17	/* Zoned block device */
+#define VIRTIO_BLK_F_EXT_GET_ID	20	/* Long serials, additional IDs */
 
 /* Legacy feature bits */
 #ifndef VIRTIO_BLK_NO_LEGACY
@@ -55,7 +56,10 @@
 #endif
 #endif /* !VIRTIO_BLK_NO_LEGACY */
 
-#define VIRTIO_BLK_ID_BYTES	20	/* ID string length */
+#define VIRTIO_BLK_ID_BYTES	20	/* Legacy ID string length */
+#define VIRTIO_BLK_ID_SERIAL	0
+#define VIRTIO_BLK_ID_DEVICE_ID	1
+#define VIRTIO_BLK_ID_SCSI_NAME	2
 
 struct virtio_blk_config {
 	/* The capacity (in 512-byte sectors). */
@@ -122,7 +126,10 @@ struct virtio_blk_config {
 	 */
 	__u8 write_zeroes_may_unmap;
 
-	__u8 unused1[3];
+	/* the next 3 entries are guarded by VIRTIO_BLK_F_EXT_GET_ID */
+	__u8 serial_len;
+	__u8 device_id_len;
+	__u8 scsi_name_len;
 
 	/* the next 3 entries are guarded by VIRTIO_BLK_F_SECURE_ERASE */
 	/*
-- 
2.56.1

