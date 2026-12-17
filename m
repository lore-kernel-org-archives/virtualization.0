Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546244;
	b=PzL+HIFF9AnNB2jQyTrPCSbbP3M7slwyilyiafUjIt/T5/4evF/AHaLVTST8R4NfNNpc
	 UxgfDez2CZmikT/LV0+H3Ct/7LWO3YpTUR/hu3q6czFXnqTyYmExj3XE0FP1/0u9Lwwiy
	 rE/ZFovXDGWQfpDPiSGIRbLax8HPcK5fUkusaYxtg4Okue/qUN1TOvjGVWwJWDj6f5UoX
	 b4ies4JteTcheEUPtL70VNIxEIu5Oc8GxSdTTtzzqmVAiitfgJXNIeMKQ7vG18MLUU85j
	 6htHekb9zX4ogVEndfv2sCVU8JCd8+EB9sVo4YtuSqojxcJh/5UI1xIyBfJlmn2T22A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546244;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=TW/W4lRCH3bsTXrdZXhEK+h7lNAWhetZzxSR2zzifzo=;
	b=nsfuzwf6DHBk6hMR1zoXSxK+ffeMZ+XkSkg3BDaEa3oyLMcI8IAcCFcg/mOtMxydLFyt
	 r5BCzJZXhsDSNMNz89J2FCJIFcj7nGoRfeKkvKjvCEfmcJzX5A1SK0ctvpDXQX4RZH34R
	 2grV1wBcsPDfEnv1ioe3pwjMbqf18Ofl+b5UqLv7Q4WbnqXRiWXEIkkLKbBy0gqlvB9/i
	 1/c2qTBLcK/q+4JvNemfkeh3P9FZVJWiNDsvIBdSMwu9QARVhx/geMa8BG//Gs6mM5HiS
	 UNAHUfDML5UMoDQfvi4fEkdhlj2DcYafqzE0KGPmWsAn+v9xcotoypnfsdiX9wOvkUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=k3Lqpc1c;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720EE606A323
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 22:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720EE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=k3Lqpc1c
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHMMZnZ549586;
	Thu, 17 Dec 2026 14:23:18 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=TW/W4lRCH3b
	sTXrdZXhEK+h7lNAWhetZzxSR2zzifzo=; b=k3Lqpc1cRPGdfphlneO0a8ss4MC
	GppRKw/xIr56+yZyzIC12tt7ciKNoLCC1cmz1Qu++2z/SAVDk29uB7rX/xEJ4fy0
	sNscQboYsf5kZhInpcz7vVvonyipzEdR7P1TiwHdWkEcjo/WlYud8SKeaHsJjLU3
	Svck6MK4BBCykg1jWTSgVYoDjHprGS+RdqrmrWuWMvApbyarYMdbV9+X3Sa5QEYK
	w5D1rQV07S+NIwAHCVs23yEnpK+y4PTvEejLeqdFfea5KuGcGEMgUhed7FWdziTH
	LQNi1fuuKI8vesBDpps6s1mb+vv6LFVAHe6lipDeyJFh1wKqChUxvOCI66Q==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jmenbmjmg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 17 Dec 2026 14:23:18 -0800 (PST)
Received: from localhost (2620:10d:c08b:7f::4fac) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Thu, 17 Dec
 2026 22:23:17 +0000
Date: Thu, 17 Dec 2026 14:23:16 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
CC: <sgarzare@redhat.com>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <kuba@kernel.org>, <pabeni@redhat.com>, <willemb@google.com>,
        <horms@kernel.org>, <virtualization@lists.linux.dev>,
        <netdev@vger.kernel.org>, <arseny.krasnov@kaspersky.com>,
        <yudai@ikotaslabs.com>, <satoki@ikotaslabs.com>, <leonardi@redhat.com>,
        <niuxuewei.nxw@antgroup.com>
Subject: Re: [PATCH net v3 3/3] vsock/test: add test for SOCK_STREAM queues
 over INT_MAX
Message-ID: <ayRg1M/xW2G4hxuU@devvm29614.prn0.facebook.com>
References: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
 <20261217001330.2669971-4-ryosuke@ikotaslabs.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261217001330.2669971-4-ryosuke@ikotaslabs.com>
X-Proofpoint-GUID: GyJoYVuhBYnLNX0fUFByCUvVs_GGElS9
X-Authority-Analysis: v=2.4 cv=U7wHnuru c=1 sm=1 tr=0 ts=6b2460d6 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22 a=zKgH_vKTAAAA:8
 a=pcRFVi-8HMkdEcorZq8A:9 a=CjuIK1q_8ugA:10 a=du4HxHiUfc_2GX_4BbY-:22
X-Proofpoint-ORIG-GUID: GyJoYVuhBYnLNX0fUFByCUvVs_GGElS9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfX9p3e7xkPsOVO
 dFagXaxhWdM6zUMyda/o/XcPDGCelur6D7J64YDXSumQVeHiZ4foTAVaAHIay9e2CFLKNvOnO2K
 p2MG/5RvbhHnhdXxSiuGw4+lwVCfBkg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfX7hrl8TjUgSUK
 CJ/bP3duNH84daFtQck3QLkMz6uciJNpv48Ierb9C9E7PSIzm+9lPBuQT/tDG5zs0fByg5c2Kes
 dZ3a2vpOIRBi3Vz+L2lnqbvmZ5XEsGShwDRjRpSCoFbVEC9wMu6JgLFidj3H41vYKha7iTD7nDv
 UN5acebCUahLyOdOxqPZbZwSH+qGcdV9OxTybVX21Q6KgyIy2Du8UGdw9Dut1R/2kmkt66UmcEF
 3hAcMNu8OpKb3U2JftsuNbBlxVa91veYnWeuu1xI0i6FquSJRs9c/pWebtQMe6HuFvNHkpTVLJ3
 UQw+u895PSV3Bm1WxIoracq9MXw84MWLZkV9DfghlBCilLJcGGPQrrG5+WrC5mR5Lmcb3thEobi
 6ydUIzZUi7ri9mqqZb0cHR4qswgCzvBk1/pGIOwTHfgVqSxDjTYByqlTTXlGH4PItSCpLJzTtxh
 HHHUHgQV6WwM5maeXlg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01

On Thu, Dec 17, 2026 at 09:13:30AM +0900, Ryosuke Iwahashi wrote:
> Add a vsock_test case for "vsock: avoid narrowing the receive queue
> length to int" and "vsock: clamp SIOCINQ count to INT_MAX". Queue
> INT_MAX + 2 bytes on a SOCK_STREAM socket. Check that MSG_PEEK reads
> the first byte without consuming it and that SIOCINQ saturates at
> INT_MAX and reports the exact count again below the boundary.
> 
> Use loopback on the client for both data sockets. The peer only
> handles the control channel. Skip if loopback or SIOCINQ is
> unavailable or if the client cannot confirm 3 GiB of headroom,
> including visible cgroup limits. Recheck the remaining requirement
> as the queue fills.
> 
> Check SIOCINQ every 32 MiB and sleep 1 ms between retries to let
> the loopback worker run. Send progress updates outside timed waits
> since both use SIGALRM. Allow the server two timeout intervals per
> line for this test to cover a full client wait between updates.
> 
> Add an optional run callback to struct test_case so both sides can
> report a skip after the NEXT barrier. Keep the existing run_client
> and run_server paths for cases without that callback.
> 
> Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
> ---
>  tools/testing/vsock/README       |   7 +
>  tools/testing/vsock/control.c    |   9 +-
>  tools/testing/vsock/control.h    |   1 +
>  tools/testing/vsock/util.c       |   5 +
>  tools/testing/vsock/util.h       |   2 +
>  tools/testing/vsock/vsock_test.c | 374 +++++++++++++++++++++++++++++++
>  6 files changed, 396 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/vsock/README b/tools/testing/vsock/README
> index 680ce666ceb5..30b1fa379d71 100644
> --- a/tools/testing/vsock/README
> +++ b/tools/testing/vsock/README
> @@ -36,6 +36,13 @@ Invoke test binaries in both directions as follows:
>                         --control-port=1234 \
>                         --peer-cid=3
>  
> +The SOCK_STREAM client loopback test checks a receive queue larger than
> +INT_MAX. Both data sockets use VMADDR_CID_LOCAL on the client, regardless
> +of --peer-cid. The server only waits for the result. This test does not
> +exercise the host-to-guest transport. It skips if loopback or SIOCINQ is
> +unavailable or if the client cannot confirm 3 GiB of available memory
> +before filling the queue.
> +
>  Some tests are designed to produce kernel memory leaks. Leaks detection,
>  however, is deferred to Kernel Memory Leak Detector. It is recommended to enable
>  kmemleak (CONFIG_DEBUG_KMEMLEAK=y) and explicitly trigger a scan after each test
> diff --git a/tools/testing/vsock/control.c b/tools/testing/vsock/control.c
> index 0066e0324d35..52472250c021 100644
> --- a/tools/testing/vsock/control.c
> +++ b/tools/testing/vsock/control.c
> @@ -172,13 +172,13 @@ unsigned long control_readulong(void)
>   *
>   * The caller must free() the returned string.
>   */
> -char *control_readln(void)
> +char *control_readln_timeout(unsigned int seconds)
>  {
>  	char *buf = NULL;
>  	size_t idx = 0;
>  	size_t buflen = 0;
>  
> -	timeout_begin(TIMEOUT);
> +	timeout_begin(seconds);
>  
>  	for (;;) {
>  		ssize_t ret;
> @@ -224,6 +224,11 @@ char *control_readln(void)
>  	return buf;
>  }
>  
> +char *control_readln(void)
> +{
> +	return control_readln_timeout(TIMEOUT);
> +}
> +
>  /* Wait until a given line is received or a timeout occurs */
>  void control_expectln(const char *str)
>  {
> diff --git a/tools/testing/vsock/control.h b/tools/testing/vsock/control.h
> index c1f77fdb2c7a..f0c7876589be 100644
> --- a/tools/testing/vsock/control.h
> +++ b/tools/testing/vsock/control.h
> @@ -9,6 +9,7 @@ void control_init(const char *control_host, const char *control_port,
>  void control_cleanup(void);
>  void control_writeln(const char *str);
>  char *control_readln(void);
> +char *control_readln_timeout(unsigned int seconds);
>  unsigned long control_readulong(void);
>  void control_expectln(const char *str);
>  bool control_cmpln(char *line, const char *str, bool fail);
> diff --git a/tools/testing/vsock/util.c b/tools/testing/vsock/util.c
> index 299a4e8ecb63..23f10bdc0ff2 100644
> --- a/tools/testing/vsock/util.c
> +++ b/tools/testing/vsock/util.c
> @@ -529,6 +529,11 @@ void run_tests(const struct test_case *test_cases,
>  		control_cmpln(line, "NEXT", true);
>  		free(line);
>  
> +		if (test_cases[i].run) {
> +			puts(test_cases[i].run(opts) ? "ok" : "skipped");
> +			continue;
> +		}
> +
>  		if (opts->mode == TEST_MODE_CLIENT)
>  			run = test_cases[i].run_client;
>  		else
> diff --git a/tools/testing/vsock/util.h b/tools/testing/vsock/util.h
> index 9dabb547021e..18e253e20df5 100644
> --- a/tools/testing/vsock/util.h
> +++ b/tools/testing/vsock/util.h
> @@ -65,6 +65,8 @@ struct test_case {
>  	/* Called when test mode is TEST_MODE_SERVER */
>  	void (*run_server)(const struct test_opts *opts);
>  
> +	/* Combined callback for cases which can skip at run time. */
> +	bool (*run)(const struct test_opts *opts);
>  	bool skip;
>  };
>  
> diff --git a/tools/testing/vsock/vsock_test.c b/tools/testing/vsock/vsock_test.c
> index 10b9074fb87f..8ac8cd2fcf03 100644
> --- a/tools/testing/vsock/vsock_test.c
> +++ b/tools/testing/vsock/vsock_test.c
> @@ -11,7 +11,11 @@
>  #include <stdio.h>
>  #include <stdlib.h>
>  #include <string.h>
> +#include <err.h>
>  #include <errno.h>
> +#include <limits.h>
> +#include <mntent.h>
> +#include <stdint.h>
>  #include <unistd.h>
>  #include <linux/kernel.h>
>  #include <sys/types.h>
> @@ -2694,6 +2698,372 @@ static void test_so_inq_validation_client(const struct test_opts *opts)
>  	close(fd);
>  }
>  
> +/* Allow another GiB for skb overhead and other allocations. */
> +#define QUEUE_MEMORY_MIN	(3ULL << 30)
> +#define QUEUE_BATCH		(32U << 20)
> +
> +static bool memory_available(unsigned long long needed);
> +
> +static void set_large_buffer(int fd)
> +{
> +	setsockopt_ull_check(fd, AF_VSOCK, SO_VM_SOCKETS_BUFFER_MAX_SIZE,
> +			     UINT32_MAX, "SO_VM_SOCKETS_BUFFER_MAX_SIZE");
> +	setsockopt_ull_check(fd, AF_VSOCK, SO_VM_SOCKETS_BUFFER_SIZE,
> +			     UINT32_MAX, "SO_VM_SOCKETS_BUFFER_SIZE");
> +}
> +
> +static bool loopback_pair(int *tx, int *rx)
> +{
> +	struct sockaddr_vm addr;
> +	socklen_t len = sizeof(addr);
> +	int listener;
> +
> +	*tx = socket(AF_VSOCK, SOCK_STREAM, 0);
> +	if (*tx < 0) {
> +		if (errno == EAFNOSUPPORT || errno == EPROTONOSUPPORT)
> +			return false;
> +		err(EXIT_FAILURE, "socket");
> +	}
> +	listener = vsock_bind_try(VMADDR_CID_LOCAL, VMADDR_PORT_ANY,
> +				  SOCK_STREAM);
> +	if (listener < 0) {
> +		if (errno != EADDRNOTAVAIL)
> +			err(EXIT_FAILURE, "bind");
> +		close(*tx);
> +		return false;
> +	}
> +	set_large_buffer(listener);
> +	set_large_buffer(*tx);
> +	if (listen(listener, 1))
> +		err(EXIT_FAILURE, "listen");
> +	if (getsockname(listener, (struct sockaddr *)&addr, &len))
> +		err(EXIT_FAILURE, "getsockname");
> +	if (vsock_connect_fd(*tx, VMADDR_CID_LOCAL, addr.svm_port))
> +		err(EXIT_FAILURE, "connect");
> +	*rx = accept(listener, NULL, NULL);
> +	if (*rx < 0)
> +		err(EXIT_FAILURE, "accept");
> +	close(listener);
> +	return true;
> +}
> +
> +static int queued_bytes(int fd)
> +{
> +	int bytes;
> +
> +	if (ioctl(fd, SIOCINQ, &bytes))
> +		err(EXIT_FAILURE, "SIOCINQ");
> +	return bytes;
> +}
> +
> +/* Give the loopback worker time to deliver each batch. Control writes
> + * also use SIGALRM, so report progress outside this timeout section.
> + */
> +static void wait_for_batch(int rx, int goal)
> +{
> +	timeout_begin(TIMEOUT);
> +	while (queued_bytes(rx) != goal) {
> +		timeout_check("SIOCINQ");
> +		timeout_usleep(1000);
> +	}
> +	timeout_check("SIOCINQ");
> +	timeout_end();
> +}
> +
> +/* A single batch can take longer than the control socket timeout. */
> +static void report_progress(time_t *last)
> +{
> +	struct timespec now;
> +
> +	if (clock_gettime(CLOCK_MONOTONIC, &now))
> +		err(EXIT_FAILURE, "clock_gettime");
> +	if (now.tv_sec - *last >= TIMEOUT / 3) {
> +		control_writeln("PROGRESS");
> +		*last = now.tv_sec;
> +	}
> +}
> +
> +static bool check_large_queue(int tx, int rx)
> +{
> +	static const char buf[60 * 1024] = { 'A', 'B', 'C' };
> +	const unsigned int before = INT_MAX - 1;
> +	unsigned int sent = 0;
> +	unsigned char byte = 0;
> +	time_t last = 0;
> +	ssize_t ret;
> +	int queued;
> +
> +	if (!vsock_ioctl_int(rx, SIOCINQ, 0)) {
> +		fprintf(stderr, "SIOCINQ unavailable on the loopback stream\n");
> +		return false;
> +	}
> +	while (sent < before) {
> +		unsigned int goal = sent + min(before - sent, QUEUE_BATCH);
> +
> +		if (!memory_available(QUEUE_MEMORY_MIN - sent)) {
> +			fprintf(stderr, "Cannot confirm enough memory\n");
> +			return false;
> +		}
> +		while (sent < goal) {
> +			size_t n = min_t(size_t, goal - sent, sizeof(buf));
> +
> +			send_buf(tx, buf, n, 0, n);
> +			sent += n;
> +			report_progress(&last);
> +		}
> +		/* Limit outstanding work and check the exact count
> +		 * at INT_MAX - 1 before crossing the boundary.
> +		 */
> +		wait_for_batch(rx, goal);
> +		report_progress(&last);
> +	}
> +
> +	send_buf(tx, buf, 3, 0, 3);
> +	if (shutdown(tx, SHUT_WR))
> +		err(EXIT_FAILURE, "shutdown");
> +
> +	/* Loopback delivers the shutdown after the preceding data. The
> +	 * receiver has not consumed anything, so exactly INT_MAX + 2
> +	 * bytes are queued even if SIOCINQ reports a saturated count.
> +	 */
> +	report_progress(&last);
> +	vsock_wait_remote_close(rx);
> +	report_progress(&last);
> +	queued = queued_bytes(rx);
> +	ret = recv(rx, &byte, 1, MSG_PEEK | MSG_DONTWAIT);
> +	if (ret != 1 || byte != 'A')
> +		errx(EXIT_FAILURE, "MSG_PEEK returned %zd (%#x), SIOCINQ %d",
> +		     ret, byte, queued);
> +	expect_res(queued, INT_MAX, "SIOCINQ above INT_MAX");
> +
> +	recv_byte(rx, 1, MSG_DONTWAIT);
> +	expect_res(queued_bytes(rx), INT_MAX, "SIOCINQ after first byte");
> +	recv_buf(rx, &byte, 1, MSG_DONTWAIT, 1);
> +	expect_res(byte, 'B', "second byte");
> +	expect_res(queued_bytes(rx), INT_MAX, "SIOCINQ at INT_MAX");
> +	recv_buf(rx, &byte, 1, MSG_DONTWAIT, 1);
> +	expect_res(byte, 'C', "third byte");
> +	expect_res(queued_bytes(rx), INT_MAX - 1, "SIOCINQ below INT_MAX");
> +
> +	return true;
> +}
> +
> +static bool wait_for_result(void)
> +{
> +	/* A client operation can consume a full TIMEOUT after part of
> +	 * the progress interval has already elapsed. Allow for both.
> +	 */
> +	for (;;) {
> +		char *line = control_readln_timeout(2 * TIMEOUT);
> +		bool more = control_cmpln(line, "PROGRESS", false);
> +		bool ok = control_cmpln(line, "DONE", false);
> +
> +		if (!more && !ok)
> +			control_cmpln(line, "SKIP", true);
> +		free(line);
> +		if (!more)
> +			return ok;
> +	}
> +}
> +
> +static bool test_stream_large_queue(const struct test_opts *opts)
> +{
> +	bool passed;
> +	int tx, rx;
> +
> +	if (opts->mode == TEST_MODE_SERVER)
> +		return wait_for_result();
> +
> +	if (!loopback_pair(&tx, &rx)) {
> +		fprintf(stderr, "VSOCK loopback is unavailable\n");
> +		control_writeln("SKIP");
> +		return false;
> +	}
> +
> +	passed = check_large_queue(tx, rx);
> +	/* Closing rx can purge more than 2 GiB. */
> +	control_writeln("PROGRESS");
> +	close(tx);
> +	close(rx);
> +	control_writeln(passed ? "DONE" : "SKIP");
> +	return passed;
> +}
> +
> +/* Memory checks for a default test that queues over 2 GiB. */
> +static FILE *cgroup_file(const char *dir, const char *name)
> +{
> +	char path[PATH_MAX];
> +
> +	if (snprintf(path, sizeof(path), "%s/%s", dir, name) >= sizeof(path)) {
> +		errno = ENAMETOOLONG;
> +		return NULL;
> +	}
> +	return fopen(path, "r");
> +}
> +
> +static int cgroup_value(const char *dir, const char *name,
> +			unsigned long long *value)
> +{
> +	FILE *f = cgroup_file(dir, name);
> +	char word[4];
> +	int ret = 0;
> +
> +	if (!f)
> +		return -errno;
> +	if (fscanf(f, "%llu", value) != 1) {
> +		if (fscanf(f, "%3s", word) == 1 && !strcmp(word, "max"))
> +			*value = ULLONG_MAX;
> +		else
> +			ret = -EINVAL;
> +	}
> +	fclose(f);
> +	return ret;
> +}
> +
> +/* A subtree mount can hide a tighter limit. Only the v2 root lacks
> + * cgroup.type, and only the v1 root has cgroup.sane_behavior.
> + */
> +static bool cgroup_matches(const char *root, const char *dir, bool v2)
> +{
> +	bool found = false;
> +	int pid, self = getpid();
> +	FILE *f;
> +
> +	f = cgroup_file(root, v2 ? "cgroup.type" : "cgroup.sane_behavior");
> +	if (f) {
> +		fclose(f);
> +		if (v2)
> +			return false;
> +	} else if (!v2 || errno != ENOENT) {
> +		return false;
> +	}
> +
> +	/* The membership path may be relative to another namespace. */
> +	f = cgroup_file(dir, v2 ? "cgroup.threads" : "tasks");
> +	if (!f)
> +		return false;
> +	while (fscanf(f, "%d", &pid) == 1) {
> +		if (pid == self) {
> +			found = true;
> +			break;
> +		}
> +	}
> +	fclose(f);
> +	return found;
> +}
> +
> +static bool cgroup_has_room(const char *dir, bool v2, unsigned long long needed)
> +{
> +	unsigned long long limit, high, usage;
> +	int ret;
> +
> +	if (v2) {
> +		ret = cgroup_value(dir, "memory.max", &limit);
> +		/* No limit here if the memory controller is disabled. */
> +		if (ret == -ENOENT)
> +			return true;
> +		if (ret || cgroup_value(dir, "memory.high", &high))
> +			return false;
> +		limit = min(limit, high);
> +		if (limit == ULLONG_MAX)
> +			return true;
> +		ret = cgroup_value(dir, "memory.current", &usage);
> +	} else {
> +		if (cgroup_value(dir, "memory.limit_in_bytes", &limit))
> +			return false;
> +		ret = cgroup_value(dir, "memory.usage_in_bytes", &usage);
> +	}
> +	return !ret && limit >= usage && limit - usage >= needed;
> +}
> +
> +static bool cgroup_available(const char *member, bool v2,
> +			     unsigned long long needed)
> +{
> +	struct mntent *mnt;
> +	char dir[PATH_MAX];
> +	bool ok = false;
> +	FILE *mounts;
> +
> +	mounts = setmntent("/proc/self/mounts", "r");
> +	if (!mounts)
> +		return false;
> +	while ((mnt = getmntent(mounts))) {
> +		if (strcmp(mnt->mnt_type, v2 ? "cgroup2" : "cgroup"))
> +			continue;
> +		if (!v2 && !hasmntopt(mnt, "memory"))
> +			continue;
> +		if (snprintf(dir, sizeof(dir), "%s%s", mnt->mnt_dir,
> +			     strcmp(member, "/") ? member : "") >= sizeof(dir))
> +			continue;
> +		if (!cgroup_matches(mnt->mnt_dir, dir, v2))
> +			continue;
> +
> +		/* Check the leaf and every ancestor, including the root. */
> +		do {
> +			ok = cgroup_has_room(dir, v2, needed);
> +			if (!strcmp(dir, mnt->mnt_dir))
> +				break;
> +			*strrchr(dir, '/') = '\0';
> +		} while (ok);
> +		break;
> +	}
> +	endmntent(mounts);
> +	return ok;
> +}
> +
> +static bool cgroup_memory_available(unsigned long long needed)
> +{
> +	FILE *f = fopen("/proc/self/cgroup", "r");
> +	char *line = NULL;
> +	size_t len = 0;
> +	bool ok = false;
> +
> +	if (!f)
> +		return errno == ENOENT; /* CONFIG_CGROUPS=n */
> +	while (getline(&line, &len, f) >= 0) {
> +		char *member = line;
> +		struct mntent opts;
> +
> +		strsep(&member, ":");
> +		opts.mnt_opts = strsep(&member, ":");
> +		if (!member || *member != '/')
> +			goto out;
> +		if (*opts.mnt_opts && !hasmntopt(&opts, "memory"))
> +			continue;
> +		member[strcspn(member, "\n")] = '\0';
> +		if (!strcmp(member, "/..") || !strncmp(member, "/../", 4) ||
> +		    !cgroup_available(member, !*opts.mnt_opts, needed))
> +			goto out;
> +	}
> +	ok = feof(f);
> +out:
> +	free(line);
> +	fclose(f);
> +	return ok;
> +}
> +
> +static bool memory_available(unsigned long long needed)
> +{
> +	unsigned long long available = 0, low_free = ULLONG_MAX, kb;
> +	FILE *f = fopen("/proc/meminfo", "r");
> +	char line[128], key[32];
> +
> +	if (!f)
> +		return false;
> +	while (fgets(line, sizeof(line), f)) {
> +		if (sscanf(line, "%31s %llu", key, &kb) != 2)
> +			continue;
> +		if (!strcmp(key, "MemAvailable:"))
> +			available = kb;
> +		/* Socket buffers cannot use highmem. */
> +		if (!strcmp(key, "LowFree:"))
> +			low_free = kb;
> +	}
> +	fclose(f);
> +	return min(available, low_free) * 1024 >= needed &&
> +	       cgroup_memory_available(needed);
> +}
> +
>  static struct test_case test_cases[] = {
>  	{
>  		.name = "SOCK_STREAM connection reset",
> @@ -2912,6 +3282,10 @@ static struct test_case test_cases[] = {
>  		.name = "SO_INQ option validation",
>  		.run_client = test_so_inq_validation_client,
>  	},
> +	{
> +		.name = "SOCK_STREAM client loopback queue over INT_MAX",
> +		.run = test_stream_large_queue,
> +	},
>  	{},
>  };
>  

My bad, when I suggested checking for memory at runtime I failed to
realize how much extra code this was going to be in order to do
correctly. After seeing it, I agree with your original suggestion to
just skip by default, that way we can leave out the memory_available() /
cgroup helpers?

Best,
Bobby
