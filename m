Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832829;
	b=RWIbec3YPrykSjpNG4WPBXHk2LF6XApJ31wFEaiizWVaC1K0P9QgN1ReEtxoBIrJ2gPd
	 Om2yU3vtmOqPXIFfSSXSMekhbua+Y0VjwRqEv71hmzY01QtloD3h5q7DBaFY1x8WIgpYx
	 l4j16HmRWpqMTOfwfm5h2YS0I8x/FIKoMhWXG5ogm74194J1CDMc98xv3qC5U08aKosZA
	 M4BtZYU9PtmgHFTYG2D3VlQEIU8GrbuLUZf6Hv8LQvbDjh/8m0R4L3AcdCbDdPTLpRHQm
	 nVipHTDet4UmmLSqujeMR7J5F0DgaChCxJ22TrFKP4UiIEwdzIxr75hTxx999bvrNjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XrhC2xEMRoAwvJrxWRL5v4HXgjNcmNAWMaYuizZ2ijA=;
	b=jg5rvOdDX+tifK5jYX6LpmDZRRB0A6nYp0/Rntb2oYXy0wetq+fs1AQlUM/7xJVila+K
	 8o1aCv4lG2rK+1ca5EBNTLZL9Zcsx/K8JEIJSyuvDDiWzyGk9aPpB+W4RKcXfIcapdb+9
	 mFZQrwtoQPLAv8U//L8T7om2wD6Ga3QlXh04u95Q8gCw2Rwn6H911UXWkLCc1I0OpcWzO
	 +liB1ghNEsfT7YUM6ZWUyzHVyRJ7AwvPTC8KP+Acl5ONS7wNHqVmKtZUMHZd9/zTcVnX7
	 nkrDwqXCV3ugoBr+Tobol04I9SgzRMmmprFGoxnuq6lKPo6bpIakoyjUdygwemJjOQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gSlGsXYN;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8613C606A69B
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 19:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8613C606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gSlGsXYN
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c5c708750fso5694851e87.1
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 11:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832828; x=1799437628; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XrhC2xEMRoAwvJrxWRL5v4HXgjNcmNAWMaYuizZ2ijA=;
        b=gSlGsXYNdp2EGx/GsZ/babDWPqF5Yo4PeEV71RGhLZo8kH+KUK7T63uTXIvyoTBYyO
         YmJcLaX86BHwsmJmJQwYdY30LQeOk/i+lM7kLFI2aF3EfjQnI4Ar87OPg58B264avAaQ
         tVwWx+0KDmoVp9CJyc31ujYnyqJCPea+WWynVhKHv9gN430+Ni5QH+I1HwTeLvfRKAXm
         2woc2xua4wKRWUuuWbQno2VVIF24wXarHGN1mlc/vWNMXyRrm5PifGrvUglSaGWKAiUx
         i734AHIUHuUU0wKHPIse3FuPer6b+5++ZMSfL/wdz4pLdFfKiskCYoAAwWPSmYC4ipB8
         UwVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832828; x=1799437628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XrhC2xEMRoAwvJrxWRL5v4HXgjNcmNAWMaYuizZ2ijA=;
        b=h30//GpYTEAzeb/xb6LuzOjK/4/fIdko0YHlJftL0rrY0JB13X3NOwVZqTlRiQE7+w
         O8PlssLjUISFg+1PSy9eE811CcqW76H+Q4Qn+KzEf8YXF3RCzUsvltgbrKt0bASDrCjv
         I/fKxt8K4I4Z7aMs5b/ujWoe68rAdfjdmsIoygj2uQX89Oper+rvuFz0yN1xUORA60iB
         zeyVbCT7DAW1rx6kqLZFgHUdV0wPy3q2DAlePzM297Dlqa2thpH+FT46VaO0XeGgaXXv
         IYRdFGpiBUAQlG1YWjasSPmjk6Kw2Bh0zQue6mEGJfuYBKdykoe1hlYRuLe2ZDBas+aw
         Mdpw==
X-Forwarded-Encrypted: i=1; AL+hErEQZSQWBTry6AvBWhDuWfdREbCdrpZp8HdAuLARjILK88AHQe812szMzK2IEYLs6NIibur6qA/C6jm9/D87OQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGVz4VnwuKZHjjJAVH9mjm6tM3go/alLMQn1vx19cAKUaKBOGVX
	IgH3nPRmMyS2A5MK0IExoAiSaotUtdilMchvNv2UUT4ShdgtUgPr2N95
X-Gm-Gg: AZFdTZfCu8+WYMsMNwqAEseMwfWCKrav25ULcde+3C3VPN4G4osAzgMwslyltx+6+Pp
	x1SQecC/yiCiCVXDlRisGWcnmmx4hW2HnnHsS32mjm+l9UsLOEe3x14BpO0NfQEv0E0ZsZbq+sG
	ZbN30PSFUVqY1zna0KG/MW3Dmz/rpYysMS3CcsMwKneOUFqzZWF3fN1vm72D35+cl4XLhFwRtAr
	kjUv1Y5iIcr2pPOYBqyOVAFsSU+Htp89yJskiVDStFGAuZPnv66v7H54j5x6LF01EgeUcAg62er
	z2+IeKPr9Jy1PzeQJUt9zalNd4ylx9P+8jVmiSnDhYiMfduWiLOuehHXRilDe2lTeVsKzKoia1Y
	+haIBH3Y3Qf27BVqxzHm2S+hQXTN3q4EBfmH1elL/LpPLsMnhy1JuicPDXHvMJ1lm9z3+woZVxA
	7h1jOTDUWtdKFyxmGhilpcUEorOYESAz1tE52KoQU9PzmcMU0JRyNi1v0ZQ3w5cWwdNGQ8P2F0u
	+uFS//itXu1m6oxu7dE28pEltGyS2eZocmsfSkJXQitLpuHlA0rdLZHacwy4nZG1nlK4LVnoZFS
	GOMahDP+A8csLGN9CXU8YJCYS+z4yooWDG1zQinGqvxZxkUs/UOXr65kZfHgitqfPHw8kU5oWX6
	KwET8O7MoKMnQYQ8UjLue7SJllcTnKvWl3htH8ajGu7d/P+j0nUVUjsm0wLyuvLyqwUE=
X-Received: by 2002:a05:6512:68d:b0:5c3:5fb0:8511 with SMTP id 2adb3069b0e04-5c5a401388cmr9961109e87.60.1798832827537;
        Fri, 01 Jan 2027 11:47:07 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:47:06 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 7/8] vhost_net: drop xdp descriptors on pool disable
Date: Fri,  1 Jan 2027 21:45:37 +0200
Message-ID: <20270101194538.934666-8-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

vhost_net batches entries from the tap TX ring into its private RX
queue. Draining the tap ring alone therefore leaves vhost_net with
pointers to descriptors that may outlive their backing XSK pool.

On NETDEV_XSK_POOL_DISABLE, ask tun which ring is being drained via
tun_xsk_get_teardown_ring(). Recheck the ring under the mutex in case the
backend changed, then remove cached XDP descriptors while preserving
the order of the remaining entries.

Keep each instance on the list until its queues have been stopped,
as stopping a queue may return descriptors to the tap ring.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---
 drivers/vhost/net.c | 74 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 73 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 16c708fc0618..d86354a80115 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -147,8 +147,13 @@ struct vhost_net {
 	bool tx_flush;
 	/* Private page frag cache */
 	struct page_frag_cache pf_cache;
+	/* Entry in vhost_net_list */
+	struct list_head node;
 };
 
+static LIST_HEAD(vhost_net_list);
+static DEFINE_MUTEX(vhost_net_list_lock);
+
 static unsigned vhost_net_zcopy_mask __read_mostly;
 
 static void *vhost_net_buf_get_ptr(struct vhost_net_buf *rxq)
@@ -1401,6 +1406,10 @@ static int vhost_net_open(struct inode *inode, struct file *f)
 	f->private_data = n;
 	page_frag_cache_init(&n->pf_cache);
 
+	mutex_lock(&vhost_net_list_lock);
+	list_add(&n->node, &vhost_net_list);
+	mutex_unlock(&vhost_net_list_lock);
+
 	return 0;
 }
 
@@ -1451,6 +1460,10 @@ static int vhost_net_release(struct inode *inode, struct file *f)
 	struct socket *rx_sock;
 
 	vhost_net_stop(n, &tx_sock, &rx_sock);
+	/* Only after the stop, which can put descriptors back into the ring */
+	mutex_lock(&vhost_net_list_lock);
+	list_del(&n->node);
+	mutex_unlock(&vhost_net_list_lock);
 	vhost_net_flush(n);
 	vhost_dev_stop(&n->dev);
 	vhost_dev_cleanup(&n->dev, true);
@@ -1894,6 +1907,54 @@ static struct miscdevice vhost_net_misc = {
 	.fops = &vhost_net_fops,
 };
 
+static void vhost_net_drop_xdp_descs(struct vhost_net_virtqueue *nvq,
+				     struct ptr_ring *ring)
+{
+	struct vhost_net_buf *rxq = &nvq->rxq;
+	int i, tail;
+
+	mutex_lock(&nvq->vq.mutex);
+	/* The backend may have changed since the lockless check */
+	if (nvq->rx_ring == ring) {
+		tail = rxq->head;
+		for (i = rxq->head; i < rxq->tail; i++)
+			if (!tun_is_xdp_desc(rxq->queue[i]))
+				rxq->queue[tail++] = rxq->queue[i];
+		rxq->tail = tail;
+	}
+	mutex_unlock(&nvq->vq.mutex);
+}
+
+static int vhost_net_netdev_event(struct notifier_block *nb,
+				  unsigned long event, void *ptr)
+{
+	struct ptr_ring *target_ring;
+	struct vhost_net *n;
+
+	if (event != NETDEV_XSK_POOL_DISABLE)
+		return NOTIFY_DONE;
+
+	target_ring = tun_xsk_get_teardown_ring(netdev_notifier_info_to_dev(ptr));
+	if (!target_ring)
+		return NOTIFY_DONE;
+
+	mutex_lock(&vhost_net_list_lock);
+	list_for_each_entry(n, &vhost_net_list, node) {
+		struct vhost_net_virtqueue *nvq;
+
+		nvq = &n->vqs[VHOST_NET_VQ_RX];
+		if (nvq->rx_ring == target_ring)
+			vhost_net_drop_xdp_descs(nvq, target_ring);
+	}
+	mutex_unlock(&vhost_net_list_lock);
+
+	return NOTIFY_DONE;
+}
+
+static struct notifier_block vhost_net_notifier = {
+	.notifier_call = vhost_net_netdev_event,
+};
+
 static int __init vhost_net_init(void)
 {
 	int rc;
@@ -1903,10 +1964,20 @@ static int __init vhost_net_init(void)
 
 	net_zcopy_register(UBUF_TYPE_VHOST, vhost_zerocopy_complete);
 
+	rc = register_netdevice_notifier(&vhost_net_notifier);
+	if (rc)
+		goto err_zcopy;
+
 	rc = misc_register(&vhost_net_misc);
 	if (rc)
-		net_zcopy_register(UBUF_TYPE_VHOST, NULL);
+		goto err_notifier;
 
+	return 0;
+
+err_notifier:
+	unregister_netdevice_notifier(&vhost_net_notifier);
+err_zcopy:
+	net_zcopy_register(UBUF_TYPE_VHOST, NULL);
 	return rc;
 }
 module_init(vhost_net_init);
@@ -1914,6 +1985,7 @@ module_init(vhost_net_init);
 static void __exit vhost_net_exit(void)
 {
 	misc_deregister(&vhost_net_misc);
+	unregister_netdevice_notifier(&vhost_net_notifier);
 	net_zcopy_register(UBUF_TYPE_VHOST, NULL);
 }
 module_exit(vhost_net_exit);
-- 
2.43.0

