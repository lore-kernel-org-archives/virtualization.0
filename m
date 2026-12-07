Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640677;
	b=CpNe4XI/PpSur3HzTb4rxXFjDRVDwOqX5V5UxEmilAiqRllc/0zoXzUpl1ertnZ031Zc
	 F26JoXARLyCOKqpy7Ht5T7DuHkV3wAwPwpR0vsT/xJbvfTSz6KbOdORPmOVQ3cUoobm6y
	 0MpUoZXhe3/iifGEnpcVkoFL6cnLiq70a+EZiGKOJ8meyaZRg/Ul54rdYSKcpUA2enxqc
	 XpPPpKo2+WPLiLRUJ7YOOANOJhg/x9APY0/W+fjbY3zGElyx8TIVaguWP9igruxHJQSB6
	 HT96+jwdksqZAeAu+luCp1v/irl6qAtQ8Bz5amYg2x/7B6JgGTfIEl9hUlus26+awoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640677;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=gtthNV8hgmf+X3vIocBgZuj0lMd6CReGK9rG/bWD8jE=;
	b=JOieDzaYvPSP1wauxS3s4CR4J/UGzwqoosr2i53X7zx/VD/gWU8/LQeVFBWO/t9jq8Sj
	 +XjmcL6Lz6HqEtB1RNLPwY2pCjgMUEyYFQwOX3bRyjOAfLzjisx7byJrGcv3EhVYxZCQW
	 mMoQRt4nOsZ9mhEnfCCbiALLi440GQWXpec3TX0UrbNFOz2G/zprBnM6ncnskytt0K3oc
	 FhT/EinFEJ+AYuNZCKKHTlapgHS5rqOIeWrBMi1dF5yyrY9L3V5ZibLCxJr5Gtxj1vbUT
	 nnKPbOrpbh0BP5ALX43GRUtv6UwBQKp3LP0s02PGXWbnT1YNEtUsrTcMmP5VoJWGG1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="K/OeCQna";
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB7E606A31F
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 10:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=K/OeCQna
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=gtthNV8hgmf+X3vIocBgZuj0lMd6CReGK9rG/bWD8jE=;
	b=K/OeCQnaGwhjMHbj+fxh2n01jkaxsPYbqto7c20BQq20Et73s2VnYqO094YnqpIEw0+Gd84GG
	dQDUsuh/IX7VyhwtrizAs3fDf/u1uYQ4Y7e41XUTnb+BLTVd/RM3r4vNjwQU0f3Wp2PaTd5oqRz
	cV7Begic1cGGmY8aNVLhLCk=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jjf436Z4kzLlvj;
	Mon,  7 Dec 2026 18:49:23 +0800 (CST)
Received: from whupemk300003.china.huawei.com (unknown [7.152.185.49])
	by mail.maildlp.com (Postfix) with ESMTPS id 3076340586;
	Mon,  7 Dec 2026 18:50:57 +0800 (CST)
Received: from huawei.com (10.50.87.204) by whupemk300003.china.huawei.com
 (7.152.185.49) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 18:50:51 +0800
From: Zhang Yuwei <zhangyuwei20@huawei.com>
To: "Michael S . Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, Viresh Kumar <viresh.kumar@linaro.org>
CC: <virtualization@lists.linux.dev>, <stable@vger.kernel.org>,
	<chenjun102@huawei.com>, <zhangyuwei20@huawei.com>
Subject: [PATCH 1/1] virtio-mmio: free the IRQ before tearing down the virtqueues
Date: Mon, 7 Dec 2026 18:48:33 +0800
Message-ID: <20261207104833.1048288-1-zhangyuwei20@huawei.com>
X-Mailer: git-send-email 2.22.0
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
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemk300003.china.huawei.com (7.152.185.49)

vm_interrupt() walks vdev->vqs without any locking to dispatch
vring_interrupt() for every virtqueue of the device.  The virtqueues,
however, are unlinked from that list and freed by
vring_del_virtqueue(), which only takes vqs_list_lock against other
users that also take it; the lockless interrupt handler is not
serialized against them.

Since vm_del_vqs() frees the IRQ only after deleting all virtqueues,
the interrupt line stays enabled for the whole teardown.  If the
device raises an interrupt while another CPU is in vm_del_vq(), the
handler can iterate over a list entry that is being unlinked, or
dereference (and call the driver callback of) a virtqueue that is
freed underneath it, resulting in a use-after-free:

  CPU0 (vm_del_vqs)              CPU1 (vm_interrupt)
  vm_del_vq(vq)
    vring_del_virtqueue(vq)
      list_del(&vq->list)
                                 list_for_each_entry(... vdev->vqs ...)
      kfree(vq)
                                 vring_interrupt(irq, vq)  // UAF

Before commit 564a69ad90d1 ("virtio-mmio: Remove virtqueue list from
mmio device") this traversal was protected by vm_dev->lock, taken by
both the handler and the deletion path; the removal of the private
virtqueue list dropped that protection.

Fix this by freeing the IRQ (and dropping the wake setting) at the
top of vm_del_vqs(), before any virtqueue is deleted.  Once
free_irq() returns, vm_interrupt() can no longer run, so the
lockless traversal cannot race with the teardown anymore.
synchronize_irq() alone would not be sufficient as the line would
stay enabled and new interrupts could arrive right after it returns,
and taking vqs_list_lock in the handler would deadlock against the
non-irqsave spin_lock() users in the virtio core.

Fixes: 564a69ad90d1 ("virtio-mmio: Remove virtqueue list from mmio device")
Cc: stable@vger.kernel.org
Signed-off-by: Zhang Yuwei <zhangyuwei20@huawei.com>
---
 drivers/virtio/virtio_mmio.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/virtio/virtio_mmio.c b/drivers/virtio/virtio_mmio.c
index c403a025006e..def2f11b3b4f 100644
--- a/drivers/virtio/virtio_mmio.c
+++ b/drivers/virtio/virtio_mmio.c
@@ -341,15 +341,22 @@ static void vm_del_vqs(struct virtio_device *vdev)
 	struct virtqueue *vq, *n;
 	int irq = platform_get_irq(vm_dev->pdev, 0);
 
-	list_for_each_entry_safe(vq, n, &vdev->vqs, list)
-		vm_del_vq(vq);
-
 	if (vm_dev->wake_irq_enabled) {
 		disable_irq_wake(irq);
 		vm_dev->wake_irq_enabled = false;
 	}
 
+	/*
+	 * vm_interrupt() traverses vdev->vqs without locking, while
+	 * vring_del_virtqueue() unlinks a virtqueue from that list and
+	 * frees it. Free the IRQ before tearing down the virtqueues so
+	 * that the handler cannot observe (or be running against) a
+	 * virtqueue being freed underneath it.
+	 */
 	free_irq(irq, vm_dev);
+
+	list_for_each_entry_safe(vq, n, &vdev->vqs, list)
+		vm_del_vq(vq);
 }
 
 static void vm_synchronize_cbs(struct virtio_device *vdev)
-- 
2.22.0

