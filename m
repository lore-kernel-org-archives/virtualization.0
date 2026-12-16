Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453596;
	b=xIfmiD2VIx+DCLRcr2xe4k+A3AwMLPG0fgF9mW9TS+f+rqaSKRU1EDuu+uSnG65Fdfy7
	 tmGyiO+PjVU1uo7TIiaenhPRF8i8xi4fCWPN0zPPx9cmrFBerWySc4J39XiFtEt3c53QG
	 S9QAl/AhJeeZDwjw/8pHzaxHWpP9TUkXD+0vKMhh5fnVLHVR0s5zDMBviAYZddOT/1mcI
	 l11vpdB7fNP9P1dIHO/PeBYyCbUFvSoGMmSJHHsep409hZOgmEBZiuBiYfNbvnq+ea0zw
	 Cc40SSsn5WOTzTVdulImM7l66qiiWJEaD9YWkDrtqEggff9+0sXQm8c1Piq5Gf9nFkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453596;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mPZ43Kt7q+SiTWAFHTaYElDlkbMuZV3emTCRAn4YhMU=;
	b=ED9dpqJQqJauBQCd7HwtGI7q8lbm8941qXSsLSyr1zYUiiLjbws+JMTbNJMt8ieok/Iv
	 sXYH6EPLAjCAq5yQkz2FVAX32MIcx8fMwjOYkLq02SDTWX90aMc4Y5WpY5cYX2NN2hT+A
	 WMSzyB0/KAO+Fr9VnNtCig5ogrCR7w4/XKziEWkmQ6OJMFGpfEstWTqxJgPfS2VzMaFwM
	 X67JKdGhqBQgu2GNKyTy51f2cOT3vXCVTzhvw7K53RRUrpmZjxJlW08SZzhIFBXO1ApK+
	 3VtY1MAp/dTEddvkVjrlPwMVgScxszOfDcOC+x8eRY0nYmntPbssXyvbmop5B2R8tkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7tdrYdf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A82C606A696;
	Wed, 16 Dec 2026 20:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7tdrYdf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B03C1F00936;
	Wed, 16 Dec 2026 20:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453596;
	bh=mPZ43Kt7q+SiTWAFHTaYElDlkbMuZV3emTCRAn4YhMU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=O7tdrYdfn6OmsU7HmnTQWK82fRjBHS0NxVjmeFkaVQsDhbUTvu0gIVvZc+HkZgLtn
	 lGqR8FLy3mKHknTB0dZbSwtouiFDfdK7oDsaPqnrqnvTX/gz7lxVUhYcAtAHUbc0ZP
	 c/9vDf3fDiONzPi67eBb4aH+6NQN5hBi0aoAi/4afS6JudwrrTfV7hSGjMVpaJpCGW
	 KgPCWQ19Hc/28RrV1SbDyw3aTXy4jG0JwcY62J2h/6GPBCGbAU75926JSFx65fGAjB
	 fOQXasHXJVo1OIgSO9VceA/kX2ENQVBw+9AfktXhg6wSiAqvsK/ZRuTUo4C5YY3zmQ
	 qE6Hz62ivQ0RA==
Subject: Re: [PATCH net v2 3/3] vsock/test: add test for SOCK_STREAM queues
 over INT_MAX
From: netdev-bot+sashiko@kernel.org
To: ryosuke@ikotaslabs.com
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org,
 arseny.krasnov@kaspersky.com, yudai@ikotaslabs.com, satoki@ikotaslabs.com
Date: Wed, 16 Dec 2026 20:39:55 +0000
Message-ID: <179745359507.3136.5255135093953582399@kernel.org>
In-Reply-To: <20261215201143.1215653-4-ryosuke@ikotaslabs.com>
References: <20261215201143.1215653-4-ryosuke@ikotaslabs.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The PROGRESS keepalive only runs inside the inner send loop of
  `test_stream_large_queue_client()`…
- [Medium] The new case is registered in vsock_test's default list
  (vsock_test.c:2916-2919), and the commit message calls it a "default…
- [Low] The patch changes the shared vsock test harness, but the commit
  message never says so.

--

vsock/test: add test for SOCK_STREAM queues over INT_MAX

This adds a vsock_test case that queues INT_MAX + 2 bytes on a client-local
AF_VSOCK SOCK_STREAM loopback connection. It checks MSG_PEEK and SIOCINQ
saturation around the INT_MAX boundary. It also adds a combined run()
callback to struct test_case, plus PROGRESS keepalives from the client to
the server.

> diff --git a/tools/testing/vsock/util.c b/tools/testing/vsock/util.c
> index 299a4e8ecb634..2065c405ba875 100644
> --- a/tools/testing/vsock/util.c
> +++ b/tools/testing/vsock/util.c
> @@ -529,6 +529,11 @@ void run_tests(const struct test_case *test_cases,
>  		control_cmpln(line, "NEXT", true);
>  		free(line);
>  
> +		if (test_cases[i].run) {
> +			printf("%s\n", test_cases[i].run(opts) ? "ok" : "skipped");
> +			continue;
> +		}
> +

[Severity: Low]
This isn't a bug, but the commit message only describes the new test case.
This hunk, and the new run member in struct test_case in util.h, change the
shared harness. vsock_test, vsock_diag_test and vsock_uring_test all use it.

The change adds a third dispatch mode. When .run is set, run_client and
run_server are bypassed.

It also lets a test print "skipped" after the NEXT barrier has passed.
Until now, "skipped" was only decided at the NEXT/SKIP barrier, through
.skip or a peer SKIP. Existing tests that skip at run time (for example
"Test skipped, SIOCINQ not supported") still print "ok".

Could the commit message describe this harness change, or could the change
go in its own patch?

[ ... ]

> diff --git a/tools/testing/vsock/vsock_test_large_queue.c b/tools/testing/vsock/vsock_test_large_queue.c
> new file mode 100644
> index 0000000000000..7226c82494dbd
> --- /dev/null
> +++ b/tools/testing/vsock/vsock_test_large_queue.c
> @@ -0,0 +1,398 @@

[ ... ]

> +/* A single batch can take longer than the control socket timeout. */
> +static void report_progress(time_t *last)
> +{
> +	struct timespec now;
> +
> +	if (clock_gettime(CLOCK_MONOTONIC, &now)) {
> +		perror("clock_gettime");
> +		exit(EXIT_FAILURE);
> +	}
> +	if (now.tv_sec - *last >= TIMEOUT / 3) {
> +		control_writeln("PROGRESS");
> +		*last = now.tv_sec;
> +	}
> +}

[ ... ]

> +	while (sent < before) {
> +		unsigned int goal = sent + min(before - sent, QUEUE_BATCH);
> +
> +		if (sent && !memory_available(QUEUE_MEMORY_MIN - sent))
> +			goto close_sockets;
> +		while (sent < goal) {
> +			size_t n = min_t(size_t, goal - sent, sizeof(buf));
> +
> +			send_buf(tx, buf, n, 0, n);
> +			sent += n;
> +			report_progress(&last);
> +		}
> +		/* Limit outstanding work on the sender. The last checkpoint
> +		 * also verifies the exact count just below the boundary.
> +		 */
> +		if (!vsock_ioctl_int(rx, SIOCINQ, goal))
> +			exit(EXIT_FAILURE);

[Severity: Medium]
Can the server's control_readln() time out while the client waits here?

report_progress() is only called from the inner send loop, and it sends at
most one PROGRESS every TIMEOUT / 3 seconds. vsock_ioctl_int() then
busy-polls SIOCINQ under its own timeout and never writes to the control
socket:

tools/testing/vsock/util.c:vsock_ioctl_int() {
    ...
	timeout_begin(TIMEOUT);
	do {
		ret = ioctl(fd, op, &actual);
		...
		timeout_check(name);
	} while (actual != expected);
    ...
}

Loopback delivery is asynchronous. vsock_loopback_send_pkt() only queues
the skb and calls queue_work(), so the backlog from a 32 MiB batch drains
while the client sits in this wait. The busy-polling ioctl also competes
with the loopback worker for lock_sock(rx) and for the CPU.

On the server side, each control_readln() arms timeout_begin(TIMEOUT) and
exits the process when it expires. Suppose the last PROGRESS went out about
3 seconds before the batch finished, and the drain then takes more than
about 7 seconds. Would the server then abort the whole vsock_test run,
while the client is still within its own timeout?

The tail has the same gap. send_buf(), shutdown(),
vsock_wait_remote_close(rx), the recv/SIOCINQ checks and the close() calls
all run before DONE is written, with no PROGRESS in between.

The commit message says "A single 32 MiB batch can take longer than the
control socket timeout". That looks like the case the keepalive was meant
to cover.

Should PROGRESS also be sent during the SIOCINQ checkpoint and the tail
phase?

[ ... ]

> +bool test_stream_large_queue(const struct test_opts *opts)
> +{
> +	if (opts->mode == TEST_MODE_CLIENT) {
> +		if (opts->peer_cid != VMADDR_CID_LOCAL) {
> +			control_writeln("SKIP");
> +			return false;
> +		}

[Severity: Medium]
Does this check make the new case skip in every documented configuration?

The commit message calls this a "default vsock_test case", and it is
registered in the default test_cases[] list in vsock_test.c. However,
tools/testing/vsock/README only documents --peer-cid=2 and --peer-cid=3.
The host/guest runs in tools/testing/selftests/vsock/vmtest.sh use
${VSOCK_CID} or 2. All of these would hit this SKIP.

The test body never uses the peer CID. Both endpoints are local
VMADDR_CID_LOCAL sockets, and loopback_listener() already skips on
EAFNOSUPPORT, EPROTONOSUPPORT and EADDRNOTAVAIL.

The only in-tree path that uses peer CID 1 is test_vm_loopback() in
vmtest.sh. It runs inside a vng VM, and vmtest.sh does not set a memory
size for that VM. memory_available(QUEUE_MEMORY_MIN) would likely fail the
3 GiB check there too.

A skip prints "skipped" and does not fail the suite. In the standard runs,
coverage for "vsock: avoid narrowing the receive queue length to int" and
"vsock: clamp SIOCINQ count to INT_MAX" would then be silently missing.

Is the peer_cid check needed, given that loopback_listener() already checks
whether loopback is available?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215201143.1215653-1-ryosuke%40ikotaslabs.com
