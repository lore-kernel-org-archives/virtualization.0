Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972871;
	b=WYCqe0/JwzoMg4xMx2sTU9lJv02CinaLxliB7Jf5jshr7VdJ6yCE8FXm1RaTqLvySUGh
	 46N/L7k8Xps/oYRtdyqf+veHzQaUyQpn6wPlFA1bDxsChRe2vVj5oUTifbP36VOuk08sY
	 L5sIV/zXp4ESa21jX9HmcH7QUbRC0PCh1HSH8uqHhVRlkfvV9MLIXC5KaJz1Ts6RKONAW
	 V6yow3gSjH7LLK16GLUqJJUtI/IR9pR5HyxPj+5riq2nKfKWnlzH7iMXLq9htdiFThr+O
	 pFPguYPicX8rVxswfltcSLHDtQV8H+wGUgFHxh7/ijl2uovlDb/KpZWzmBOWhDLiFzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972871;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=uZgYEvdvbxQR0C5a8vZKxreoeSRkZNZdOchtwsYuZbQ=;
	b=x3Gsn3noLZYl6ZqLwl7MnXrpr+WPZHm1da3MKpcHEcqraSrdsErRHCi5JF3uA21DozVa
	 zXOJDsfiHnGqoh6S3t2LABc+v/Km/JIrT90gYD0ag44jwTphAOsrEkUYzSNTSFhMmGtJl
	 4d/XYbjLOMZyk4Xv6ol5sInEfFCi/oR2kKtKuILVVAC0hwEImB3I2s6uT+O6PwXznSPDT
	 c8c9DJ8a0IAs9DoKh7CgEuWXZZBAH9WH6hck+CNrgCMUQtgc6IE6zz8Z22dk8GuDcxceP
	 ns4f+gd3XVdvA5qgAgiwCZGoNkG5Pj1tjA7g+AyrY+hKPzPFxVzS/EHc68S0dEJBigA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ArrlVvNr;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5EC606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 07:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA5EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ArrlVvNr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796972870;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=uZgYEvdvbxQR0C5a8vZKxreoeSRkZNZdOchtwsYuZbQ=;
	b=ArrlVvNrXyNkF4OkPJyAhQf0QTTztadehl/0xBxTLkSZbWNEGkCmLcOlI+GYdfzdiNG1lb
	j15b17EEdXQENR5LG/1WFs1o9w/oeSOp5D3dyokXl0Po2IsdbUl8909hZrc5XJ/eYR0gXc
	SW0cKZNKvZ3Wwt09Pss3pH3c3xJNZOA=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-433-f7mE3qSCP0yxsEjyoeVqAg-1; Fri,
 11 Dec 2026 07:07:46 +0000
X-MC-Unique: f7mE3qSCP0yxsEjyoeVqAg-1
X-Mimecast-MFC-AGG-ID: f7mE3qSCP0yxsEjyoeVqAg_1796972865
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1244019560A2;
	Fri, 11 Dec 2026 07:07:45 +0000 (UTC)
Received: from desktop (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 85452421;
	Fri, 11 Dec 2026 07:07:41 +0000 (UTC)
From: Alberto Faria <afaria@redhat.com>
To: linux-block@vger.kernel.org
Cc: Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jens Axboe <axboe@kernel.dk>,
	Paolo Bonzini <pbonzini@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	virtualization@lists.linux.dev,
	Alberto Faria <afaria@redhat.com>
Subject: [PATCH v4 0/2] virtio_blk: add FUA write support
Date: Fri, 11 Dec 2026 07:07:38 +0000
Message-ID: <20261211070740.318433-1-afaria@redhat.com>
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
X-Mimecast-MFC-PROC-ID: PkfYq4ImVC73q_6Q1UUBNEwajvcIG9ouG9-ND1wGrKs_1796972865
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

virtio-blk FUA write support has been added to the virtio spec [1]. This series
implements that by adding the new request flag uapi definitions and
corresponding virtio-blk support. It also enables vdpa_sim_blk to handle fua
writes.

[1] https://lore.kernel.org/virtio-comment/20251112055113.62207-1-afaria@redhat.com/

v2:
- Check for VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA when handling requests with REQ_FUA.
- Don't advertise FUA support on zoned devices.
- Restore BLK_FEAT_FUA in cache_type_store().
- vdpa_sim: Reject VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA without VIRTIO_BLK_F_REQ_FLAGS.

v3:
- (sashiko) virtio_blK: Check for both VIRTIO_BLK_F_REQ_FLAGS and
  VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA when handling REQ_FUA.
- (sashiko) vdpa_sim: Fix possible ERR_PTR(0) return.

v4:
- Avoid white line change.
- Add virtblk_has_fua() helper.
- Clarify why FUA is not advertised when the device is zoned.

Alberto Faria (2):
  virtio_blk: add fua write support
  vdpa_sim_blk: add support for FUA writes

 drivers/block/virtio_blk.c           | 29 ++++++++++++++++++++++++++--
 drivers/vdpa/vdpa_sim/vdpa_sim.c     | 15 +++++++++++++-
 drivers/vdpa/vdpa_sim/vdpa_sim.h     |  1 +
 drivers/vdpa/vdpa_sim/vdpa_sim_blk.c | 14 +++++++++++++-
 include/uapi/linux/virtio_blk.h      | 13 +++++++++++--
 5 files changed, 66 insertions(+), 6 deletions(-)

-- 
2.56.1

