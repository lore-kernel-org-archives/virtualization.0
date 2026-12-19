Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657057;
	b=FwljYupbyM4Xj+xsZr5aOpUerbC8+MXbdt86qeLOmqECTLwz8av6xzyivVvtB0iL8Vgr
	 yFxouzcvI7TtTfkz8Ym1qoMnDprBN7B37xq1MMHKuPsv2h/9hMg8Npk/jNwlgrgQRrDjt
	 EX9pO1qeH4oMGoD9bS8mud+ZLKlGG9Q7yVFah6YsVC86TVYDgV5rVyqgX8WN3ks/Cy8/F
	 2snjaZgkHyBPnmWxm9MIm1XIT+Y44HwT8JDVoR8floOgRtOn8WDhE7j97nXRHT10YAsRU
	 qBx9wtLkZGPzsci8/Y24ep7eJ6bwmUSvdtuLRxSs8jo8/63L9vWPYZaDjMOk/dUnbQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aJEAIbk400P+W9RR1IMj2PYmu/XIlner5/DKjEYXF5A=;
	b=1mkfoLWeCsVnY3lN/N8DWUF9uiP0ebEI4IqPB7F8qLjWVAFN2qb/I/KB8Gkg5rBT37od
	 n2Kurx3THAF+1ra3UShZoOuP1QVYm/BIEtpyVHDPO9fgp0LekPj8Itkhy0NPyHL5bqhoB
	 1znTkc60GW1I1qt0zgTV0ivGJJY6WsmoLO2UTFxBh3FTdZwJ2KpdmVJ3JHt5mjbqdv9fA
	 ku9+riGLbni+i5LvtaR38R58YRXc30we6rkegBYAZxvMZVMDrwGW2XCQ8Ufpqshkl74XU
	 PxD9NfWHnSh7LbfYvs1B2c/ARMBnIsM0nSxEF90m7qNtIfMbsWI8M2aasrgS8kRv7GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=XJXeMP6M;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83C5606A32D
	for <virtualization@lists.linux.dev>; Sat, 19 Dec 2026 05:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83C5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=XJXeMP6M
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e647b688a3so764573b3a.0
        for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 21:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797657056; x=1798261856; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aJEAIbk400P+W9RR1IMj2PYmu/XIlner5/DKjEYXF5A=;
        b=XJXeMP6MT/UqVjKu0c0Xl8ODPsm9/PF8T7zpEsEcNr/a5/5OAQT9r2yQUQXadhUreC
         cyMdbQPwrMffrxeajUn/3e/kQUyBOPvHWzR3Hioxv64ZRLGj/O0sIraLPqlDZ5w46R/X
         W61YsLvwom3S+G9iIMV9BlHlYZvd4GI3LHbxBbacmdbyFkahQDuL6EDNh/86SRQ9sTJ1
         H5cOYjLO438jcNnH2+9MfD+IqolDCNQfemQjv80t/MT1hOAY81P1d1CoDHuMCbAcKEqt
         mScZzSGSlFk39q/Ka0yRFvMPlf10OvUPdOpvZyl95HIF902NcNS5ZyH3ZHua7mDNus/Q
         A2fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657056; x=1798261856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aJEAIbk400P+W9RR1IMj2PYmu/XIlner5/DKjEYXF5A=;
        b=t1nBXtC6wUZCg4ogP3jQCvT6gp0+slivwzjJiJxfmxCrFbs1cY+eacCddROWcweZUj
         q8JTEGk1WZo7Clyphxgexjl8gspWict2ZzDVR4h6Ty23ZCuVR/ClNNPme0dQVf38rYkY
         B2iJSiJ0aa2NCQBkAnFkWfL1qKt5AEc+Yax+edBxqfUJobZNK8QTJTAxjTcP3SB4OTIa
         Gdeuh70Cykg4nA/qc8BwPUl0fotWt77SDpzKsReCFK7zN84X64aMZ985RI81ozttLpHT
         6pxFchIttwzGvH1z30OC8Hy2OqctnIeGg2yDvtAoZMxwb48O2iHa5pg/keZVZ/8Eot6v
         uSRw==
X-Forwarded-Encrypted: i=1; AL+hErHRoNpTmaCF7xMGrzQyf7yCaetHIlIgaeZunHYtvQznFcyrUtKeTon6tjxGa2k3F98gYrQfay3JRzjeY9HAJg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEJXqu+8Mufv3f37QpucE37/s1c0cR3chVNO3hrtyN9zG8cs3Uv
	/+TBfnFAx2N3BPosMyxQE3D0Ftm/pU7MQHQYB28n/KoIzeoLYX1g7tgpbwLEUMJ3s/b1
X-Gm-Gg: AZFdTZdrht44u3Zrdx7oqqQzOz8LE3nvQCWSyBMmbPC1PAJHPhzI1WJgoVjeLDnWXYv
	Nw615bEUWogWsXnk2DJbRw1T1EY9doGZJu2W0NFXcuvHVIkQvnX89C6tk4zgnCnhRw3X1GswzmF
	YMlwYYkkZFYQVb0CBaDasIM85qTNq2JkBwJmkUbqJJz0Z/CRQU4aSSObMzBkhz7T4z7o/F9Nyfp
	d9HooaRhN8FWCu/JusyfzurTby2+MOorCwCyfC2cH0trq/x0SIarwVi40aKFNuml5YAZxb8Czto
	6jmyKJpD7+Ruz8Gybn4qu9GDePZlF6Y/FWxvSgrAd9wpIz8Ox8RCVQZyK7oyxwtjJ7jyeF5IMxb
	dzP/sJPk3edsoYOb16M3A2jQSiYuotgnAYwkK5v5wUS9fY7Xr9gh9p+Xt79JbsvrEoCf9CdX69V
	hIxSM1rM+31fui3mnhfBq2IjSxcFV93VjITlteW3bu0Ug+cIHi3WOUyAhDLICQlSNB+NtUq9e6J
	YnLrm1oPDGi8aIPYEcWhRB0heQXx9udwU9UJjjY9rgpBTCLpeKYDNndPU0us4IMfGdGIQGxAXtV
	sNKoMxcnr2pCyUaQHi9EJVF2UYZLFPa+2v8a2qTtfJWgpoJutShokSkOSflPWGkq9DW0IFBsmUJ
	6SuOehc3241ARgDPp/B1giVioAOucJ4ZwaaplV1qNtXpGXQkMj051HtWuk7qPA6QDQ+7bNp8rrB
	ovVGvaNYL5xH8rkXHCJ8P1khxkatMLu9Uo
X-Received: by 2002:a17:90b:3f0b:b0:3b1:bd6d:fcc2 with SMTP id 98e67ed59e1d1-3b9b4238f09mr485662a91.40.1797657056010;
        Fri, 18 Dec 2026 21:10:56 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd248besm1121897a91.2.2026.12.18.21.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:10:55 -0800 (PST)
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
Subject: [PATCH net v4 3/3] vsock/test: add test for SOCK_STREAM queues over INT_MAX
Date: Sat, 19 Dec 2026 14:08:55 +0900
Message-ID: <20261219050855.188253-4-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219050855.188253-1-ryosuke@ikotaslabs.com>
References: <20261219050855.188253-1-ryosuke@ikotaslabs.com>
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

The queue alone takes over 2 GiB on the client, so skip this test
by default. Use the existing --pick option on both ends to run it.
Both data sockets use VMADDR_CID_LOCAL on the client regardless of
--peer-cid. The server only handles the control connection.

Check SIOCINQ every 32 MiB and sleep 1 ms between retries to let
the loopback worker run. Send progress updates outside timed waits
since both use SIGALRM. Allow the server two timeout intervals per
line for this test to cover a full client wait between updates.

Add an optional run callback to struct test_case so both sides can
report a skip after the NEXT barrier if loopback or SIOCINQ is
unavailable. Keep the existing run_client and run_server paths for
cases without that callback.

Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 tools/testing/vsock/README       |  10 ++
 tools/testing/vsock/control.c    |   9 +-
 tools/testing/vsock/control.h    |   1 +
 tools/testing/vsock/util.c       |   5 +
 tools/testing/vsock/util.h       |   2 +
 tools/testing/vsock/vsock_test.c | 191 +++++++++++++++++++++++++++++++
 6 files changed, 216 insertions(+), 2 deletions(-)

diff --git a/tools/testing/vsock/README b/tools/testing/vsock/README
index 680ce666ceb5..707f3aa3ad71 100644
--- a/tools/testing/vsock/README
+++ b/tools/testing/vsock/README
@@ -36,6 +36,16 @@ Invoke test binaries in both directions as follows:
                        --control-port=1234 \
                        --peer-cid=3
 
+The SOCK_STREAM client loopback test for queues over INT_MAX is skipped
+by default. It queues just over 2 GiB on the client. Allow extra memory
+for socket buffer overhead and check the client's cgroup limits first.
+Find the test ID with vsock_test --list and pass --pick <id> on both
+sides to run it.
+
+Both data sockets use VMADDR_CID_LOCAL on the client regardless of
+--peer-cid. The server only waits for the result. The test skips if
+loopback or SIOCINQ is unavailable.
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
index 10b9074fb87f..05d52915cea8 100644
--- a/tools/testing/vsock/vsock_test.c
+++ b/tools/testing/vsock/vsock_test.c
@@ -11,7 +11,10 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
+#include <err.h>
 #include <errno.h>
+#include <limits.h>
+#include <stdint.h>
 #include <unistd.h>
 #include <linux/kernel.h>
 #include <sys/types.h>
@@ -2694,6 +2697,189 @@ static void test_so_inq_validation_client(const struct test_opts *opts)
 	close(fd);
 }
 
+#define QUEUE_BATCH		(32U << 20)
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
 static struct test_case test_cases[] = {
 	{
 		.name = "SOCK_STREAM connection reset",
@@ -2912,6 +3098,11 @@ static struct test_case test_cases[] = {
 		.name = "SO_INQ option validation",
 		.run_client = test_so_inq_validation_client,
 	},
+	{
+		.name = "SOCK_STREAM client loopback queue > INT_MAX (opt-in)",
+		.run = test_stream_large_queue,
+		.skip = true,
+	},
 	{},
 };
 
