Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365560;
	b=rH8cLOLKtpJdXg12SI7HLLSFQv9ZoxKzEL+Sfs/JyHq+0QpwvCLBDSDe31J51aruk+rA
	 LyzHDTxn3Z7VSA3GIzJ7tWmgXrRp5LDvmFXC1zGJ72pZuBX8GLDUfg31TEmYvw0ysBuDi
	 5v7Sx5JAapLUg/TADY70dQfiaP0ksoQ2kUYyFoR9/PQe3lA41dJxNdbLm9O3skauG6F+Q
	 oE8AjxPOUt0Wi9SXa4zRxq6cGXEda86pIqs8YLtw/AFbGHlnVmNbqETQnhHEmEbxQo9De
	 Nd8tyk3hiZBrL982Lf89MBj4jD09uhX24a/45Xf2VXlG5QzhaMlJnxYpu7RdqR3YFVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v9s+OQvU6wFm8HU2ZB0fUz0zffndbBnYVrLI+dF0ZGA=;
	b=sbftCqtGCBOFbziXjMhQKbHb9fjajLXHUOV1gJO7GpCnkEpQgbcqms6VpXYEF6kk/CWu
	 NmBU5pRssGjmx54BghSWrnyLd0zXJYmVQ1zZyQCTO1zQq+CaC641cqslpy1PptiCKv6+a
	 TfWpGYBjyUHAbf3jdl3rVICm+ftarulbF+md5GZ5GQ4n3trAKHl+s92Rq6Kiz9zDB04D4
	 gYUNyQ3HzU+xv/yXdQZrL40QQgSpugLB11b1LA4eS94KlLpk139d9gGhYoIKnV1cSqXWC
	 M1FVA4f1Lj0PrudNX8QRv0b70iwtzkBXi2VudnTSSnqIhX1xsMNulbiwFPK6Ew/3WTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=VbQFMlUx;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EA7606A321
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 20:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01EA7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=VbQFMlUx
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso767575a12.0
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 12:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797365558; x=1797970358; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9s+OQvU6wFm8HU2ZB0fUz0zffndbBnYVrLI+dF0ZGA=;
        b=VbQFMlUxLSkdyIwiTd8anhryL65A01/pHjKldAABVkiDBC+80Sd5EF/w4P0ufe+dEn
         EObPijKNe3e01UFLY2pmUI/2pM2BzUvox+ik7+xDjC/0XNEIUEraHWBoklt/D/ZAOVTX
         3xrlx6dhwyKbKydwd+y1RqNcCoEA6LIle9xm7ZqKUaQY3sMATqU+AZB9t0LITUR0Xspj
         lEzEqCHj2tu/TH7CaobUAvcGtjwnVleeMbmiG9MKbC0yV3eN//IJ9yaljT8GMie0sZkz
         079oIvthn+0d5bxtpmgpf5FBHvSIYmbzvzGWPSlqbqTEsKgCFa8jIjHkXuJBZ04amGIT
         c28w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365558; x=1797970358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v9s+OQvU6wFm8HU2ZB0fUz0zffndbBnYVrLI+dF0ZGA=;
        b=goQ6rP4Z0ZdWvL5hH/opP6TMZfyq6oi+Pf6y8QMoonBTESjEQ06fiBTxidaG3uk7mF
         kg3mSYkoWlkphUEyyIZVkuxWjGOocQXDh5V9i2Dyf6fxxSx3E0uZJzG/am/WPidAp9VM
         MbOWjFC656yCVvXrBFrGlUK7AXvkNMeFlqlPKIjojlrl953ujBB1fhCmAJQ9F44BbJ1h
         +88dyrqZUtFhBYl+I2H8rcQvPKqMf/+Jz+KvsDn3KPKwtWGwQDKgsT0eQzXDH390gadc
         Cv0EZS4BtKWpcVfbiWWRfynU8MLq0BsapzVCgkFyWG7cg1JkwhWHgH7fQTscM5GW334c
         MFcA==
X-Forwarded-Encrypted: i=1; AL+hErEw2MM3BR2ZnROLmp7NdQaO3QuGp2THyda4gIsJoiHgXWwxKfEI4gJNOgVI5Hbgn62GRN5AokHHJ4g4wxk1FA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFHtSoKj6vkuyMMCh01zReeQQIOkfBQjgp7FvwS4ldMA8jSgZrn
	FqDkZjxIS4fhAkC37T7PciYjQ50odnkjQ1UwQJpm0/ladcaBxy25bI24n0Olh4I1FC1o
X-Gm-Gg: AZFdTZfL+VliIpE1uJpk12wUor2zsyfQRSuqzDAqEIuO++/apZA8/Ey9CupCZgTqIzg
	Hze4WGOIZvbDrSf9RGjHeq2CxjjMnKb1RwPgFM03gNNAk2ycFQlUD2lurenxe6TiTLscUqz9ur+
	f2gJrM4ikIgobzyRHXqarH1SDjVfdIKaWoIeCJMJ8grb/JJEWgemtkiDtlXabndHjvbOmNNgj+n
	sQCyXIFF7FbDPhpC7FdhQgAWT3KG1990uIPpn1HU51gPhzNhU+QRK3w/xQJJobc4p+3s0QRhX6D
	w9GT58WV87/RL5APfj2ljkrY/GZ1ZOV+g6qw6IuR4AT6oAZMracVspMmZAlBALa+iceCsRZ2BLF
	kNz+SOdpVGEqAilfPguFqTGKOfCMEcaOpgmoLPTs/gamm0cTL+4MCRUgvkm/luHrC71aK8JVO57
	jLUMVU7Z4J6TqSE0ZlBCiw7mba9+OPKXJCTkTjfZWjhENHRWdjhpcuT/nwR6r/E01WapeKarfgj
	Yo2fnwoIeZVce5xNL4hxuck650mvvVXqiRq1Fg8vuxG/HPdhK/1zTo3mXOa1FiORsnAayMgcbHk
	0YPM7ZY7jQHSC4LsC1cvToD9vTLIrnPBoBF1kp4ZrJLgmyjRzvsPkFL+T0/GzB66Ry0OhrZrirO
	1W7ev8E1HP3B8bQwigB/XP1vWI6jbfTXjS7pTD+Xc1UVgFYKHf2C/yry1HPJvPW+fFI6eeSYJ6/
	7xB2WD22LMQ7Q=
X-Received: by 2002:a05:6a21:4ea3:b0:424:5f63:c631 with SMTP id adf61e73a8af0-428304ed85amr433937637.31.1797365558148;
        Tue, 15 Dec 2026 12:12:38 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da589ae3sm268413a12.0.2026.12.15.12.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:12:37 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: sgarzare@redhat.com
Cc: bobbyeshleman@meta.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	arseny.krasnov@kaspersky.com,
	yudai@ikotaslabs.com,
	satoki@ikotaslabs.com
Subject: [PATCH net v2 3/3] vsock/test: add test for SOCK_STREAM queues over INT_MAX
Date: Wed, 16 Dec 2026 05:11:43 +0900
Message-ID: <20261215201143.1215653-4-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
References: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Add a default vsock_test case for the fixes in
"vsock: avoid narrowing the receive queue length to int" and
"vsock: clamp SIOCINQ count to INT_MAX".

Queue INT_MAX + 2 bytes on a client-local AF_VSOCK SOCK_STREAM loopback
connection. Verify that a one-byte MSG_PEEK returns the first byte
without consuming it. Check that SIOCINQ saturates at INT_MAX and
reports the exact count again as reads drain the queue below INT_MAX.

Have the client send SKIP unless the peer CID is VMADDR_CID_LOCAL. Skip
if loopback is unavailable or if the initial 3 GiB of headroom cannot be
confirmed, including visible cgroup limits. Recheck the remaining
headroom while filling the queue.

A single 32 MiB batch can take longer than the control socket timeout.
Send progress updates while data is being queued so the server can keep
its normal timeout.

Tested in a 6 GiB x86-64 QEMU/KVM guest on net 8c702ac3974b. The test
fails with either fix alone and passes with both.

Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 tools/testing/vsock/Makefile                 |   2 +-
 tools/testing/vsock/util.c                   |   5 +
 tools/testing/vsock/util.h                   |   2 +
 tools/testing/vsock/vsock_test.c             |   5 +
 tools/testing/vsock/vsock_test_large_queue.c | 398 +++++++++++++++++++
 tools/testing/vsock/vsock_test_large_queue.h |  11 +
 6 files changed, 422 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/vsock/vsock_test_large_queue.c
 create mode 100644 tools/testing/vsock/vsock_test_large_queue.h

diff --git a/tools/testing/vsock/Makefile b/tools/testing/vsock/Makefile
index 88211fd132d2..e25a77a2ce35 100644
--- a/tools/testing/vsock/Makefile
+++ b/tools/testing/vsock/Makefile
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only
 all: test vsock_perf
 test: vsock_test vsock_diag_test vsock_uring_test
-vsock_test: vsock_test.o vsock_test_zerocopy.o timeout.o control.o util.o msg_zerocopy_common.o
+vsock_test: vsock_test.o vsock_test_large_queue.o vsock_test_zerocopy.o timeout.o control.o util.o msg_zerocopy_common.o
 vsock_diag_test: vsock_diag_test.o timeout.o control.o util.o
 vsock_perf: vsock_perf.o msg_zerocopy_common.o
 
diff --git a/tools/testing/vsock/util.c b/tools/testing/vsock/util.c
index 299a4e8ecb63..2065c405ba87 100644
--- a/tools/testing/vsock/util.c
+++ b/tools/testing/vsock/util.c
@@ -529,6 +529,11 @@ void run_tests(const struct test_case *test_cases,
 		control_cmpln(line, "NEXT", true);
 		free(line);
 
+		if (test_cases[i].run) {
+			printf("%s\n", test_cases[i].run(opts) ? "ok" : "skipped");
+			continue;
+		}
+
 		if (opts->mode == TEST_MODE_CLIENT)
 			run = test_cases[i].run_client;
 		else
diff --git a/tools/testing/vsock/util.h b/tools/testing/vsock/util.h
index 9dabb547021e..18e253e20df5 100644
--- a/tools/testing/vsock/util.h
+++ b/tools/testing/vsock/util.h
@@ -65,6 +65,8 @@ struct test_case {
 	/* Called when test mode is TEST_MODE_SERVER */
 	void (*run_server)(const struct test_opts *opts);
 
+	/* Combined callback for cases which can skip at run time. */
+	bool (*run)(const struct test_opts *opts);
 	bool skip;
 };
 
diff --git a/tools/testing/vsock/vsock_test.c b/tools/testing/vsock/vsock_test.c
index 10b9074fb87f..4b1617a8432a 100644
--- a/tools/testing/vsock/vsock_test.c
+++ b/tools/testing/vsock/vsock_test.c
@@ -27,6 +27,7 @@
 #include <linux/sockios.h>
 
 #include "vsock_test_zerocopy.h"
+#include "vsock_test_large_queue.h"
 #include "timeout.h"
 #include "control.h"
 #include "util.h"
@@ -2912,6 +2913,10 @@ static struct test_case test_cases[] = {
 		.name = "SO_INQ option validation",
 		.run_client = test_so_inq_validation_client,
 	},
+	{
+		.name = "SOCK_STREAM receive queue over INT_MAX",
+		.run = test_stream_large_queue,
+	},
 	{},
 };
 
diff --git a/tools/testing/vsock/vsock_test_large_queue.c b/tools/testing/vsock/vsock_test_large_queue.c
new file mode 100644
index 000000000000..7226c82494db
--- /dev/null
+++ b/tools/testing/vsock/vsock_test_large_queue.c
@@ -0,0 +1,398 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Exercise the signed int boundary on a real virtio-vsock receive queue. */
+#include <errno.h>
+#include <limits.h>
+#include <mntent.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <time.h>
+#include <unistd.h>
+#include <linux/sockios.h>
+
+#include "control.h"
+#include "timeout.h"
+#include "util.h"
+#include "vsock_test_large_queue.h"
+
+/* Allow another GiB for skb overhead and other allocations. */
+#define QUEUE_MEMORY_MIN	(3ULL << 30)
+#define QUEUE_BATCH		(32U << 20)
+
+static bool system_memory_available(unsigned long long needed)
+{
+	unsigned long long available = 0, low_free = ULLONG_MAX;
+	char line[128];
+	FILE *f;
+
+	f = fopen("/proc/meminfo", "r");
+	if (!f)
+		return false;
+	while (fgets(line, sizeof(line), f)) {
+		if (sscanf(line, "MemAvailable: %llu kB", &available) == 1)
+			continue;
+		/* The socket buffer allocations cannot use highmem. */
+		if (sscanf(line, "LowFree: %llu kB", &low_free) == 1)
+			continue;
+	}
+	fclose(f);
+	return min(available, low_free) >= (needed + 1023) / 1024;
+}
+
+static FILE *cgroup_file(const char *dir, const char *name)
+{
+	char path[PATH_MAX];
+
+	if (snprintf(path, sizeof(path), "%s/%s", dir, name) >= sizeof(path)) {
+		errno = ENAMETOOLONG;
+		return NULL;
+	}
+	return fopen(path, "r");
+}
+
+static int cgroup_value(const char *dir, const char *name,
+			unsigned long long *value)
+{
+	char word[4];
+	FILE *f;
+	int ret = 0;
+
+	f = cgroup_file(dir, name);
+	if (!f)
+		return -errno;
+	if (fscanf(f, "%llu", value) != 1) {
+		if (fscanf(f, "%3s", word) == 1 && !strcmp(word, "max"))
+			*value = ULLONG_MAX;
+		else
+			ret = -EINVAL;
+	}
+	fclose(f);
+	return ret;
+}
+
+/* A parent can impose a smaller limit than the test's own cgroup. */
+static bool cgroup_hierarchy_available(const char *root, char *dir, bool v2,
+				       unsigned long long needed)
+{
+	const char *usage_file = v2 ? "memory.current" : "memory.usage_in_bytes";
+	const char *limit_file = v2 ? "memory.max" : "memory.limit_in_bytes";
+	unsigned long long limit, high, usage;
+	int ret;
+
+	for (;;) {
+		ret = cgroup_value(dir, limit_file, &limit);
+		/* v2 only exposes memory.max where the controller is enabled. */
+		if (ret && !(v2 && ret == -ENOENT))
+			return false;
+		if (!ret && v2) {
+			if (cgroup_value(dir, "memory.high", &high))
+				return false;
+			limit = min(limit, high);
+		}
+		if (!ret && limit != ULLONG_MAX &&
+		    (cgroup_value(dir, usage_file, &usage) ||
+		     usage > limit || limit - usage < needed))
+			return false;
+
+		if (strlen(dir) == strlen(root))
+			return true;
+		*strrchr(dir, '/') = '\0';
+	}
+}
+
+/* A subtree mount can hide a limiting ancestor. A cgroup namespace can
+ * also make the membership path relative to a different root than the
+ * mount. Check both before trusting the apparent headroom.
+ */
+static bool cgroup_matches(const char *root, const char *dir, bool v2)
+{
+	int pid, self = getpid();
+	bool found = false;
+	FILE *f;
+
+	f = cgroup_file(root, v2 ? "cgroup.type" : "cgroup.sane_behavior");
+	if (f) {
+		fclose(f);
+		if (v2)
+			return false; /* cgroup.type is absent only on the root. */
+	} else if (!v2 || errno != ENOENT) {
+		return false; /* cgroup.sane_behavior exists only on the v1 root. */
+	}
+	f = cgroup_file(dir, v2 ? "cgroup.threads" : "tasks");
+	if (!f)
+		return false;
+	while (fscanf(f, "%d", &pid) == 1) {
+		if (pid == self) {
+			found = true;
+			break;
+		}
+	}
+	fclose(f);
+	return found;
+}
+
+static bool cgroup_available(const char *member, bool v2, unsigned long long needed)
+{
+	struct mntent *mnt;
+	char dir[PATH_MAX];
+	bool ok = false;
+	FILE *mounts;
+
+	mounts = setmntent("/proc/self/mounts", "r");
+	if (!mounts)
+		return false;
+	while ((mnt = getmntent(mounts))) {
+		if (v2 ? strcmp(mnt->mnt_type, "cgroup2") :
+		    strcmp(mnt->mnt_type, "cgroup") || !hasmntopt(mnt, "memory"))
+			continue;
+		if (snprintf(dir, sizeof(dir), "%s%s", mnt->mnt_dir,
+			     strcmp(member, "/") ? member : "") >= sizeof(dir))
+			continue;
+		if (!cgroup_matches(mnt->mnt_dir, dir, v2))
+			continue;
+		ok = cgroup_hierarchy_available(mnt->mnt_dir, dir, v2, needed);
+		break;
+	}
+	endmntent(mounts);
+	return ok;
+}
+
+static bool cgroup_memory_available(unsigned long long needed)
+{
+	char *line = NULL, *controllers, *member;
+	size_t len = 0;
+	bool ok = true;
+	FILE *f;
+
+	f = fopen("/proc/self/cgroup", "r");
+	if (!f)
+		return errno == ENOENT; /* CONFIG_CGROUPS=n */
+	while (getline(&line, &len, f) >= 0) {
+		struct mntent opts;
+
+		member = line;
+		strsep(&member, ":");
+		controllers = strsep(&member, ":");
+		if (!member || *member != '/') {
+			ok = false;
+			break;
+		}
+		member[strcspn(member, "\n")] = '\0';
+		opts.mnt_opts = controllers;
+		if (*controllers && !hasmntopt(&opts, "memory"))
+			continue;
+		if (!strcmp(member, "/..") || !strncmp(member, "/../", 4) ||
+		    !cgroup_available(member, !*controllers, needed)) {
+			ok = false;
+			break;
+		}
+	}
+	ok = ok && feof(f);
+	free(line);
+	fclose(f);
+	return ok;
+}
+
+static bool memory_available(unsigned long long needed)
+{
+	if (system_memory_available(needed) && cgroup_memory_available(needed))
+		return true;
+	fprintf(stderr, "Cannot confirm enough system and cgroup memory for the receive queue\n");
+	return false;
+}
+
+static int loopback_listener(void)
+{
+	struct sockaddr_vm addr = {
+		.svm_family = AF_VSOCK,
+		.svm_cid = VMADDR_CID_LOCAL,
+		.svm_port = VMADDR_PORT_ANY,
+	};
+	int fd;
+
+	fd = socket(AF_VSOCK, SOCK_STREAM, 0);
+	if (fd < 0 && (errno == EAFNOSUPPORT || errno == EPROTONOSUPPORT))
+		goto unsupported;
+	if (fd < 0) {
+		perror("socket");
+		exit(EXIT_FAILURE);
+	}
+	if (bind(fd, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
+		if (errno == EADDRNOTAVAIL) {
+			close(fd);
+			goto unsupported;
+		}
+		perror("bind");
+		exit(EXIT_FAILURE);
+	}
+	if (listen(fd, 1)) {
+		perror("listen");
+		exit(EXIT_FAILURE);
+	}
+	return fd;
+
+unsupported:
+	fprintf(stderr, "VSOCK loopback is unavailable\n");
+	return -1;
+}
+
+static void set_large_buffer(int fd)
+{
+	setsockopt_ull_check(fd, AF_VSOCK, SO_VM_SOCKETS_BUFFER_MAX_SIZE,
+			     UINT32_MAX, "SO_VM_SOCKETS_BUFFER_MAX_SIZE");
+	setsockopt_ull_check(fd, AF_VSOCK, SO_VM_SOCKETS_BUFFER_SIZE,
+			     UINT32_MAX, "SO_VM_SOCKETS_BUFFER_SIZE");
+}
+
+static int queued_bytes(int fd)
+{
+	int bytes;
+
+	if (ioctl(fd, SIOCINQ, &bytes) < 0) {
+		perror("SIOCINQ");
+		exit(EXIT_FAILURE);
+	}
+	return bytes;
+}
+
+/* A single batch can take longer than the control socket timeout. */
+static void report_progress(time_t *last)
+{
+	struct timespec now;
+
+	if (clock_gettime(CLOCK_MONOTONIC, &now)) {
+		perror("clock_gettime");
+		exit(EXIT_FAILURE);
+	}
+	if (now.tv_sec - *last >= TIMEOUT / 3) {
+		control_writeln("PROGRESS");
+		*last = now.tv_sec;
+	}
+}
+
+static bool test_stream_large_queue_client(void)
+{
+	static const char buf[60 * 1024] = { 'A', 'B', 'C' };
+	const unsigned int before = INT_MAX - 1;
+	struct sockaddr_vm addr;
+	socklen_t addrlen = sizeof(addr);
+	unsigned int sent = 0;
+	int listener, tx, rx, queued;
+	unsigned char byte = 0;
+	bool passed = false;
+	time_t last = 0;
+	ssize_t ret;
+
+	if (!memory_available(QUEUE_MEMORY_MIN))
+		goto skip;
+	listener = loopback_listener();
+	if (listener < 0)
+		goto skip;
+	set_large_buffer(listener);
+	if (getsockname(listener, (struct sockaddr *)&addr, &addrlen)) {
+		perror("getsockname");
+		exit(EXIT_FAILURE);
+	}
+	tx = socket(AF_VSOCK, SOCK_STREAM, 0);
+	if (tx < 0) {
+		perror("socket");
+		exit(EXIT_FAILURE);
+	}
+	set_large_buffer(tx);
+	if (vsock_connect_fd(tx, VMADDR_CID_LOCAL, addr.svm_port)) {
+		perror("connect");
+		exit(EXIT_FAILURE);
+	}
+	rx = accept(listener, NULL, NULL);
+	if (rx < 0) {
+		perror("accept");
+		exit(EXIT_FAILURE);
+	}
+	close(listener);
+
+	if (!vsock_ioctl_int(rx, SIOCINQ, 0)) {
+		fprintf(stderr, "SIOCINQ unavailable on the loopback stream\n");
+		goto close_sockets;
+	}
+	while (sent < before) {
+		unsigned int goal = sent + min(before - sent, QUEUE_BATCH);
+
+		if (sent && !memory_available(QUEUE_MEMORY_MIN - sent))
+			goto close_sockets;
+		while (sent < goal) {
+			size_t n = min_t(size_t, goal - sent, sizeof(buf));
+
+			send_buf(tx, buf, n, 0, n);
+			sent += n;
+			report_progress(&last);
+		}
+		/* Limit outstanding work on the sender. The last checkpoint
+		 * also verifies the exact count just below the boundary.
+		 */
+		if (!vsock_ioctl_int(rx, SIOCINQ, goal))
+			exit(EXIT_FAILURE);
+	}
+	send_buf(tx, buf, 3, 0, 3);
+	if (shutdown(tx, SHUT_WR)) {
+		perror("shutdown");
+		exit(EXIT_FAILURE);
+	}
+	/* Loopback delivers the shutdown after the preceding data. The
+	 * receiver has not consumed anything, so exactly INT_MAX + 2
+	 * bytes are queued even if SIOCINQ reports a saturated count.
+	 */
+	vsock_wait_remote_close(rx);
+	queued = queued_bytes(rx);
+	ret = recv(rx, &byte, 1, MSG_PEEK | MSG_DONTWAIT);
+	if (ret != 1 || byte != 'A') {
+		fprintf(stderr, "MSG_PEEK returned %zd (byte %#x), SIOCINQ %d\n",
+			ret, byte, queued);
+		exit(EXIT_FAILURE);
+	}
+	expect_res(queued, INT_MAX, "SIOCINQ above INT_MAX");
+
+	recv_byte(rx, 1, MSG_DONTWAIT);
+	expect_res(queued_bytes(rx), INT_MAX, "SIOCINQ after first byte");
+	recv_buf(rx, &byte, 1, MSG_DONTWAIT, 1);
+	expect_res(byte, 'B', "second byte");
+	expect_res(queued_bytes(rx), INT_MAX, "SIOCINQ at INT_MAX");
+	recv_buf(rx, &byte, 1, MSG_DONTWAIT, 1);
+	expect_res(byte, 'C', "third byte");
+	expect_res(queued_bytes(rx), INT_MAX - 1, "SIOCINQ below INT_MAX");
+
+	passed = true;
+close_sockets:
+	close(tx);
+	close(rx);
+skip:
+	control_writeln(passed ? "DONE" : "SKIP");
+	return passed;
+}
+
+bool test_stream_large_queue(const struct test_opts *opts)
+{
+	if (opts->mode == TEST_MODE_CLIENT) {
+		if (opts->peer_cid != VMADDR_CID_LOCAL) {
+			control_writeln("SKIP");
+			return false;
+		}
+		return test_stream_large_queue_client();
+	}
+
+	/* Both data sockets are local to the client. Wait for its result,
+	 * keeping the normal per-message timeout on slower clients.
+	 */
+	for (;;) {
+		char *line = control_readln();
+		bool more = control_cmpln(line, "PROGRESS", false);
+		bool ok = control_cmpln(line, "DONE", false);
+
+		if (!more && !ok)
+			control_cmpln(line, "SKIP", true);
+		free(line);
+		if (!more)
+			return ok;
+	}
+}
diff --git a/tools/testing/vsock/vsock_test_large_queue.h b/tools/testing/vsock/vsock_test_large_queue.h
new file mode 100644
index 000000000000..2666098a6530
--- /dev/null
+++ b/tools/testing/vsock/vsock_test_large_queue.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef VSOCK_TEST_LARGE_QUEUE_H
+#define VSOCK_TEST_LARGE_QUEUE_H
+
+#include <stdbool.h>
+
+struct test_opts;
+
+bool test_stream_large_queue(const struct test_opts *opts);
+
+#endif /* VSOCK_TEST_LARGE_QUEUE_H */
