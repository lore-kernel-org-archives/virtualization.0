Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524541;
	b=gQTEbG3pwQM5e/hVgAs77mtCgAfDT4ChkBdcMGpc9oNCNGYgD74fqnHu7ItGtf57yWDr
	 XFITCfuuVlQzHcaxh8ylEB7AvfjAas0BxRRKFkuYz0aClEAGOcl4KVa8toHFNyjgnB0FZ
	 trMLOl9HeDAb6oFdTCzvnbCpS739jcOQEB0AYfow7m4YYzXgcFdpCSi6Rk+E3N94KnAkY
	 5VSUVrIwgpQWqbrq4qO8SlYYVXzFoOklWBPGJ9PwlDGXReIaTOGhZNT0rK8p4MWuNBT5Q
	 71cWcnKOoI34Oix60LFEo5NZY4V08qncm4iZ9fxaDhbf/V2nglsBMrgRygyJ84q8ASg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524541;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Transfer-Encoding;
	bh=FUqKWCiIbyzMoEH7Z3TSYCh6dU05xJqztjTnSo4GttA=;
	b=PrKHe7vugxx6p6tKL911yiC70b/WGsYjmbYqPAU0Ov7JE/cv9BnZmaZzCnjq62tFWaHr
	 97hW3TMvTcGbeQIYhBoYJcjwrFhaxBaN1yskoCneDygDHqWy/ZOy3rjPAgi9lbmViEyt2
	 BYenH8IZPUECwTK2YX/uLbgxwusu92JTHpOKQGHLYqPq4/jjeLaU42P9kQ/VW0oLn2MlN
	 eR9YuDthBuHnQtBOqsqyOmL3z8JQQrZFQz1i3Zd8vqfnomn/tTH6PA5abpFEx8jx+rUse
	 RYtuGTkC5xov20by/5fazZJpTKlYvF39DNYQ2ODtUDCichuQrMaW6Vfze6W2vCSN01w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HB3JcLx5;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2399C606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2399C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HB3JcLx5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797524540;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FUqKWCiIbyzMoEH7Z3TSYCh6dU05xJqztjTnSo4GttA=;
	b=HB3JcLx5/PJ3bL1S9FbTkTi00QNMAM0xZmHh2GQo+zlzpHfPrQI5/HmNDPaeJDGvRC1S08
	LBXNcgqRoTn0xaTWasDR1+3QY3C6EwsbfW3CcS1mzBDSWCEFO9mzaDCQBbzRMIDQE8jmqA
	D4H+nDW15vW9g7i2p3SxycpvmK63Nzw=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-175-tvMdIBKPMh-_UCFxMcWSMg-1; Thu,
 17 Dec 2026 16:22:14 +0000
X-MC-Unique: tvMdIBKPMh-_UCFxMcWSMg-1
X-Mimecast-MFC-AGG-ID: tvMdIBKPMh-_UCFxMcWSMg_1797524532
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D0FC5195609D;
	Thu, 17 Dec 2026 16:22:12 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 18BBD30000E7;
	Thu, 17 Dec 2026 16:22:09 +0000 (UTC)
From: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
To: mst@redhat.com
Cc: Jason Wang <jasowangio@gmail.com>,
	kdutta@redhat.com,
	lvivier@redhat.com,
	Dragos Tatulea DE <dtatulea@nvidia.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev,
	Yongji Xie <xieyongji@bytedance.com>,
	Maxime Coquelin <mcoqueli@redhat.com>
Subject: [PATCH 2/3] tools/virtio: test link down with a held link announcement
Date: Thu, 17 Dec 2026 17:22:00 +0100
Message-ID: <20261217162201.2446502-3-eperezma@redhat.com>
In-Reply-To: <20261217162201.2446502-1-eperezma@redhat.com>
References: <20261217162201.2446502-1-eperezma@redhat.com>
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
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: H3cAO9XNtrNFF2rES_NKUmh4-2V6WNnqn_Nd0radBOg_1797524532
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check that bringing the interface down does not wait for a link
announcement whose acknowledgment the device holds. Before commit
"virtio_net: announce the link from its own work", virtnet_close()
waits with rtnl_lock held for the config work, which sends the
acknowledgment.

The device can now hold the acknowledgment. The operation done
meanwhile has a timeout, after which the test answers the held command,
so the kernel recovers and the following tests can run.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Eugenio Pérez <eperezma@redhat.com>
---
 tools/virtio/vduse_net_test.c   | 107 ++++++++++++++++++++++++++++++--
 tools/virtio/vduse_net_test.rst |   9 ++-
 2 files changed, 109 insertions(+), 7 deletions(-)

diff --git a/tools/virtio/vduse_net_test.c b/tools/virtio/vduse_net_test.c
index a04222d80cba..0e55fa35a3f4 100644
--- a/tools/virtio/vduse_net_test.c
+++ b/tools/virtio/vduse_net_test.c
@@ -70,7 +70,8 @@ static pthread_t dev_thread;
 
 static pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;
 static pthread_cond_t cond = PTHREAD_COND_INITIALIZER;
-static unsigned int announce_acks;
+static bool hold_announce;
+static unsigned int announce_acks, announce_pending;
 
 static int ntests, nfail;
 static char ifname[IF_NAMESIZE];
@@ -195,13 +196,24 @@ static void process_tx(void)
 	}
 }
 
-static void ack_announce(void)
+/* Returns false if the acknowledgment must be held. */
+static bool ack_announce(void)
 {
+	bool hold;
+
 	pthread_mutex_lock(&lock);
-	announce_acks++;
+	hold = hold_announce;
+	if (hold) {
+		announce_pending = 1;
+	} else {
+		announce_pending = 0;
+		announce_acks++;
+	}
 	pthread_cond_broadcast(&cond);
 	pthread_mutex_unlock(&lock);
-	set_net_status(VIRTIO_NET_S_LINK_UP);
+	if (!hold)
+		set_net_status(VIRTIO_NET_S_LINK_UP);
+	return !hold;
 }
 
 static void process_cvq(void)
@@ -235,8 +247,8 @@ static void process_cvq(void)
 		if (!hdr || !ack)
 			return;
 
-		if (hdr->class == VIRTIO_NET_CTRL_ANNOUNCE)
-			ack_announce();
+		if (hdr->class == VIRTIO_NET_CTRL_ANNOUNCE && !ack_announce())
+			return;
 		*ack = VIRTIO_NET_OK;
 		push_used(CVQ, head, sizeof(*ack));
 		vq->last_avail++;
@@ -312,6 +324,16 @@ static void *device_loop(void *arg)
 	}
 }
 
+/* Releasing the acknowledgment kicks the control virtqueue to complete it. */
+static void set_hold_announce(bool hold)
+{
+	pthread_mutex_lock(&lock);
+	hold_announce = hold;
+	pthread_mutex_unlock(&lock);
+	if (!hold)
+		eventfd_write(vqs[CVQ].kickfd, 1);
+}
+
 static unsigned int counter_get(unsigned int *counter)
 {
 	unsigned int v;
@@ -345,6 +367,14 @@ static void request_announce(void)
 		bail("VDUSE_DEV_INJECT_CONFIG_IRQ");
 }
 
+/* Request a link announcement and hold its acknowledgment. */
+static bool hold_announcement(void)
+{
+	set_hold_announce(true);
+	request_announce();
+	return wait_for(&announce_pending, 1);
+}
+
 static int vduse_create(uint64_t features)
 {
 	struct virtio_net_config *netcfg;
@@ -402,6 +432,8 @@ static void device_start(uint64_t features)
 	wake_fd = eventfd(0, EFD_NONBLOCK);
 	if (wake_fd < 0)
 		bail("eventfd");
+	hold_announce = false;
+	announce_pending = 0;
 	errno = pthread_create(&dev_thread, NULL, device_loop, NULL);
 	if (errno)
 		bail("pthread_create");
@@ -497,6 +529,43 @@ static int vdpa_cmd(uint8_t cmd)
 	return ret;
 }
 
+struct timed_op {
+	int (*fn)(void);
+	int ret;
+};
+
+static void *timed_op_thread(void *p)
+{
+	struct timed_op *op = p;
+
+	op->ret = op->fn();
+	return NULL;
+}
+
+/*
+ * Returns -ETIMEDOUT if fn() does not complete in TIMEOUT_SEC seconds. In
+ * that case the held control commands are answered, so fn() can finish
+ * and the following tests can run.
+ */
+static int run_timed(int (*fn)(void))
+{
+	struct timed_op op = { .fn = fn };
+	struct timespec ts;
+	pthread_t t;
+
+	errno = pthread_create(&t, NULL, timed_op_thread, &op);
+	if (errno)
+		bail("pthread_create");
+	clock_gettime(CLOCK_REALTIME, &ts);
+	ts.tv_sec += TIMEOUT_SEC;
+	if (pthread_timedjoin_np(t, NULL, &ts) == ETIMEDOUT) {
+		set_hold_announce(false);
+		pthread_join(t, NULL);
+		return -ETIMEDOUT;
+	}
+	return op.ret;
+}
+
 static void write_file(const char *path, const char *s)
 {
 	int fd;
@@ -560,6 +629,11 @@ static int set_link(bool up)
 	return ret;
 }
 
+static int link_down(void)
+{
+	return set_link(false);
+}
+
 /* Create the device, bind it to virtio-net and bring its interface up. */
 static void attach(void)
 {
@@ -582,6 +656,13 @@ static void attach(void)
 
 static void detach(void)
 {
+	unsigned int acks = counter_get(&announce_acks);
+	bool pending = counter_get(&announce_pending);
+
+	set_hold_announce(false);
+	/* Removing the device while the announcement runs breaks it. */
+	if (pending)
+		wait_for(&announce_acks, acks + 1);
 	vdpa_cmd(VDPA_CMD_DEV_DEL);
 	device_stop();
 }
@@ -613,6 +694,19 @@ static void test_announce(void)
 	detach();
 }
 
+static void test_held_op(const char *name, int (*fn)(void))
+{
+	int ret;
+
+	attach();
+	if (hold_announcement())
+		ret = run_timed(fn);
+	else
+		ret = -ENOMSG;
+	result(!ret, name);
+	detach();
+}
+
 static void test_remove(void)
 {
 	const char *name = "device removal";
@@ -649,6 +743,7 @@ int main(void)
 
 	test_allowlist();
 	test_announce();
+	test_held_op("link down with a held link announcement", link_down);
 	test_remove();
 
 	printf("1..%d\n", ntests);
diff --git a/tools/virtio/vduse_net_test.rst b/tools/virtio/vduse_net_test.rst
index 91a5c201d85b..614f276d1c16 100644
--- a/tools/virtio/vduse_net_test.rst
+++ b/tools/virtio/vduse_net_test.rst
@@ -4,7 +4,8 @@ VDUSE virtio-net control virtqueue test
 =======================================
 
 ``vduse_net_test`` creates a VDUSE virtio-net device, binds it to virtio-net
-through virtio-vdpa and checks how the driver uses its control virtqueue.
+through virtio-vdpa and checks how the driver uses its control virtqueue,
+including when the device holds the acknowledgment of a link announcement.
 The device runs in a thread of the test, so no other userspace tool is
 needed.
 
@@ -25,10 +26,16 @@ Then run::
 The output follows the TAP format, and the exit status is not zero if any
 test fails.
 
+The operations done while the device holds an acknowledgment have a timeout
+of 5 seconds. When it expires, the test reports the failure and answers the
+held command, so the kernel recovers and the following tests can run.
+
 The tests cover:
 
 - The VDUSE allowlist: ``VIRTIO_NET_F_CTRL_VQ`` is accepted with
   ``VIRTIO_NET_F_GUEST_ANNOUNCE`` and the features that do not use the
   control virtqueue.
 - A link announcement requested by the device is acknowledged.
+- Bringing the interface down does not wait for a link announcement whose
+  acknowledgment the device holds.
 - A device that answers every command can be removed.
-- 
2.56.1

