Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466540;
	b=jyn1Vo1ZIj6Hqj9oe5trbgN+tpJc3TKW9KJhs+NrftTbZZQNC7UPfQ/ASTXezz3VGNmR
	 5bgv5UXxIp2Ia2kdnp9oVl5RVACRMDE5FokqiqNltERpGyVZjjZRm5cfDocS/8Zb5JmcC
	 N6/RZBLHkiABFrnnS1HclUUMJQZLmvM70pgDkXbskL5AG3jrvoxB4On5Fdetv3GaEpxwI
	 JQBj/twbTuHbqNoz1waw+dAz7KQk4H+nudRI5OnsyTTS6RmI0ZfvxaMSvKDzwe2acPltn
	 j5idVuk0YQ7xbCoLp9FQV/DpmkM2YiH3tnktqL/QREuxnJcjbm3wlvvZWpA+GiP/iaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IvLrhUCMzEoHbbt0ZrS2cgWKhCNxrOCtK6oXnu7ove8=;
	b=LmuZFNLLM0yXWeJLCE5vkTj6bHYLR/LSAUqBYhCbTBELwzHWB8p+rWnqdDV4P6GiT6nM
	 HKEXLjnrLbjLzZjDtYzursyLOWp3Zs1jJ1m1DGGb3n8Sj9OwFWayePeVNelhwKXQdOyq5
	 VxIJS5OH8ivkcsHAA2/+3bV2xM+MGtMtmtmUCbe4CaTiBzC0sI3kzmT3hIpQ5eVqsqoMT
	 Zx27fc7s/px1NdHyvDDOOhaZxiumRTU9Rgo3hojLPeY/CqSFbg3hflctJirRuD+AY8aFa
	 xvJT0isKmAfSrH2e/8SHHcLtWzDrlxIz/IyKLBFxjlJRHoBRtrzUmrD9zjcvEL1dndw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=EGoxjUnU;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628CD606A321
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 00:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 628CD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=EGoxjUnU
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d60183f9so112941c88.1
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797466538; x=1798071338; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IvLrhUCMzEoHbbt0ZrS2cgWKhCNxrOCtK6oXnu7ove8=;
        b=EGoxjUnU8Z9a0+rkwnoiXWA6mP+BRgzU8aoGHHA4lxlw9k3oOQSSMY7xLKM11xWRPe
         rXY4JYVPuP/lBVPixFQP9ETb8cv2YXkNYPnWq+VSpyB3BI9pGFe5X0IARSZhx7HpkZC7
         AXCYKog0DW9yiTNYsL+TZ1sMJfXdV5LgNUOQAfc10T1Do0NC9ipTjQG3ZLXWH3qf56uF
         w1JgiXrVnRG7ZPn/MAO4sRFnbX8R5LeJvOBqgyZssev8VFo4a+tDdO0JQ2tpWZx5d7Ir
         +vfMYs6QwkpWOYvGKE1xF7vLLWAGSLaq26d2TQhCnaRW8BtBnE9HcNgBtqe5IAk3JAYw
         Eoxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466538; x=1798071338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IvLrhUCMzEoHbbt0ZrS2cgWKhCNxrOCtK6oXnu7ove8=;
        b=gO6+OS/QE73dfZr/w3kxI2cqAfqjLxYlwagoqqj9ocPl3jUHXrWo5v/RdTBgmA+qjq
         WIEBZkU/4+EduZ8cUeqZ2FPCfxuJ7QDcbe5xJiLUPk+XWFocotvo8h/Co/TsX0HYPmSD
         nYUnbUgsAmhJgNaB8bwSPggWbF9K5TxqTxfd4WuTFiLzyLRXaDge2Da238uEEPgx62k0
         ykewYT1gAAOSaxAzUJaNAmSYtnpUpEMP6FrnhtwVhLppXEXODzN2zLtavIVyugfYbV9Q
         QWb2z+C+UFEM2WZ7FGl1Jq2w8XGw/G2pTkkMGMjUTvxg+q2xF1Qrb9+kb18NbzLdRELp
         +WVQ==
X-Forwarded-Encrypted: i=1; AL+hErHzIMvAFpMzeOGoxM4NOvCengRhoFJvzfEvh4CYXN09dkPBvFsz3fivfFuLoFMJuyFhNAkGslUw3+eGIsqRsA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHO1AIFGP9kTiEsJmHaXKGponpadEaIv8cMnmv9zAW8bYOlQBcV
	I2q/JIaDwq5pmGzf8lvwbZGO1hsCHlLWo2+kxQjfRHvDFci45OTD1v1s3GCxNppLwyMp
X-Gm-Gg: AZFdTZdoZfg+3vtdcEAffoRrBf7lMtPTKlThhvINpeLm+sNpwgTGUboXWEk2m5BGj4y
	pZ86azLWhTRNG56z8FGU4LYph+lvXewqx0E//px/Iy+krYyWP32aMpdmicFXs2GNdiUZug1MAzM
	8cBUzKFWQY1xWxa6l5jCRJNc6wOum8YgxpfgrVm0t6P5+JKi9Ip2v/zIBNsJG6Q83L8jWJhTHrp
	on7ruAiS7wVUzkHlzE5ob0lOpRrVRlj1X6+9/Xc34kxvuYKGecUcOazYcc8+TvNXyGwX6kcdiGb
	VatWI2XjWaRpio4I3dZsLGT00PS29QaKHLcAwtTtIqXKX7NLMhClNTFbK8Yb66NRCaGWugc2nTs
	jPgfcADInVq5fh3yu4law8uL2UyDuTQW9mrPPlyZ+MgD3wjaP1A1WWWzLsYm3oRsTWD8iO8q7XN
	1ZqVb3Y7I/+LIjsK93zZGVR+63OEzJ5gClasdA7hrh50tkk/cnbJA1s3rLaKSkIaT0Kuj8nTfb9
	XKlg5mOkKDwGHZkpuP5DDYkilzydy4s6cZViDgeLTtWyJZ8pHCUj8LFIwfMM0AFziedHM5sNNEG
	cOWBdZaEHbqTFsTFEceGEdwNoQ4I8zRzyIVAes37f9vKCOWinTTFxw5VShKcE17E4M4P2g7DFhz
	hTa99GrRwq9Nmf/k3TqQ++RZu1nYJ0KH+y7kZIko8u5c5TxWqdIUiHhNpkHC5rn3HuyS1j3GsbZ
	cSwUjQ7zo5gYrhaEh3E/qO2pq6QnSWx+Xj
X-Received: by 2002:a05:701a:cc88:20b0:1b6:2066:f506 with SMTP id a92af1059eb24-1bc09e44329mr24318c88.32.1797466538248;
        Wed, 16 Dec 2026 16:15:38 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm13819299c88.6.2026.12.16.16.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:15:37 -0800 (PST)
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
	satoki@ikotaslabs.com,
	leonardi@redhat.com,
	niuxuewei.nxw@antgroup.com
Subject: [PATCH net v3 3/3] vsock/test: add test for SOCK_STREAM queues over INT_MAX
Date: Thu, 17 Dec 2026 09:13:30 +0900
Message-ID: <20261217001330.2669971-4-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
References: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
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

Add a vsock_test case for "vsock: avoid narrowing the receive queue
length to int" and "vsock: clamp SIOCINQ count to INT_MAX". Queue
INT_MAX + 2 bytes on a SOCK_STREAM socket. Check that MSG_PEEK reads
the first byte without consuming it and that SIOCINQ saturates at
INT_MAX and reports the exact count again below the boundary.

Use loopback on the client for both data sockets. The peer only
handles the control channel. Skip if loopback or SIOCINQ is
unavailable or if the client cannot confirm 3 GiB of headroom,
including visible cgroup limits. Recheck the remaining requirement
as the queue fills.

Check SIOCINQ every 32 MiB and sleep 1 ms between retries to let
the loopback worker run. Send progress updates outside timed waits
since both use SIGALRM. Allow the server two timeout intervals per
line for this test to cover a full client wait between updates.

Add an optional run callback to struct test_case so both sides can
report a skip after the NEXT barrier. Keep the existing run_client
and run_server paths for cases without that callback.

Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 tools/testing/vsock/README       |   7 +
 tools/testing/vsock/control.c    |   9 +-
 tools/testing/vsock/control.h    |   1 +
 tools/testing/vsock/util.c       |   5 +
 tools/testing/vsock/util.h       |   2 +
 tools/testing/vsock/vsock_test.c | 374 +++++++++++++++++++++++++++++++
 6 files changed, 396 insertions(+), 2 deletions(-)

diff --git a/tools/testing/vsock/README b/tools/testing/vsock/README
index 680ce666ceb5..30b1fa379d71 100644
--- a/tools/testing/vsock/README
+++ b/tools/testing/vsock/README
@@ -36,6 +36,13 @@ Invoke test binaries in both directions as follows:
                        --control-port=1234 \
                        --peer-cid=3
 
+The SOCK_STREAM client loopback test checks a receive queue larger than
+INT_MAX. Both data sockets use VMADDR_CID_LOCAL on the client, regardless
+of --peer-cid. The server only waits for the result. This test does not
+exercise the host-to-guest transport. It skips if loopback or SIOCINQ is
+unavailable or if the client cannot confirm 3 GiB of available memory
+before filling the queue.
+
 Some tests are designed to produce kernel memory leaks. Leaks detection,
 however, is deferred to Kernel Memory Leak Detector. It is recommended to enable
 kmemleak (CONFIG_DEBUG_KMEMLEAK=y) and explicitly trigger a scan after each test
diff --git a/tools/testing/vsock/control.c b/tools/testing/vsock/control.c
index 0066e0324d35..52472250c021 100644
--- a/tools/testing/vsock/control.c
+++ b/tools/testing/vsock/control.c
@@ -172,13 +172,13 @@ unsigned long control_readulong(void)
  *
  * The caller must free() the returned string.
  */
-char *control_readln(void)
+char *control_readln_timeout(unsigned int seconds)
 {
 	char *buf = NULL;
 	size_t idx = 0;
 	size_t buflen = 0;
 
-	timeout_begin(TIMEOUT);
+	timeout_begin(seconds);
 
 	for (;;) {
 		ssize_t ret;
@@ -224,6 +224,11 @@ char *control_readln(void)
 	return buf;
 }
 
+char *control_readln(void)
+{
+	return control_readln_timeout(TIMEOUT);
+}
+
 /* Wait until a given line is received or a timeout occurs */
 void control_expectln(const char *str)
 {
diff --git a/tools/testing/vsock/control.h b/tools/testing/vsock/control.h
index c1f77fdb2c7a..f0c7876589be 100644
--- a/tools/testing/vsock/control.h
+++ b/tools/testing/vsock/control.h
@@ -9,6 +9,7 @@ void control_init(const char *control_host, const char *control_port,
 void control_cleanup(void);
 void control_writeln(const char *str);
 char *control_readln(void);
+char *control_readln_timeout(unsigned int seconds);
 unsigned long control_readulong(void);
 void control_expectln(const char *str);
 bool control_cmpln(char *line, const char *str, bool fail);
diff --git a/tools/testing/vsock/util.c b/tools/testing/vsock/util.c
index 299a4e8ecb63..23f10bdc0ff2 100644
--- a/tools/testing/vsock/util.c
+++ b/tools/testing/vsock/util.c
@@ -529,6 +529,11 @@ void run_tests(const struct test_case *test_cases,
 		control_cmpln(line, "NEXT", true);
 		free(line);
 
+		if (test_cases[i].run) {
+			puts(test_cases[i].run(opts) ? "ok" : "skipped");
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
index 10b9074fb87f..8ac8cd2fcf03 100644
--- a/tools/testing/vsock/vsock_test.c
+++ b/tools/testing/vsock/vsock_test.c
@@ -11,7 +11,11 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
+#include <err.h>
 #include <errno.h>
+#include <limits.h>
+#include <mntent.h>
+#include <stdint.h>
 #include <unistd.h>
 #include <linux/kernel.h>
 #include <sys/types.h>
@@ -2694,6 +2698,372 @@ static void test_so_inq_validation_client(const struct test_opts *opts)
 	close(fd);
 }
 
+/* Allow another GiB for skb overhead and other allocations. */
+#define QUEUE_MEMORY_MIN	(3ULL << 30)
+#define QUEUE_BATCH		(32U << 20)
+
+static bool memory_available(unsigned long long needed);
+
+static void set_large_buffer(int fd)
+{
+	setsockopt_ull_check(fd, AF_VSOCK, SO_VM_SOCKETS_BUFFER_MAX_SIZE,
+			     UINT32_MAX, "SO_VM_SOCKETS_BUFFER_MAX_SIZE");
+	setsockopt_ull_check(fd, AF_VSOCK, SO_VM_SOCKETS_BUFFER_SIZE,
+			     UINT32_MAX, "SO_VM_SOCKETS_BUFFER_SIZE");
+}
+
+static bool loopback_pair(int *tx, int *rx)
+{
+	struct sockaddr_vm addr;
+	socklen_t len = sizeof(addr);
+	int listener;
+
+	*tx = socket(AF_VSOCK, SOCK_STREAM, 0);
+	if (*tx < 0) {
+		if (errno == EAFNOSUPPORT || errno == EPROTONOSUPPORT)
+			return false;
+		err(EXIT_FAILURE, "socket");
+	}
+	listener = vsock_bind_try(VMADDR_CID_LOCAL, VMADDR_PORT_ANY,
+				  SOCK_STREAM);
+	if (listener < 0) {
+		if (errno != EADDRNOTAVAIL)
+			err(EXIT_FAILURE, "bind");
+		close(*tx);
+		return false;
+	}
+	set_large_buffer(listener);
+	set_large_buffer(*tx);
+	if (listen(listener, 1))
+		err(EXIT_FAILURE, "listen");
+	if (getsockname(listener, (struct sockaddr *)&addr, &len))
+		err(EXIT_FAILURE, "getsockname");
+	if (vsock_connect_fd(*tx, VMADDR_CID_LOCAL, addr.svm_port))
+		err(EXIT_FAILURE, "connect");
+	*rx = accept(listener, NULL, NULL);
+	if (*rx < 0)
+		err(EXIT_FAILURE, "accept");
+	close(listener);
+	return true;
+}
+
+static int queued_bytes(int fd)
+{
+	int bytes;
+
+	if (ioctl(fd, SIOCINQ, &bytes))
+		err(EXIT_FAILURE, "SIOCINQ");
+	return bytes;
+}
+
+/* Give the loopback worker time to deliver each batch. Control writes
+ * also use SIGALRM, so report progress outside this timeout section.
+ */
+static void wait_for_batch(int rx, int goal)
+{
+	timeout_begin(TIMEOUT);
+	while (queued_bytes(rx) != goal) {
+		timeout_check("SIOCINQ");
+		timeout_usleep(1000);
+	}
+	timeout_check("SIOCINQ");
+	timeout_end();
+}
+
+/* A single batch can take longer than the control socket timeout. */
+static void report_progress(time_t *last)
+{
+	struct timespec now;
+
+	if (clock_gettime(CLOCK_MONOTONIC, &now))
+		err(EXIT_FAILURE, "clock_gettime");
+	if (now.tv_sec - *last >= TIMEOUT / 3) {
+		control_writeln("PROGRESS");
+		*last = now.tv_sec;
+	}
+}
+
+static bool check_large_queue(int tx, int rx)
+{
+	static const char buf[60 * 1024] = { 'A', 'B', 'C' };
+	const unsigned int before = INT_MAX - 1;
+	unsigned int sent = 0;
+	unsigned char byte = 0;
+	time_t last = 0;
+	ssize_t ret;
+	int queued;
+
+	if (!vsock_ioctl_int(rx, SIOCINQ, 0)) {
+		fprintf(stderr, "SIOCINQ unavailable on the loopback stream\n");
+		return false;
+	}
+	while (sent < before) {
+		unsigned int goal = sent + min(before - sent, QUEUE_BATCH);
+
+		if (!memory_available(QUEUE_MEMORY_MIN - sent)) {
+			fprintf(stderr, "Cannot confirm enough memory\n");
+			return false;
+		}
+		while (sent < goal) {
+			size_t n = min_t(size_t, goal - sent, sizeof(buf));
+
+			send_buf(tx, buf, n, 0, n);
+			sent += n;
+			report_progress(&last);
+		}
+		/* Limit outstanding work and check the exact count
+		 * at INT_MAX - 1 before crossing the boundary.
+		 */
+		wait_for_batch(rx, goal);
+		report_progress(&last);
+	}
+
+	send_buf(tx, buf, 3, 0, 3);
+	if (shutdown(tx, SHUT_WR))
+		err(EXIT_FAILURE, "shutdown");
+
+	/* Loopback delivers the shutdown after the preceding data. The
+	 * receiver has not consumed anything, so exactly INT_MAX + 2
+	 * bytes are queued even if SIOCINQ reports a saturated count.
+	 */
+	report_progress(&last);
+	vsock_wait_remote_close(rx);
+	report_progress(&last);
+	queued = queued_bytes(rx);
+	ret = recv(rx, &byte, 1, MSG_PEEK | MSG_DONTWAIT);
+	if (ret != 1 || byte != 'A')
+		errx(EXIT_FAILURE, "MSG_PEEK returned %zd (%#x), SIOCINQ %d",
+		     ret, byte, queued);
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
+	return true;
+}
+
+static bool wait_for_result(void)
+{
+	/* A client operation can consume a full TIMEOUT after part of
+	 * the progress interval has already elapsed. Allow for both.
+	 */
+	for (;;) {
+		char *line = control_readln_timeout(2 * TIMEOUT);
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
+
+static bool test_stream_large_queue(const struct test_opts *opts)
+{
+	bool passed;
+	int tx, rx;
+
+	if (opts->mode == TEST_MODE_SERVER)
+		return wait_for_result();
+
+	if (!loopback_pair(&tx, &rx)) {
+		fprintf(stderr, "VSOCK loopback is unavailable\n");
+		control_writeln("SKIP");
+		return false;
+	}
+
+	passed = check_large_queue(tx, rx);
+	/* Closing rx can purge more than 2 GiB. */
+	control_writeln("PROGRESS");
+	close(tx);
+	close(rx);
+	control_writeln(passed ? "DONE" : "SKIP");
+	return passed;
+}
+
+/* Memory checks for a default test that queues over 2 GiB. */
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
+	FILE *f = cgroup_file(dir, name);
+	char word[4];
+	int ret = 0;
+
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
+/* A subtree mount can hide a tighter limit. Only the v2 root lacks
+ * cgroup.type, and only the v1 root has cgroup.sane_behavior.
+ */
+static bool cgroup_matches(const char *root, const char *dir, bool v2)
+{
+	bool found = false;
+	int pid, self = getpid();
+	FILE *f;
+
+	f = cgroup_file(root, v2 ? "cgroup.type" : "cgroup.sane_behavior");
+	if (f) {
+		fclose(f);
+		if (v2)
+			return false;
+	} else if (!v2 || errno != ENOENT) {
+		return false;
+	}
+
+	/* The membership path may be relative to another namespace. */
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
+static bool cgroup_has_room(const char *dir, bool v2, unsigned long long needed)
+{
+	unsigned long long limit, high, usage;
+	int ret;
+
+	if (v2) {
+		ret = cgroup_value(dir, "memory.max", &limit);
+		/* No limit here if the memory controller is disabled. */
+		if (ret == -ENOENT)
+			return true;
+		if (ret || cgroup_value(dir, "memory.high", &high))
+			return false;
+		limit = min(limit, high);
+		if (limit == ULLONG_MAX)
+			return true;
+		ret = cgroup_value(dir, "memory.current", &usage);
+	} else {
+		if (cgroup_value(dir, "memory.limit_in_bytes", &limit))
+			return false;
+		ret = cgroup_value(dir, "memory.usage_in_bytes", &usage);
+	}
+	return !ret && limit >= usage && limit - usage >= needed;
+}
+
+static bool cgroup_available(const char *member, bool v2,
+			     unsigned long long needed)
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
+		if (strcmp(mnt->mnt_type, v2 ? "cgroup2" : "cgroup"))
+			continue;
+		if (!v2 && !hasmntopt(mnt, "memory"))
+			continue;
+		if (snprintf(dir, sizeof(dir), "%s%s", mnt->mnt_dir,
+			     strcmp(member, "/") ? member : "") >= sizeof(dir))
+			continue;
+		if (!cgroup_matches(mnt->mnt_dir, dir, v2))
+			continue;
+
+		/* Check the leaf and every ancestor, including the root. */
+		do {
+			ok = cgroup_has_room(dir, v2, needed);
+			if (!strcmp(dir, mnt->mnt_dir))
+				break;
+			*strrchr(dir, '/') = '\0';
+		} while (ok);
+		break;
+	}
+	endmntent(mounts);
+	return ok;
+}
+
+static bool cgroup_memory_available(unsigned long long needed)
+{
+	FILE *f = fopen("/proc/self/cgroup", "r");
+	char *line = NULL;
+	size_t len = 0;
+	bool ok = false;
+
+	if (!f)
+		return errno == ENOENT; /* CONFIG_CGROUPS=n */
+	while (getline(&line, &len, f) >= 0) {
+		char *member = line;
+		struct mntent opts;
+
+		strsep(&member, ":");
+		opts.mnt_opts = strsep(&member, ":");
+		if (!member || *member != '/')
+			goto out;
+		if (*opts.mnt_opts && !hasmntopt(&opts, "memory"))
+			continue;
+		member[strcspn(member, "\n")] = '\0';
+		if (!strcmp(member, "/..") || !strncmp(member, "/../", 4) ||
+		    !cgroup_available(member, !*opts.mnt_opts, needed))
+			goto out;
+	}
+	ok = feof(f);
+out:
+	free(line);
+	fclose(f);
+	return ok;
+}
+
+static bool memory_available(unsigned long long needed)
+{
+	unsigned long long available = 0, low_free = ULLONG_MAX, kb;
+	FILE *f = fopen("/proc/meminfo", "r");
+	char line[128], key[32];
+
+	if (!f)
+		return false;
+	while (fgets(line, sizeof(line), f)) {
+		if (sscanf(line, "%31s %llu", key, &kb) != 2)
+			continue;
+		if (!strcmp(key, "MemAvailable:"))
+			available = kb;
+		/* Socket buffers cannot use highmem. */
+		if (!strcmp(key, "LowFree:"))
+			low_free = kb;
+	}
+	fclose(f);
+	return min(available, low_free) * 1024 >= needed &&
+	       cgroup_memory_available(needed);
+}
+
 static struct test_case test_cases[] = {
 	{
 		.name = "SOCK_STREAM connection reset",
@@ -2912,6 +3282,10 @@ static struct test_case test_cases[] = {
 		.name = "SO_INQ option validation",
 		.run_client = test_so_inq_validation_client,
 	},
+	{
+		.name = "SOCK_STREAM client loopback queue over INT_MAX",
+		.run = test_stream_large_queue,
+	},
 	{},
 };
 
