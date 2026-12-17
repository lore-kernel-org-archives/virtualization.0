Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524542;
	b=dJGAaTvjG2jspgJHWwn44yn595ZCR7DleNrQVdgvc0mM4HTs3jA0rVaGYN76zxo5Knjx
	 K85knTumnQsOT/eiwFdyAF+INo4omCRZ0MdfKKMS8wabcuXkgAo6d7mrXx+mCdf4gBLd7
	 +RgD/kDKdWe21y++h4xBkBqXOeRfvrHWoVeR2hssS2WieWzjItcbyAiulUPh4P/vzNEgK
	 33OTas0QrHGmj/2/dCt6U0ibstchSfoHLDN6meUkMyx51eiaU272DqMd0ys9xu9GvxLSy
	 UKnmIGJQjwezkon9cRiAzrlc+QhIKVUcsqA5o4fRoDY+DBJ4Z9tMuR/4EX7SuU/OtDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524542;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Transfer-Encoding;
	bh=2hRksgo5zMYnKRJrtOO0kniunMxxz53LphnMgPK6AJk=;
	b=W8u2Z16on0oh3qxtWDE4OpDs7xNvaJmpRJlRLsKzuZCCOfNyTKTSZ3X6pHdXgVdQdTdu
	 M/Q8jQcRnoiS6jLY11gbpkgyQO/qk97hj0vYHO5mlUg8RqDomsp647G2qi8QvM6BeLv3K
	 LmqJE31BNu66zZEZh4tYhvVnZgAAkpAke3BvkBjDPXotXCTqieYxSVwlQcVJbmsJNso0h
	 T+PVlWvvTYs7MTXsKe4pzkzUfHeFQpAO43MFdaLoSBtK3gIOJvwSisGLmKQTVsBIBWNWD
	 1+QFY71mHVdt/26ky3m99CiLlJAzfse9V174rFJbCFzG3TWqsluIOoJ2fycnBYWZ4/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cqeKWW09;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35740606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35740606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cqeKWW09
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797524541;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2hRksgo5zMYnKRJrtOO0kniunMxxz53LphnMgPK6AJk=;
	b=cqeKWW09bfB/g1rdw0sKrexgQ264DMZ8vL/zcBf+Vur/pTSDScgBgo08UXeRVVPHWqqlCb
	wcpcmPzHwIgHLSWwUuzCwaX8OIcpd2By2Cw8FlkE+XMes/pY7Ut15U3iM11YXU5o0P4/TR
	MArq+3wOaYH3JwWTJK/7DahZsJk7LA4=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-410-NxyJ11fbPD-OKF-1DUHrYQ-1; Thu,
 17 Dec 2026 16:22:17 +0000
X-MC-Unique: NxyJ11fbPD-OKF-1DUHrYQ-1
X-Mimecast-MFC-AGG-ID: NxyJ11fbPD-OKF-1DUHrYQ_1797524536
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D60B9195609E;
	Thu, 17 Dec 2026 16:22:15 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 417D13001448;
	Thu, 17 Dec 2026 16:22:13 +0000 (UTC)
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
Subject: [PATCH 3/3] tools/virtio: test device removal with a held link announcement
Date: Thu, 17 Dec 2026 17:22:01 +0100
Message-ID: <20261217162201.2446502-4-eperezma@redhat.com>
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
X-Mimecast-MFC-PROC-ID: oWut_UrzXj2UO5CWFhbG9bUS_TVJV2w-oUJ1lfQ6-7w_1797524536
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check that removing the device with VDPA_CMD_DEV_DEL, or unbinding it
from virtio-net, completes while the device holds the acknowledgment of
a link announcement. Before commit "virtio_net: break the device if an
announcement blocks removal", virtnet_remove() waits forever for the
announce work, with the global vdpa_dev_lock held in the first case.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Eugenio Pérez <eperezma@redhat.com>
---
 tools/virtio/vduse_net_test.c   | 33 +++++++++++++++++++++++++++++++--
 tools/virtio/vduse_net_test.rst |  2 ++
 2 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/tools/virtio/vduse_net_test.c b/tools/virtio/vduse_net_test.c
index 0e55fa35a3f4..d7615db772bb 100644
--- a/tools/virtio/vduse_net_test.c
+++ b/tools/virtio/vduse_net_test.c
@@ -74,7 +74,7 @@ static bool hold_announce;
 static unsigned int announce_acks, announce_pending;
 
 static int ntests, nfail;
-static char ifname[IF_NAMESIZE];
+static char ifname[IF_NAMESIZE], virtio_name[64];
 
 static void bail(const char *msg)
 {
@@ -595,13 +595,19 @@ static void bind_virtio_vdpa(void)
 
 static void find_netdev(void)
 {
+	char path[PATH_MAX], *p;
 	glob_t g;
 
 	if (glob(VDPA_DEV "/virtio*/net/*", 0, NULL, &g)) {
 		errno = ENODEV;
 		bail("virtio-net interface");
 	}
-	snprintf(ifname, sizeof(ifname), "%s", strrchr(g.gl_pathv[0], '/') + 1);
+	snprintf(path, sizeof(path), "%s", g.gl_pathv[0]);
+	snprintf(ifname, sizeof(ifname), "%s", strrchr(path, '/') + 1);
+	/* virtio_unbind() wants the virtio device name, not the netdev one. */
+	*strstr(path, "/net/") = '\0';
+	p = strrchr(path, '/') + 1;
+	snprintf(virtio_name, sizeof(virtio_name), "%s", p);
 	globfree(&g);
 }
 
@@ -634,6 +640,25 @@ static int link_down(void)
 	return set_link(false);
 }
 
+static int vdpa_dev_del(void)
+{
+	return vdpa_cmd(VDPA_CMD_DEV_DEL);
+}
+
+static int virtio_unbind(void)
+{
+	int fd, ret = 0;
+
+	fd = open("/sys/bus/virtio/drivers/virtio_net/unbind",
+		  O_WRONLY | O_CLOEXEC);
+	if (fd < 0)
+		return -errno;
+	if (write(fd, virtio_name, strlen(virtio_name)) < 0)
+		ret = -errno;
+	close(fd);
+	return ret;
+}
+
 /* Create the device, bind it to virtio-net and bring its interface up. */
 static void attach(void)
 {
@@ -744,6 +769,10 @@ int main(void)
 	test_allowlist();
 	test_announce();
 	test_held_op("link down with a held link announcement", link_down);
+	test_held_op("device removal with a held link announcement",
+		     vdpa_dev_del);
+	test_held_op("driver unbind with a held link announcement",
+		     virtio_unbind);
 	test_remove();
 
 	printf("1..%d\n", ntests);
diff --git a/tools/virtio/vduse_net_test.rst b/tools/virtio/vduse_net_test.rst
index 614f276d1c16..b682c6e9446c 100644
--- a/tools/virtio/vduse_net_test.rst
+++ b/tools/virtio/vduse_net_test.rst
@@ -38,4 +38,6 @@ The tests cover:
 - A link announcement requested by the device is acknowledged.
 - Bringing the interface down does not wait for a link announcement whose
   acknowledgment the device holds.
+- Removing the device, or unbinding it from virtio-net, completes while
+  the device holds the acknowledgment of a link announcement.
 - A device that answers every command can be removed.
-- 
2.56.1

