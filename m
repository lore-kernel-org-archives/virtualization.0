Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241968;
	b=m5kqmFXzLP9b2apsc/IzrTY7K6/MXB9TaNadVxBMEAho2IApLrmG6yiABMPWNR1eVSmR
	 g7xmkYASjZ4IDUhFqJx3fqA97v9BwODqvdmD3ND4pr6dbegmAKQHryJoZRQucCKDQtTm9
	 0vKeSXcej886STIqH8Y6euLdBilMMjyK5jY6SveG+LA/nUeM3x5xD9FE6hAahTnEWgP6L
	 f3j4yIYpKl84nFVtBjZmABmbhCKRW8Wqb0wjFAjmFC7ymElhjgonH30YM6wwHgbivM8xz
	 Q1D1aox+ZcPGxLt8lkVwYp/GnkL2nLetKm6vS5KF+KtRdLBqN9teEq8vSNCrAlYoI2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SvRuJC6ryIDA/LAxRo3WgJ7xa7LAhLQs3ljiGHT7dqc=;
	b=nX1m3ae+VIj9LVdRJKuLqpddB9BEO7otGJgvkiyNV6xwF/VV4ajpO4FqoEAS9D1A12lS
	 fl/4Jmb6lKnVkz7Xy8Fj0xau+iSeIN8bAeavmo8qNkFwdI9PxZboATSe5YvMakBm4lah/
	 puC+zCKYGki7+hoBmIkOZ9ycO2nWwwAb7ui+YRLPBRMFZvOTpLNccS0/VKjLi4NbFmxTz
	 dAS/31bIqm9ulv4llbXHhHOxjVTfezH/8oHR6smF9rPhfbPD92qIlI6QGocv8fwvq7ug8
	 dSodPUr0DXmMwdTmS89soMZoXK31uq0oVc5Hh251LJKSAnfSUVJodveeQ3X8da76p2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=fSzsB9R9;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863E1606A322
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 23:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 863E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=fSzsB9R9
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-952e98a9400so437843885a.2
        for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 15:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798241967; x=1798846767; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SvRuJC6ryIDA/LAxRo3WgJ7xa7LAhLQs3ljiGHT7dqc=;
        b=fSzsB9R9pbpS4stOBBMByAN8qOBP89+dGY8bzkFnqVjB4+FTJ3vqKUPTClKac2T1Gx
         HiC2Jjpdi4vCl0B1xS58Y3+qcWT0nPCxJgg5h9TGzCrktBjsGzOv08b8A9SeXcxH7mio
         qaZUPfnIrEyyDK5faGYbI28asSgan4C7pz4Sec+Fd/hBp2Qw6YXsOQ2e02ZsZd6xAHsN
         b0Gff28d6T43fD+06gRm4Mt3VrZU86xP91g/7i96btIps7rgaqvVXxYva3eEcXNC27hE
         iFNfZM8u9psWgoRwHVK2AMmqbgBK35SX+1x4NuCPFkKxNwNmOEmQlBJ06LkyerIg16g7
         APmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241967; x=1798846767;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SvRuJC6ryIDA/LAxRo3WgJ7xa7LAhLQs3ljiGHT7dqc=;
        b=V2O4plAw8ZktVT0/rv6PGQDyBckqqKArOW+jFF2qMUzXg0KQ/zu3G7Y3YtrmMtPuhL
         GPyQVQ9kpj+QzskzNycV+8kRB5NBC95jom+sJOnCIVDUIDmJ97md1Wfb83YJzpaavYKX
         ARn5atIzn7TemqHaLf5ZM2czrNGGb14DwibwlGDv20cwAWyLLU04oA7WDKWWVYsjLJBj
         nXm9g+M2egEL7AB3iOp99lnx9iVd9L3vxWobrYMlF1QnnFAmXvbMxACyLISfwk8jysOy
         LlE50KQoQNpohwXOhYDt1MhI4l6GhaPfy/6Ub8mSNIbzikkugF+qhvPG2ai6NuKfQCCH
         nzuw==
X-Forwarded-Encrypted: i=1; AL+hErEZclLm8bwNnOPOzpeyocNhNZZAv+vEfmC6qnlR1vR0dnvpVmcRF0u1o/Pqjw4HNUG/cOAWCEW0oTP0PtLFKQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHF2BGE6lmhvSspmKX9wVUq8xD1JUQKtedGMpqhH9ZDWGbwG/5F
	i03U2ZuKFR8rdAfU5mxMTsMR6zNrsbQnuXcPFhtVJmblXSmZ14ZL03b/6gr7j/o1498=
X-Gm-Gg: AZFdTZfgvylVHwFGpNk93KQ3u4ZltiVxBt9XXawtPDa7fOk6hNhh1RrmcC7cBxvjHoW
	AeKJXhhhDkEM5hQITzH/A/WW6lyvMb/fYgACtL/wCsmzWtenc1toJNKnZFIeft2f77YSRDuaAM1
	WPs6ktstUdIBAhZ2SRWkdglAul4qRRFsThPjhbjXDJTTHYTnzet7cwu9G1JQnx0dtc5d9pU/Afq
	sR7cT3qbARvYrOTri2OaeQ2vztfem22oD3cR31LkcLlP9Ffw+5dDB77LCcLnLQAi+KVpUJS5lDe
	YxdbeAgy2n+A4tkZN7tLoWJrsFBtzries0gzLmAE1/L437drOkHxa680Tygi7QV+mFz4C9HxTvU
	cC0gZpGHbk2suM991p5NFXhe6HGdodZdp7aGj1JjP76DUSLXA+DyN0pMINHkhqGQf1PKOvmWB+i
	lP97HtD5JkSRMu5r4t47tZNA8+43QI3LAPVIv0NZG8EixrpEw7dj9EJlGANxGALe45szDww276K
	agFcXrIzQTw0A732sCrT5+uUK/tEJZyLVbMoBa36ZFnz9x5i13CI60TEC3FVmvuws7T1xmNcfaw
	/ySYUMIA4iA0I/YJgmUliqZKDTj05ymzcl8mwLy87VjxPvm1uop+afBKllTwnJxFfFyIxOx2MA+
	2OZfx4ubjftrBTDDPkd2Mcxg=
X-Received: by 2002:a05:620a:440f:b0:93f:633b:ee13 with SMTP id af79cd13be357-9562b36667dmr2272368485a.28.1798241966680;
        Fri, 25 Dec 2026 15:39:26 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952b4454d0fsm1501255685a.22.2026.12.25.15.39.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 15:39:26 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konstantin Shkolnyy <kshk@linux.ibm.com>
Subject: [PATCH v2 2/2] tools/virtio: test dirty logging across vhost IOTLB mappings
Date: Fri, 25 Dec 2026 18:39:24 -0500
Message-ID: <20261225233924.76890-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225233924.76890-1-bugs@stellman-greene.com>
References: <20261225233924.76890-1-bugs@stellman-greene.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Andrew Stellman <astellman@stellman-greene.com>

Add a vhost-net test for a used-ring write that crosses two device IOTLB
mappings. Without the previous patch, the second page isn't marked dirty.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The test was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Suggested-by: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: new patch, the test Eugenio asked for.
v1: https://lore.kernel.org/r/20261211142519.94248-1-bugs@stellman-greene.com

Tested on mainline a79543c10b20 in arm64 QEMU/HVF with KASAN: the split
case failed without patch 1 and passed with it.

 tools/virtio/.gitignore               |   1 +
 tools/virtio/Makefile                 |   7 +-
 tools/virtio/vhost_iotlb_log_test.c   | 171 ++++++++++++++++++++++++++
 tools/virtio/vhost_iotlb_log_test.rst |  23 ++++
 4 files changed, 199 insertions(+), 3 deletions(-)
 create mode 100644 tools/virtio/vhost_iotlb_log_test.c
 create mode 100644 tools/virtio/vhost_iotlb_log_test.rst

diff --git a/tools/virtio/.gitignore b/tools/virtio/.gitignore
index 9f3ebfa2c3b6..99cc86435859 100644
--- a/tools/virtio/.gitignore
+++ b/tools/virtio/.gitignore
@@ -3,5 +3,6 @@
 virtio_test
 vhost_net_test
 vhost_log_test
+vhost_iotlb_log_test
 vringh_test
 virtio-trace/trace-agent
diff --git a/tools/virtio/Makefile b/tools/virtio/Makefile
index a4af5140a1cd..cd731c273e95 100644
--- a/tools/virtio/Makefile
+++ b/tools/virtio/Makefile
@@ -1,12 +1,13 @@
 # SPDX-License-Identifier: GPL-2.0
 all: test mod
-test: virtio_test vringh_test vhost_net_test vhost_log_test
+test: virtio_test vringh_test vhost_net_test vhost_log_test vhost_iotlb_log_test
 virtio_test: virtio_ring.o virtio_test.o
 vringh_test: vringh_test.o vringh.o virtio_ring.o
 vhost_net_test: virtio_ring.o vhost_net_test.o
 vhost_log_test: vhost_log_test.o
+vhost_iotlb_log_test: vhost_iotlb_log_test.o
 # This test uses only the userspace API, without the virtio kernel shims.
-vhost_log_test vhost_log_test.o: CFLAGS = -g -O2 -Wall -Wextra -Werror -pthread -I../../usr/include
+vhost_log_test vhost_log_test.o vhost_iotlb_log_test vhost_iotlb_log_test.o: CFLAGS = -g -O2 -Wall -Wextra -Werror -pthread -I../../usr/include
 
 try-run = $(shell set -e;		\
 	if ($(1)) >/dev/null 2>&1;	\
@@ -55,7 +56,7 @@ oot-clean: OOT_BUILD+=clean
 
 .PHONY: all test mod clean vhost oot oot-clean oot-build
 clean:
-	${RM} *.o vringh_test virtio_test vhost_net_test vhost_log_test vhost_test/*.o \
+	${RM} *.o vringh_test virtio_test vhost_net_test vhost_log_test vhost_iotlb_log_test vhost_test/*.o \
               vhost_test/.*.cmd vhost_test/Module.symvers \
               vhost_test/modules.order *.d
 -include *.d
diff --git a/tools/virtio/vhost_iotlb_log_test.c b/tools/virtio/vhost_iotlb_log_test.c
new file mode 100644
index 000000000000..0a3d3e3523f0
--- /dev/null
+++ b/tools/virtio/vhost_iotlb_log_test.c
@@ -0,0 +1,171 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Check used-ring dirty logging across device IOTLB mappings. */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/if.h>
+#include <linux/if_tun.h>
+#include <linux/vhost.h>
+#include <linux/virtio_config.h>
+#include <linux/virtio_ring.h>
+#include <poll.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/eventfd.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <unistd.h>
+
+#define PAGE_BYTES VHOST_PAGE_SIZE
+#define RING_IOVA 0x10000000ULL
+#define USED_IOVA 0x20000000ULL
+#define CHECK(c) do { \
+	if (!(c)) { \
+		fprintf(stderr, "FAIL line %d: %s (errno=%d: %s)\n", \
+			__LINE__, #c, errno, strerror(errno)); \
+		exit(EXIT_FAILURE); \
+	} \
+} while (0)
+
+static void *map_pages(size_t count)
+{
+	void *p = mmap(NULL, count * PAGE_BYTES, PROT_READ | PROT_WRITE,
+		      MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+
+	CHECK(p != MAP_FAILED);
+	return p;
+}
+
+static void map_iotlb(int fd, uint64_t iova, void *hva)
+{
+	struct vhost_msg_v2 msg = { .type = VHOST_IOTLB_MSG_V2 };
+
+	msg.iotlb.iova = iova;
+	msg.iotlb.size = PAGE_BYTES;
+	msg.iotlb.uaddr = (uintptr_t)hva;
+	msg.iotlb.perm = VHOST_ACCESS_RW;
+	msg.iotlb.type = VHOST_IOTLB_UPDATE;
+	CHECK(write(fd, &msg, sizeof(msg)) == sizeof(msg));
+}
+
+static bool dirty(unsigned char *bitmap, unsigned int page)
+{
+	return bitmap[page / 8] & (1U << (page % 8));
+}
+
+static void test_used_log(bool split)
+{
+	struct vhost_vring_state state = { .index = 1, .num = 8 };
+	struct vhost_vring_addr addr = {
+		.index = 1, .flags = 1U << VHOST_VRING_F_LOG,
+		.log_guest_addr = 0x3000,
+	};
+	struct vhost_vring_file file = { .index = 1 };
+	struct vhost_memory *mem;
+	struct ifreq ifr = { .ifr_flags = IFF_TAP | IFF_NO_PI | IFF_VNET_HDR };
+	struct pollfd pfd;
+	struct vring_desc *desc;
+	struct vring_avail *avail;
+	unsigned char *ring = map_pages(1), *used = map_pages(3);
+	unsigned char *bitmap = map_pages(1), *second = used + 2 * PAGE_BYTES;
+	uint64_t features = (1ULL << VHOST_F_LOG_ALL) |
+		(1ULL << VIRTIO_F_VERSION_1) |
+		(1ULL << VIRTIO_F_ACCESS_PLATFORM);
+	uint64_t log_base = (uintptr_t)bitmap, kick_value = 1;
+	char *payload = (char *)ring + 1024;
+	int fd, tap, kick, call, header_len = 10, rc;
+
+	/* The used element starts on page 3 and ends on page 5. */
+	if (split)
+		memset(second, 0xff, 4);
+	desc = (void *)ring;
+	avail = (void *)(ring + 256);
+	memset(payload, 0, 70);
+	memset(payload + 10, 0xff, 6);
+	memset(payload + 16, 0x02, 6);
+	payload[22] = (char)0x88;
+	payload[23] = (char)0xb5;
+	desc[0].addr = RING_IOVA + 1024;
+	desc[0].len = 70;
+	avail->ring[0] = 0;
+	avail->idx = 1;
+
+	fd = open("/dev/vhost-net", O_RDWR);
+	CHECK(fd >= 0);
+	tap = open("/dev/net/tun", O_RDWR);
+	CHECK(tap >= 0);
+	strncpy(ifr.ifr_name, "vhost-log-tap", IFNAMSIZ - 1);
+	CHECK(!ioctl(tap, TUNSETIFF, &ifr));
+	CHECK(!ioctl(tap, TUNSETVNETHDRSZ, &header_len));
+	kick = eventfd(0, 0);
+	call = eventfd(0, EFD_NONBLOCK);
+	CHECK(kick >= 0 && call >= 0);
+	CHECK(!ioctl(fd, VHOST_SET_OWNER, NULL));
+	mem = calloc(1, sizeof(*mem) + 3 * sizeof(mem->regions[0]));
+	CHECK(mem);
+	mem->nregions = 3;
+	mem->regions[0] = (struct vhost_memory_region) {
+		.guest_phys_addr = 0x1000, .memory_size = PAGE_BYTES,
+		.userspace_addr = (uintptr_t)ring,
+	};
+	mem->regions[1] = (struct vhost_memory_region) {
+		.guest_phys_addr = 0x3000, .memory_size = PAGE_BYTES,
+		.userspace_addr = (uintptr_t)used,
+	};
+	mem->regions[2] = (struct vhost_memory_region) {
+		.guest_phys_addr = 0x5000, .memory_size = PAGE_BYTES,
+		.userspace_addr = (uintptr_t)second,
+	};
+	CHECK(!ioctl(fd, VHOST_SET_MEM_TABLE, mem));
+	CHECK(!ioctl(fd, VHOST_SET_LOG_BASE, &log_base));
+	CHECK(!ioctl(fd, VHOST_SET_FEATURES, &features));
+	map_iotlb(fd, RING_IOVA, ring);
+	map_iotlb(fd, USED_IOVA, used);
+	map_iotlb(fd, USED_IOVA + PAGE_BYTES, second);
+	CHECK(!ioctl(fd, VHOST_SET_VRING_NUM, &state));
+	state.num = 0;
+	CHECK(!ioctl(fd, VHOST_SET_VRING_BASE, &state));
+	addr.desc_user_addr = RING_IOVA;
+	addr.avail_user_addr = RING_IOVA + 256;
+	addr.used_user_addr = USED_IOVA + (split ? PAGE_BYTES - 8 : 64);
+	CHECK(!ioctl(fd, VHOST_SET_VRING_ADDR, &addr));
+	file.fd = kick;
+	CHECK(!ioctl(fd, VHOST_SET_VRING_KICK, &file));
+	file.fd = call;
+	CHECK(!ioctl(fd, VHOST_SET_VRING_CALL, &file));
+	file.fd = tap;
+	CHECK(!ioctl(fd, VHOST_NET_SET_BACKEND, &file));
+	memset(bitmap, 0, PAGE_BYTES);
+	CHECK(write(kick, &kick_value, sizeof(kick_value)) == sizeof(kick_value));
+	pfd = (struct pollfd) { .fd = call, .events = POLLIN };
+	rc = poll(&pfd, 1, 10000);
+	CHECK(rc == 1 && (pfd.revents & POLLIN));
+	CHECK(*(uint16_t *)(used + (split ? PAGE_BYTES - 6 : 66)) == 1);
+	CHECK(!close(fd));
+	printf("%s: first_page_dirty=%u second_page_dirty=%u second_segment=0x%08x\n",
+	       split ? "split" : "single", dirty(bitmap, 3), dirty(bitmap, 5),
+	       split ? *(uint32_t *)second : 0);
+	CHECK(dirty(bitmap, 3));
+	CHECK(dirty(bitmap, 5) == split);
+	if (split)
+		CHECK(*(uint32_t *)second != 0xffffffffU);
+	CHECK(!close(tap));
+	CHECK(!close(kick));
+	CHECK(!close(call));
+	CHECK(!munmap(ring, PAGE_BYTES));
+	CHECK(!munmap(used, 3 * PAGE_BYTES));
+	CHECK(!munmap(bitmap, PAGE_BYTES));
+	free(mem);
+}
+
+int main(void)
+{
+	CHECK(sysconf(_SC_PAGESIZE) == PAGE_BYTES);
+	test_used_log(false);
+	test_used_log(true);
+	puts("PASS used-ring IOTLB dirty logging");
+	return 0;
+}
diff --git a/tools/virtio/vhost_iotlb_log_test.rst b/tools/virtio/vhost_iotlb_log_test.rst
new file mode 100644
index 000000000000..c62a4aa60e7f
--- /dev/null
+++ b/tools/virtio/vhost_iotlb_log_test.rst
@@ -0,0 +1,23 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+Vhost IOTLB used-ring log test
+==============================
+
+``vhost_iotlb_log_test`` checks that vhost-net marks both guest pages
+dirty when a used-ring element crosses two device IOTLB mappings. It
+also checks a one-mapping control. The test needs ``/dev/vhost-net`` and
+an up TAP device named ``vhost-log-tap`` owned by the test user. Run it in
+a disposable VM, where an administrator can prepare the device::
+
+  ip tuntap add dev vhost-log-tap mode tap user testuser
+  ip link set vhost-log-tap up
+  chmod 666 /dev/vhost-net
+
+Build and run as ``testuser``::
+
+  make -C tools/virtio vhost_iotlb_log_test
+  tools/virtio/vhost_iotlb_log_test
+
+The test user acts as the vhost owner and writes the ring in place of a
+guest. It enables ``VHOST_F_LOG_ALL``, ``VHOST_VRING_F_LOG`` and
+``VIRTIO_F_ACCESS_PLATFORM``. A failed bitmap assertion returns nonzero.
-- 
2.53.0

