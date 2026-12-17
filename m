Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524536;
	b=iJh5lQMUUfZx4jlQ4Yo0a3cOOVyBioUs1oanZaYtPxnMw2xyQzzdV9CwIVO45PtYHkoD
	 wTOPVLsDYh2IaC4qQI0gQOjAAolSb2pnWa1OPHGFHoVvOUX/HUZXCUG0SRA7o7noanj0y
	 TLy/KFvQ4GtQB+1INe9GcCMl90Kal6kO/dMd3WJ0NvlVoyCbxyc7Cz1nibNAbLXxdOe0p
	 D2tspYWa2SUX1bsWXxNAD5PlJi//alJv/f54TW63MR+r/KTYyGyVBFE4F9VfGALBHEHnh
	 FjlB7+Ou3Ir+3d4hLNnDDG8wI7/5tId0RSCFS3MsSti5dtL6I6Z5XRE9bLZa1MszUFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524536;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Transfer-Encoding;
	bh=uqQBYnhvoIu2mtG7XeZIuCFuNpyFSaJUdFZUIVPtPYQ=;
	b=G5jjuZ6qcwE5xCqQwMOGGDLpgI2hpIhFgwNIWnXhS++/CJa0FrtG6K+WElas0BEPMLBp
	 7nVeu8IDwyhqHwf1h66g7yIUxnm1csjlL7JxJlBmv561pZjEQET1YdpdrXbl7bMMbMqdk
	 A0SPf/K4XFhKpRETrTmsUps/hmkQ/YYxcSMPWLKQd85VYN4eHxJ/qfFgKvq9NterJbLXO
	 GfAS+5WavwvZ8d3yIhNZR0mwYmXPb54slytJKiQf8sO6p0l3H9hSfogkXpUxOQAl9Ej6+
	 R8E5u7ad+tjYhO8MYhFp6SMWazSNCL5fa9lW/gnDUXyL02i9UrMKeVPMngeVIBs+2Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DhdQG5wV;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE013606A323
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE013606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DhdQG5wV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797524534;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uqQBYnhvoIu2mtG7XeZIuCFuNpyFSaJUdFZUIVPtPYQ=;
	b=DhdQG5wV6F/W4BvC0F5iBBR/tKGsPyj5jB4fZLZZGwahL3tn30GoLajK+92278iLpnsdbB
	4YHJgEeAiBZL9tLOF3CPBZeswGWSrZ6iUKkSDu9FrKqAARw36N7FgB7LVV0JJgTNCIE7vb
	ZTnBFGS/fgOa6c1vpYboda3YH3LzGsQ=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-368-yt8Ce2TvOPa18hTIxjQwAQ-1; Thu,
 17 Dec 2026 16:22:10 +0000
X-MC-Unique: yt8Ce2TvOPa18hTIxjQwAQ-1
X-Mimecast-MFC-AGG-ID: yt8Ce2TvOPa18hTIxjQwAQ_1797524529
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A8E2219560AF;
	Thu, 17 Dec 2026 16:22:09 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 02BB230000E7;
	Thu, 17 Dec 2026 16:22:06 +0000 (UTC)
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
Subject: [PATCH 1/3] tools/virtio: add a VDUSE virtio-net control virtqueue test
Date: Thu, 17 Dec 2026 17:21:59 +0100
Message-ID: <20261217162201.2446502-2-eperezma@redhat.com>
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
X-Mimecast-MFC-PROC-ID: LrGbGLgvKIy6aGyaIKXcmo1EBH8WkmDYYK_pH7UHZC0_1797524529
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add vduse_net_test, which creates a VDUSE virtio-net device served by a
thread of the test, binds it to virtio-net through virtio-vdpa, and
checks how the driver uses the control virtqueue.

This first version checks that VDUSE accepts VIRTIO_NET_F_CTRL_VQ
with VIRTIO_NET_F_GUEST_ANNOUNCE and the features that do not use the
control virtqueue, that a link announcement is acknowledged, and that a
device answering every command can be removed.  The test negotiates
VDUSE_F_NET_CTRL_VQ and fails if the kernel does not support it.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Eugenio Pérez <eperezma@redhat.com>
---
 tools/virtio/.gitignore         |   1 +
 tools/virtio/Makefile           |   7 +-
 tools/virtio/vduse_net_test.c   | 657 ++++++++++++++++++++++++++++++++
 tools/virtio/vduse_net_test.rst |  34 ++
 4 files changed, 697 insertions(+), 2 deletions(-)
 create mode 100644 tools/virtio/vduse_net_test.c
 create mode 100644 tools/virtio/vduse_net_test.rst

diff --git a/tools/virtio/.gitignore b/tools/virtio/.gitignore
index 9f3ebfa2c3b6..6afec302a041 100644
--- a/tools/virtio/.gitignore
+++ b/tools/virtio/.gitignore
@@ -3,5 +3,6 @@
 virtio_test
 vhost_net_test
 vhost_log_test
+vduse_net_test
 vringh_test
 virtio-trace/trace-agent
diff --git a/tools/virtio/Makefile b/tools/virtio/Makefile
index a4af5140a1cd..7e3ba28eea8b 100644
--- a/tools/virtio/Makefile
+++ b/tools/virtio/Makefile
@@ -1,12 +1,14 @@
 # SPDX-License-Identifier: GPL-2.0
 all: test mod
-test: virtio_test vringh_test vhost_net_test vhost_log_test
+test: virtio_test vringh_test vhost_net_test vhost_log_test vduse_net_test
 virtio_test: virtio_ring.o virtio_test.o
 vringh_test: vringh_test.o vringh.o virtio_ring.o
 vhost_net_test: virtio_ring.o vhost_net_test.o
 vhost_log_test: vhost_log_test.o
 # This test uses only the userspace API, without the virtio kernel shims.
 vhost_log_test vhost_log_test.o: CFLAGS = -g -O2 -Wall -Wextra -Werror -pthread -I../../usr/include
+vduse_net_test: vduse_net_test.o
+vduse_net_test vduse_net_test.o: CFLAGS = -g -O2 -Wall -Wextra -Werror -pthread -I../../usr/include
 
 try-run = $(shell set -e;		\
 	if ($(1)) >/dev/null 2>&1;	\
@@ -55,7 +57,8 @@ oot-clean: OOT_BUILD+=clean
 
 .PHONY: all test mod clean vhost oot oot-clean oot-build
 clean:
-	${RM} *.o vringh_test virtio_test vhost_net_test vhost_log_test vhost_test/*.o \
+	${RM} *.o vringh_test virtio_test vhost_net_test vhost_log_test vduse_net_test \
+              vhost_test/*.o \
               vhost_test/.*.cmd vhost_test/Module.symvers \
               vhost_test/modules.order *.d
 -include *.d
diff --git a/tools/virtio/vduse_net_test.c b/tools/virtio/vduse_net_test.c
new file mode 100644
index 000000000000..a04222d80cba
--- /dev/null
+++ b/tools/virtio/vduse_net_test.c
@@ -0,0 +1,657 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Exercise the virtio-net control virtqueue with a VDUSE device. */
+#define _GNU_SOURCE
+#include <endian.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <glob.h>
+#include <limits.h>
+#include <net/if.h>
+#include <poll.h>
+#include <pthread.h>
+#include <stdbool.h>
+#include <stddef.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/eventfd.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/socket.h>
+#include <time.h>
+#include <unistd.h>
+#include <linux/genetlink.h>
+#include <linux/netlink.h>
+#include <linux/vdpa.h>
+#include <linux/vduse.h>
+#include <linux/virtio_config.h>
+#include <linux/virtio_ids.h>
+#include <linux/virtio_net.h>
+#include <linux/virtio_ring.h>
+
+#define DEV_NAME	"vduse-net-test"
+#define VDPA_DEV	"/sys/bus/vdpa/devices/" DEV_NAME
+#define QSIZE		256
+#define TXQ		1
+#define CVQ		2
+#define NUM_VQS		3
+#define MAX_MAPS	64
+#define TIMEOUT_SEC	5
+
+#define BIT_ULL(n)	(1ULL << (n))
+#define BASE_FEATURES	(BIT_ULL(VIRTIO_F_VERSION_1) |			\
+			 BIT_ULL(VIRTIO_F_ACCESS_PLATFORM) |		\
+			 BIT_ULL(VIRTIO_NET_F_MAC) |			\
+			 BIT_ULL(VIRTIO_NET_F_STATUS) |			\
+			 BIT_ULL(VIRTIO_NET_F_CTRL_VQ) |		\
+			 BIT_ULL(VIRTIO_NET_F_GUEST_ANNOUNCE))
+
+struct map {
+	uint64_t start, last;
+	void *addr;
+};
+
+struct vq {
+	bool ready;
+	uint32_t num;
+	uint16_t last_avail;
+	struct vring_desc *desc;
+	struct vring_avail *avail;
+	struct vring_used *used;
+	int kickfd;
+};
+
+static int ctrl_fd = -1, dev_fd = -1, wake_fd = -1;
+static struct map maps[MAX_MAPS];
+static int nmaps;
+static struct vq vqs[NUM_VQS];
+static pthread_t dev_thread;
+
+static pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;
+static pthread_cond_t cond = PTHREAD_COND_INITIALIZER;
+static unsigned int announce_acks;
+
+static int ntests, nfail;
+static char ifname[IF_NAMESIZE];
+
+static void bail(const char *msg)
+{
+	printf("Bail out! %s: %s\n", msg, strerror(errno));
+	exit(1);
+}
+
+static void result(bool ok, const char *name)
+{
+	printf("%sok %d - %s\n", ok ? "" : "not ", ++ntests, name);
+	if (!ok)
+		nfail++;
+}
+
+static void set_net_status(uint16_t status)
+{
+	struct {
+		struct vduse_config_data hdr;
+		__le16 status;
+	} data = {
+		.hdr.offset = offsetof(struct virtio_net_config, status),
+		.hdr.length = sizeof(data.status),
+		.status = htole16(status),
+	};
+
+	if (ioctl(dev_fd, VDUSE_DEV_SET_CONFIG, &data))
+		bail("VDUSE_DEV_SET_CONFIG");
+}
+
+static void *iova_to_va(uint64_t iova, uint64_t len)
+{
+	struct vduse_iotlb_entry entry = { .start = iova, .last = iova + len - 1 };
+	int prot = 0, fd, i;
+	void *addr;
+
+	for (i = 0; i < nmaps; i++)
+		if (iova >= maps[i].start && iova + len - 1 <= maps[i].last)
+			return (char *)maps[i].addr + (iova - maps[i].start);
+
+	fd = ioctl(dev_fd, VDUSE_IOTLB_GET_FD, &entry);
+	if (fd < 0)
+		return NULL;
+	if (entry.perm & VDUSE_ACCESS_RO)
+		prot |= PROT_READ;
+	if (entry.perm & VDUSE_ACCESS_WO)
+		prot |= PROT_WRITE | PROT_READ;
+	addr = mmap(NULL, entry.last - entry.start + 1, prot, MAP_SHARED, fd,
+		    entry.offset);
+	close(fd);
+	if (addr == MAP_FAILED)
+		bail("mmap of the VDUSE IOTLB");
+	if (nmaps == MAX_MAPS)
+		bail("too many IOTLB mappings");
+	maps[nmaps++] = (struct map){ entry.start, entry.last, addr };
+	return (char *)addr + (iova - entry.start);
+}
+
+static void unmap_range(uint64_t start, uint64_t last)
+{
+	int i = 0;
+
+	while (i < nmaps) {
+		if (maps[i].last < start || maps[i].start > last) {
+			i++;
+			continue;
+		}
+		munmap(maps[i].addr, maps[i].last - maps[i].start + 1);
+		maps[i] = maps[--nmaps];
+	}
+}
+
+static void setup_vq(int idx)
+{
+	struct vduse_vq_info info = { .index = idx };
+	struct vq *vq = &vqs[idx];
+	struct vduse_vq_eventfd ev = { .index = idx, .fd = vq->kickfd };
+
+	if (ioctl(dev_fd, VDUSE_VQ_GET_INFO, &info))
+		bail("VDUSE_VQ_GET_INFO");
+	if (!info.ready)
+		return;
+	vq->num = info.num;
+	vq->last_avail = info.split.avail_index;
+	vq->desc = iova_to_va(info.desc_addr, info.num * sizeof(*vq->desc));
+	vq->avail = iova_to_va(info.driver_addr,
+			       sizeof(*vq->avail) + info.num * sizeof(uint16_t));
+	vq->used = iova_to_va(info.device_addr, sizeof(*vq->used) +
+			      info.num * sizeof(struct vring_used_elem));
+	vq->ready = vq->desc && vq->avail && vq->used;
+
+	/* VDUSE drops the kick eventfd when the device is reset. */
+	if (ioctl(dev_fd, VDUSE_VQ_SETUP_KICKFD, &ev))
+		bail("VDUSE_VQ_SETUP_KICKFD");
+}
+
+static void push_used(int idx, uint16_t head, uint32_t len)
+{
+	struct vq *vq = &vqs[idx];
+	uint16_t used_idx = le16toh(vq->used->idx);
+	uint32_t irq = idx;
+
+	vq->used->ring[used_idx % vq->num].id = htole32(head);
+	vq->used->ring[used_idx % vq->num].len = htole32(len);
+	__atomic_thread_fence(__ATOMIC_RELEASE);
+	vq->used->idx = htole16(used_idx + 1);
+	ioctl(dev_fd, VDUSE_VQ_INJECT_IRQ, &irq);
+}
+
+static void process_tx(void)
+{
+	struct vq *vq = &vqs[TXQ];
+
+	if (!vq->ready)
+		return;
+	while (vq->last_avail != le16toh(vq->avail->idx)) {
+		__atomic_thread_fence(__ATOMIC_ACQUIRE);
+		push_used(TXQ, le16toh(vq->avail->ring[vq->last_avail % vq->num]), 0);
+		vq->last_avail++;
+	}
+}
+
+static void ack_announce(void)
+{
+	pthread_mutex_lock(&lock);
+	announce_acks++;
+	pthread_cond_broadcast(&cond);
+	pthread_mutex_unlock(&lock);
+	set_net_status(VIRTIO_NET_S_LINK_UP);
+}
+
+static void process_cvq(void)
+{
+	struct vq *vq = &vqs[CVQ];
+
+	if (!vq->ready)
+		return;
+	while (vq->last_avail != le16toh(vq->avail->idx)) {
+		struct virtio_net_ctrl_hdr *hdr = NULL;
+		virtio_net_ctrl_ack *ack = NULL;
+		uint16_t head, i;
+
+		__atomic_thread_fence(__ATOMIC_ACQUIRE);
+		head = le16toh(vq->avail->ring[vq->last_avail % vq->num]);
+		for (i = head;; i = le16toh(vq->desc[i].next)) {
+			struct vring_desc *d = &vq->desc[i];
+			void *buf = iova_to_va(le64toh(d->addr), le32toh(d->len));
+
+			if (!buf)
+				return;
+			if (!(le16toh(d->flags) & VRING_DESC_F_WRITE)) {
+				if (!hdr)
+					hdr = buf;
+			} else {
+				ack = buf;
+			}
+			if (!(le16toh(d->flags) & VRING_DESC_F_NEXT))
+				break;
+		}
+		if (!hdr || !ack)
+			return;
+
+		if (hdr->class == VIRTIO_NET_CTRL_ANNOUNCE)
+			ack_announce();
+		*ack = VIRTIO_NET_OK;
+		push_used(CVQ, head, sizeof(*ack));
+		vq->last_avail++;
+	}
+}
+
+static void handle_request(void)
+{
+	struct vduse_dev_response resp = { 0 };
+	struct vduse_dev_request req;
+	int i;
+
+	if (read(dev_fd, &req, sizeof(req)) != sizeof(req))
+		bail("read of a VDUSE request");
+	resp.request_id = req.request_id;
+	resp.result = VDUSE_REQ_RESULT_OK;
+
+	switch (req.type) {
+	case VDUSE_GET_VQ_STATE:
+		resp.vq_state.index = req.vq_state.index;
+		resp.vq_state.split.avail_index = vqs[req.vq_state.index].last_avail;
+		break;
+	case VDUSE_SET_STATUS:
+		if (req.s.status & VIRTIO_CONFIG_S_DRIVER_OK) {
+			for (i = 0; i < NUM_VQS; i++)
+				setup_vq(i);
+		} else if (!req.s.status) {
+			for (i = 0; i < NUM_VQS; i++)
+				vqs[i].ready = false;
+			unmap_range(0, UINT64_MAX);
+		}
+		break;
+	case VDUSE_UPDATE_IOTLB:
+		unmap_range(req.iova.start, req.iova.last);
+		break;
+	default:
+		break;
+	}
+	if (write(dev_fd, &resp, sizeof(resp)) != sizeof(resp))
+		bail("write of a VDUSE response");
+}
+
+static void *device_loop(void *arg)
+{
+	struct pollfd pfd[4] = {
+		{ .fd = dev_fd, .events = POLLIN },
+		{ .fd = vqs[TXQ].kickfd, .events = POLLIN },
+		{ .fd = vqs[CVQ].kickfd, .events = POLLIN },
+		{ .fd = wake_fd, .events = POLLIN },
+	};
+
+	eventfd_t v;
+
+	(void)arg;
+	for (;;) {
+		if (poll(pfd, 4, -1) < 0) {
+			if (errno == EINTR)
+				continue;
+			bail("poll");
+		}
+		if (pfd[0].revents & POLLIN)
+			handle_request();
+		if (pfd[1].revents & POLLIN) {
+			eventfd_read(vqs[TXQ].kickfd, &v);
+			process_tx();
+		}
+		if (pfd[2].revents & POLLIN) {
+			eventfd_read(vqs[CVQ].kickfd, &v);
+			process_cvq();
+		}
+		if (pfd[3].revents & POLLIN)
+			return NULL;
+	}
+}
+
+static unsigned int counter_get(unsigned int *counter)
+{
+	unsigned int v;
+
+	pthread_mutex_lock(&lock);
+	v = *counter;
+	pthread_mutex_unlock(&lock);
+	return v;
+}
+
+static bool wait_for(unsigned int *counter, unsigned int target)
+{
+	struct timespec ts;
+	bool ok;
+
+	clock_gettime(CLOCK_REALTIME, &ts);
+	ts.tv_sec += TIMEOUT_SEC;
+	pthread_mutex_lock(&lock);
+	while (*counter < target)
+		if (pthread_cond_timedwait(&cond, &lock, &ts) == ETIMEDOUT)
+			break;
+	ok = *counter >= target;
+	pthread_mutex_unlock(&lock);
+	return ok;
+}
+
+static void request_announce(void)
+{
+	set_net_status(VIRTIO_NET_S_LINK_UP | VIRTIO_NET_S_ANNOUNCE);
+	if (ioctl(dev_fd, VDUSE_DEV_INJECT_CONFIG_IRQ))
+		bail("VDUSE_DEV_INJECT_CONFIG_IRQ");
+}
+
+static int vduse_create(uint64_t features)
+{
+	struct virtio_net_config *netcfg;
+	struct vduse_dev_config *cfg;
+	int ret = 0;
+
+	cfg = calloc(1, sizeof(*cfg) + sizeof(*netcfg));
+	if (!cfg)
+		bail("calloc");
+	snprintf(cfg->name, sizeof(cfg->name), "%s", DEV_NAME);
+	cfg->device_id = VIRTIO_ID_NET;
+	cfg->features = features;
+	cfg->vq_num = NUM_VQS;
+	cfg->vq_align = 4096;
+	cfg->config_size = sizeof(*netcfg);
+	netcfg = (struct virtio_net_config *)cfg->config;
+	memcpy(netcfg->mac, "\x52\x54\x00\x12\x34\x56", 6);
+	netcfg->status = htole16(VIRTIO_NET_S_LINK_UP);
+	if (ioctl(ctrl_fd, VDUSE_CREATE_DEV, cfg))
+		ret = -errno;
+	free(cfg);
+	return ret;
+}
+
+static void vduse_destroy(void)
+{
+	char name[VDUSE_NAME_MAX] = DEV_NAME;
+
+	ioctl(ctrl_fd, VDUSE_DESTROY_DEV, name);
+}
+
+static void device_start(uint64_t features)
+{
+	char path[64];
+	int i, ret;
+
+	ret = vduse_create(features);
+	if (ret) {
+		errno = -ret;
+		bail("VDUSE_CREATE_DEV");
+	}
+	snprintf(path, sizeof(path), "/dev/vduse/%s", DEV_NAME);
+	dev_fd = open(path, O_RDWR | O_CLOEXEC);
+	if (dev_fd < 0)
+		bail("open of the VDUSE device");
+	for (i = 0; i < NUM_VQS; i++) {
+		struct vduse_vq_config vqc = { .index = i, .max_size = QSIZE };
+
+		if (ioctl(dev_fd, VDUSE_VQ_SETUP, &vqc))
+			bail("VDUSE_VQ_SETUP");
+		vqs[i] = (struct vq){ .kickfd = eventfd(0, EFD_NONBLOCK) };
+		if (vqs[i].kickfd < 0)
+			bail("eventfd");
+	}
+	wake_fd = eventfd(0, EFD_NONBLOCK);
+	if (wake_fd < 0)
+		bail("eventfd");
+	errno = pthread_create(&dev_thread, NULL, device_loop, NULL);
+	if (errno)
+		bail("pthread_create");
+}
+
+static void device_stop(void)
+{
+	int i;
+
+	eventfd_write(wake_fd, 1);
+	pthread_join(dev_thread, NULL);
+	unmap_range(0, UINT64_MAX);
+	for (i = 0; i < NUM_VQS; i++)
+		close(vqs[i].kickfd);
+	close(wake_fd);
+	close(dev_fd);
+	vduse_destroy();
+}
+
+static void nl_put_str(char **p, uint16_t type, const char *s)
+{
+	struct nlattr *a = (struct nlattr *)*p;
+
+	a->nla_type = type;
+	a->nla_len = NLA_HDRLEN + strlen(s) + 1;
+	strcpy((char *)a + NLA_HDRLEN, s);
+	*p += NLA_ALIGN(a->nla_len);
+}
+
+static int nl_request(int sk, char *buf, size_t len)
+{
+	struct nlmsghdr *nlh = (struct nlmsghdr *)buf;
+	char resp[8192];
+	ssize_t n;
+
+	nlh->nlmsg_len = len;
+	if (send(sk, buf, len, 0) < 0)
+		return -errno;
+	n = recv(sk, resp, sizeof(resp), 0);
+	if (n < 0)
+		return -errno;
+	nlh = (struct nlmsghdr *)resp;
+	if (nlh->nlmsg_type == NLMSG_ERROR)
+		return ((struct nlmsgerr *)NLMSG_DATA(nlh))->error;
+	memcpy(buf, resp, n);
+	return 0;
+}
+
+/* Same as "vdpa dev add name DEV_NAME mgmtdev vduse" and "vdpa dev del". */
+static int vdpa_cmd(uint8_t cmd)
+{
+	char buf[1024] = { 0 }, *p;
+	struct nlmsghdr *nlh = (struct nlmsghdr *)buf;
+	struct genlmsghdr *g = NLMSG_DATA(nlh);
+	int sk, ret, family = -1, rem;
+	struct nlattr *a;
+
+	sk = socket(AF_NETLINK, SOCK_RAW | SOCK_CLOEXEC, NETLINK_GENERIC);
+	if (sk < 0)
+		return -errno;
+
+	nlh->nlmsg_type = GENL_ID_CTRL;
+	nlh->nlmsg_flags = NLM_F_REQUEST;
+	g->cmd = CTRL_CMD_GETFAMILY;
+	g->version = 1;
+	p = (char *)g + GENL_HDRLEN;
+	nl_put_str(&p, CTRL_ATTR_FAMILY_NAME, VDPA_GENL_NAME);
+	ret = nl_request(sk, buf, p - buf);
+	if (ret)
+		goto out;
+	a = (struct nlattr *)((char *)g + GENL_HDRLEN);
+	rem = nlh->nlmsg_len - NLMSG_HDRLEN - GENL_HDRLEN;
+	for (; rem >= NLA_HDRLEN; rem -= NLA_ALIGN(a->nla_len),
+	     a = (struct nlattr *)((char *)a + NLA_ALIGN(a->nla_len)))
+		if (a->nla_type == CTRL_ATTR_FAMILY_ID)
+			family = *(uint16_t *)((char *)a + NLA_HDRLEN);
+	ret = -ENOENT;
+	if (family < 0)
+		goto out;
+
+	memset(buf, 0, sizeof(buf));
+	nlh->nlmsg_type = family;
+	nlh->nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK;
+	g->cmd = cmd;
+	g->version = 1;
+	p = (char *)g + GENL_HDRLEN;
+	if (cmd == VDPA_CMD_DEV_NEW)
+		nl_put_str(&p, VDPA_ATTR_MGMTDEV_DEV_NAME, "vduse");
+	nl_put_str(&p, VDPA_ATTR_DEV_NAME, DEV_NAME);
+	ret = nl_request(sk, buf, p - buf);
+out:
+	close(sk);
+	return ret;
+}
+
+static void write_file(const char *path, const char *s)
+{
+	int fd;
+
+	fd = open(path, O_WRONLY | O_CLOEXEC);
+	if (fd < 0 || write(fd, s, strlen(s)) < 0)
+		bail(path);
+	close(fd);
+}
+
+/* The device may be bound to another vDPA bus driver, like vhost_vdpa. */
+static void bind_virtio_vdpa(void)
+{
+	char link[PATH_MAX];
+	ssize_t n;
+
+	n = readlink(VDPA_DEV "/driver", link, sizeof(link) - 1);
+	if (n > 0) {
+		link[n] = '\0';
+		if (!strcmp(strrchr(link, '/') + 1, "virtio_vdpa"))
+			return;
+		write_file(VDPA_DEV "/driver/unbind", DEV_NAME);
+	}
+	write_file(VDPA_DEV "/driver_override", "virtio_vdpa");
+	write_file("/sys/bus/vdpa/drivers/virtio_vdpa/bind", DEV_NAME);
+}
+
+static void find_netdev(void)
+{
+	glob_t g;
+
+	if (glob(VDPA_DEV "/virtio*/net/*", 0, NULL, &g)) {
+		errno = ENODEV;
+		bail("virtio-net interface");
+	}
+	snprintf(ifname, sizeof(ifname), "%s", strrchr(g.gl_pathv[0], '/') + 1);
+	globfree(&g);
+}
+
+static int set_link(bool up)
+{
+	struct ifreq ifr = { 0 };
+	int sk, ret = 0;
+
+	sk = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0);
+	if (sk < 0)
+		return -errno;
+	snprintf(ifr.ifr_name, sizeof(ifr.ifr_name), "%s", ifname);
+	if (ioctl(sk, SIOCGIFFLAGS, &ifr)) {
+		ret = -errno;
+		goto out;
+	}
+	if (up)
+		ifr.ifr_flags |= IFF_UP;
+	else
+		ifr.ifr_flags &= ~IFF_UP;
+	if (ioctl(sk, SIOCSIFFLAGS, &ifr))
+		ret = -errno;
+out:
+	close(sk);
+	return ret;
+}
+
+/* Create the device, bind it to virtio-net and bring its interface up. */
+static void attach(void)
+{
+	int ret;
+
+	device_start(BASE_FEATURES);
+	ret = vdpa_cmd(VDPA_CMD_DEV_NEW);
+	if (ret) {
+		errno = -ret;
+		bail("VDPA_CMD_DEV_NEW");
+	}
+	bind_virtio_vdpa();
+	find_netdev();
+	ret = set_link(true);
+	if (ret) {
+		errno = -ret;
+		bail("SIOCSIFFLAGS");
+	}
+}
+
+static void detach(void)
+{
+	vdpa_cmd(VDPA_CMD_DEV_DEL);
+	device_stop();
+}
+
+static void test_allowlist(void)
+{
+	int ret;
+
+	ret = vduse_create(BASE_FEATURES | BIT_ULL(VIRTIO_NET_F_CSUM) |
+			   BIT_ULL(VIRTIO_NET_F_GUEST_CSUM) |
+			   BIT_ULL(VIRTIO_NET_F_GUEST_TSO4) |
+			   BIT_ULL(VIRTIO_NET_F_HOST_TSO4) |
+			   BIT_ULL(VIRTIO_NET_F_MRG_RXBUF) |
+			   BIT_ULL(VIRTIO_NET_F_GUEST_HDRLEN));
+	if (!ret)
+		vduse_destroy();
+	result(!ret, "control virtqueue with features that do not use it");
+}
+
+static void test_announce(void)
+{
+	const char *name = "link announcement is acknowledged";
+	unsigned int acks;
+
+	attach();
+	acks = counter_get(&announce_acks);
+	request_announce();
+	result(wait_for(&announce_acks, acks + 1), name);
+	detach();
+}
+
+static void test_remove(void)
+{
+	const char *name = "device removal";
+	int ret;
+
+	attach();
+	ret = vdpa_cmd(VDPA_CMD_DEV_DEL);
+	result(!ret, name);
+	device_stop();
+}
+
+int main(void)
+{
+	uint64_t api = VDUSE_API_VERSION;
+	uint64_t features;
+
+	printf("TAP version 13\n");
+	ctrl_fd = open("/dev/vduse/control", O_RDWR | O_CLOEXEC);
+	if (ctrl_fd < 0) {
+		printf("1..0 # SKIP cannot open /dev/vduse/control: %s\n",
+		       strerror(errno));
+		return 0;
+	}
+	if (ioctl(ctrl_fd, VDUSE_SET_API_VERSION, &api))
+		bail("VDUSE_SET_API_VERSION");
+
+	features = BIT_ULL(VDUSE_F_NET_CTRL_VQ);
+	if (ioctl(ctrl_fd, VDUSE_SET_FEATURES, &features))
+		bail("VDUSE_SET_FEATURES");
+
+	/* Leftovers of an interrupted run */
+	vdpa_cmd(VDPA_CMD_DEV_DEL);
+	vduse_destroy();
+
+	test_allowlist();
+	test_announce();
+	test_remove();
+
+	printf("1..%d\n", ntests);
+	printf("# %d passed, %d failed\n", ntests - nfail, nfail);
+	return nfail ? 1 : 0;
+}
diff --git a/tools/virtio/vduse_net_test.rst b/tools/virtio/vduse_net_test.rst
new file mode 100644
index 000000000000..91a5c201d85b
--- /dev/null
+++ b/tools/virtio/vduse_net_test.rst
@@ -0,0 +1,34 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+VDUSE virtio-net control virtqueue test
+=======================================
+
+``vduse_net_test`` creates a VDUSE virtio-net device, binds it to virtio-net
+through virtio-vdpa and checks how the driver uses its control virtqueue.
+The device runs in a thread of the test, so no other userspace tool is
+needed.
+
+It requires root and a test kernel with ``CONFIG_VDPA``,
+``CONFIG_VDPA_USER``, ``CONFIG_VIRTIO_VDPA`` and ``CONFIG_VIRTIO_NET``.
+If the device binds to another vDPA bus driver, like ``vhost_vdpa``, the test
+rebinds it to virtio-vdpa through sysfs. Run it in a disposable VM.
+
+Build it from the kernel source root, after installing the UAPI headers::
+
+  make headers
+  make -C tools/virtio vduse_net_test
+
+Then run::
+
+  ./tools/virtio/vduse_net_test
+
+The output follows the TAP format, and the exit status is not zero if any
+test fails.
+
+The tests cover:
+
+- The VDUSE allowlist: ``VIRTIO_NET_F_CTRL_VQ`` is accepted with
+  ``VIRTIO_NET_F_GUEST_ANNOUNCE`` and the features that do not use the
+  control virtqueue.
+- A link announcement requested by the device is acknowledged.
+- A device that answers every command can be removed.
-- 
2.56.1

