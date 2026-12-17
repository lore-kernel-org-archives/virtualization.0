Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524209;
	b=wgKdyHTBqjFro7QD1KF4sXzYEIOua8v9zmcONksDgQCPuJ+ckKzLIfMafVebz4I2iH44
	 e/riVYSi6gpOABzSpe9apeZjUK2ad6OFxKm8gLJd9hqopaUYoc9Bjuvxfdd00Wsm2wTpJ
	 RIMbdUYGRUdjErnd7JRMho4t3wGGeOScEk+T6xyK2rzTHjO+tm0C7DWaM2kKxpvcLDA7g
	 xdXoW49H9K7dmSVF9GrPZnj6fKWqLspBqCTwu4iS6hmgLidjUE+H727EAL3QqplQc/3XJ
	 N+tPXsS00JvCqeALkPc1oJQmyCRYIb0SbpzHbauci6iyfRaAm6p/mQXGqgNdHiEz/mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524209;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=rFRflwDvTL6L+VbZBlrmUAFeCTtN1iqpt6PNJHO9H3c=;
	b=lhPP4XvtSVvZBJXNMeAQHFDMvBCkN2FxQRFK7A2xQHf4Iak6YNqk4qGqYpXeFPXi4ga9
	 fSkZWxBcQiwLkDjmb/KT67zk8G8fa5Td9NutlJdzcyKG8tneKist1Z6BR/3Epf4z/4KI7
	 Q6YCP5gzz/aAI6vLWUBE6XEcvvg7ohCdQfhGqtvVaOL40OGFwuuAizxknwP5+X+RlrZqn
	 2YQT3iOTeD+8CBWeLC61pVXZr/966tBzLa/EByKeMScn4a9uPjzvYnFOXl2fCpthig/7Q
	 fPReJHY2SVQkKBm6dtNPd7OZeD14iUBoOhookhyUCejlgY6xqRKSAIq82d7Sy7b1uGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AzfqN6e4;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654B2606A334
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 654B2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AzfqN6e4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797524208;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rFRflwDvTL6L+VbZBlrmUAFeCTtN1iqpt6PNJHO9H3c=;
	b=AzfqN6e4mXJQLA0L8PhwDxq7lv9bAzANnCbzJfspKwZzZzQP9aTMoeZJ/qLuMGi+qGeBPe
	6CldJ0yh/jIJzPVgqIzkssQvAJs6EQPWhc/2v3TkIx0DKvJsksn5BQ8U2f9oHOBqNj9SzL
	FTrS/Nng5kbNYi3zba5HmvNtfC9a8po=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-192-qHnW9EclOfWEqp4Z3KbsaQ-1; Thu,
 17 Dec 2026 16:16:40 +0000
X-MC-Unique: qHnW9EclOfWEqp4Z3KbsaQ-1
X-Mimecast-MFC-AGG-ID: qHnW9EclOfWEqp4Z3KbsaQ_1797524198
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8A9F1180036E;
	Thu, 17 Dec 2026 16:16:38 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 85D923001076;
	Thu, 17 Dec 2026 16:16:35 +0000 (UTC)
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
Subject: [PATCH 1/3] virtio_net: drain the control virtqueue on removal
Date: Thu, 17 Dec 2026 17:16:27 +0100
Message-ID: <20261217161629.2443530-2-eperezma@redhat.com>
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
X-Mimecast-MFC-PROC-ID: OjXsQx9YN4FDLakqgEPe0Ghz4lJXCxFcB4lmdu74VM4_1797524198
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

free_unused_bufs() drains the send and receive queues but not the control
virtqueue.  Once virtio_break_device() has been called, the announce work's
VIRTIO_NET_CTRL_ANNOUNCE_ACK is abandoned there: virtqueue_get_buf() returns
NULL as soon as the virtqueue is broken, so the polling loop never consumes
the buffer, and the !virtqueue_kick() path also leaves the sgs queued.

Detaching is not a no-op for the control queue even though its buffer is
vi itself: it runs vring_unmap_one_split() and releases the DMA mappings of
the 2-byte control header and the 1-byte status.  Without it those mappings
outlive vi->ctrl, which virtnet_free_queues() frees afterwards, so the
transport keeps translating a freed page.  On VDUSE the stale mapping trips
the WARN_ON() in vduse_domain_free_kernel_bounce_pages().
behind an IOMMU, dma-debug reports the pending mappings

Drain the control virtqueue along with the others.

Reproduced deterministically with a crafted VDUSE device which never
answers VIRTIO_NET_CTRL_ANNOUNCE_ACK, so removing the device (or
unbinding it from virtio-net) makes virtnet_remove() break it while the
command is still on the control virtqueue.  The mappings of the
abandoned ANNOUNCE_ACK are caught when the VDUSE iova domain is torn
down:

[   21.587037] ------------[ cut here ]------------
[   21.587218] WARNING: drivers/vdpa/vdpa_user/iova_domain.c:283 at vduse_domain_release+0x283/0x340, CPU#5: vduse_net_test/342
[   21.587511] Modules linked in:
[   21.587622] CPU: 5 UID: 0 PID: 342 Comm: vduse_net_test Tainted: G        W           7.4.0-rc1+ #33 PREEMPT(lazy)
[   21.587894] Tainted: [W]=WARN
[   21.588028] Hardware name: Bochs Bochs, BIOS Bochs 01/01/2011
[   21.588215] RIP: 0010:vduse_domain_release+0x283/0x340
[   21.589057] RSP: 0018:ffff888117effd78 EFLAGS: 00010213
[   21.591542] Call Trace:
[   21.591648]  <TASK>
[   21.591731]  __fput+0x35d/0xad0
[   21.592333]  ? trace_hardirqs_on+0x18/0x1a0
[   21.592631]  task_work_run+0x131/0x240
[   21.592748]  ? __pfx_task_work_run+0x10/0x10
[   21.592918]  ? fput_close_sync+0xf2/0x1c0
[   21.593224]  exit_to_user_mode_loop+0x171/0x560
[   21.593366]  do_syscall_64+0x423/0x5e0
[   21.593573]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   21.595934]  </TASK>
[   21.596031] irq event stamp: 22921

The leak is not specific to VDUSE.  When the virtqueue maps through an
IOMMU (VIRTIO_F_ACCESS_PLATFORM, for example virtio-pci behind a
virtio-iommu) the same CVQ buffers are abandoned, and dma-debug should
report them when the driver is released.  But the window is very
small to reproduce with unmodified kernel and QEMU.

Fixes: 830a8a976ff2 ("virtio_net: remove send queue")
Co-Authored-By: Claude Code <noreply@anthropic.com>
Signed-off-by: Eugenio Pérez <eperezma@redhat.com>
---
 drivers/net/virtio_net.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index c2146c394200..b296e91a38db 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -6463,6 +6463,10 @@ static void free_unused_bufs(struct virtnet_info *vi)
 			virtnet_rq_unmap_free_buf(vq, buf);
 		cond_resched();
 	}
+
+	if (vi->has_cvq)
+		while (virtqueue_detach_unused_buf(vi->cvq))
+			;
 }
 
 static void virtnet_del_vqs(struct virtnet_info *vi)
-- 
2.56.1

