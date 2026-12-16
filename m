Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451972;
	b=DEBfbY2OARubt/OOSl8LG/4ClEfUd7nr4NvxJmbP4tEy8gAJDGw5Fd0QjC3oa6+8LQEt
	 I62HRL3fgGBTPuQQlA1mNZhrQD9Et3PYu2/cwjK7yr1JkQ5LrGdM9Q5tVZfMLn1n9QrGe
	 OpMbPW+xbLb0DOyD2ghZT0VAd3gPKGvnwcOi66IlV0+UwWs0HYFK+xsWqdz6uz6PM/cE/
	 WonV/U5fFMGuiW3PO6YtN95rx9S9ypHYm/2pQtJkzXSFPneh3cJeSn5X4BAZzdDPBUr4P
	 1x1A/AxQz58i7+8yYQP7ijHN2fqOwQMOmaIke1bIVvfLAMHSs8mONm/KdPBfw6U3YLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451972;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=txf/cm8SaVaNCple8rie8CtlFpPPfnjZYuQb0SQoiEg=;
	b=NWbw/Epk0QOjLwAWQWtwtaAcCK+pN6NT1CMz43et7muq011BVhCsuL0p9R83DOhRiMvE
	 7utecmFhEPrlpe1ruCQ+S/ol06NUFPahnbmpis7husclmi70EzRGW9KHOWgjvDRkS2LiS
	 G8r8avYyHLVORFpCB2hOzYpA3O/6PSC9uzVJkPGzUzmb5qFBZpbesVGaxLx5DlFdvdPV4
	 oriQB0Z0bgG8Ky+RjtI5rI93Xfr6wvsfZhs3wvFXrCcTVfDizLUJrB61CPoJ7sjJXtBel
	 e+1mWmMM9kylxRsflLk1mbhu2N+ikhyLGlzj5BPZbbiG531g9MInsjwuidOKgRUFecQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYv5i8rD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46554606A695
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 20:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYv5i8rD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDB761F00936;
	Wed, 16 Dec 2026 20:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451972;
	bh=txf/cm8SaVaNCple8rie8CtlFpPPfnjZYuQb0SQoiEg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iYv5i8rDMIkJGEYQozyDkctJVYg+iQbPNeTarzD3cP6EXAGiJiALNFYzl5BjQSTKs
	 GyXXocYnqf/1pJkjaT3WPU9/fnw/bwdWXFylJkoarSQhX2Hu1hkmTmdnbnqVO0S6K2
	 XpYY3B+/upQItpaLFYb54v05UOXEGOhY/ghVEtRnXG+0hvOfn4jbNEu6E52C5ZRkiV
	 T3N9RrC7GM/Ri16MaLjVzmzfXl1m+A6TnsmJGYYi7olz9GEQWW4tGiPWEXPliYwrt+
	 6aktIPJIlIPe23jomiuEf2DfhdI6l7z3Qa0t+Llz6iSQK0tmDcmuVCb+OKlJqUTbYQ
	 +5Zs5cnp7CZeg==
Message-ID: <sashiko-outbox-273803@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 3/3] vsock/test: add test for SOCK_STREAM queues
 over INT_MAX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryosuke Iwahashi" <ryosuke@ikotaslabs.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261215201143.1215653-4-ryosuke@ikotaslabs.com>
References: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
 <20261215201143.1215653-4-ryosuke@ikotaslabs.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 20:12:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] vsock/test: server control_readln() timeout during unguarded
  client phases
- [Low] vsock/test: unthrottled SIOCINQ spin contends with
  vsock_loopback_work()
--

commit 591594a2fe1688f25205fe7308645671002bfca1
Author: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>

vsock/test: add test for SOCK_STREAM queues over INT_MAX

This commit adds a vsock_test case that queues INT_MAX + 2 bytes on a
client-local AF_VSOCK SOCK_STREAM loopback connection and verifies
MSG_PEEK and SIOCINQ behavior across the INT_MAX boundary.

> diff --git a/tools/testing/vsock/vsock_test_large_queue.c b/tools/testing=
/vsock/vsock_test_large_queue.c
> new file mode 100644
> index 0000000000000..7226c82494dbd
> --- /dev/null
> +++ b/tools/testing/vsock/vsock_test_large_queue.c

[ ... ]

> +	while (sent < before) {
> +		unsigned int goal =3D sent + min(before - sent, QUEUE_BATCH);
> +
> +		if (sent && !memory_available(QUEUE_MEMORY_MIN - sent))
> +			goto close_sockets;
> +		while (sent < goal) {
> +			size_t n =3D min_t(size_t, goal - sent, sizeof(buf));
> +
> +			send_buf(tx, buf, n, 0, n);
> +			sent +=3D n;
> +			report_progress(&last);
> +		}
> +		/* Limit outstanding work on the sender. The last checkpoint
> +		 * also verifies the exact count just below the boundary.
> +		 */
> +		if (!vsock_ioctl_int(rx, SIOCINQ, goal))
> +			exit(EXIT_FAILURE);
> +	}

[Severity: Low]
Does calling vsock_ioctl_int() after every 32 MiB batch contend heavily
with vsock_loopback_work()?

vsock_ioctl_int() polls ioctl(SIOCINQ) in a tight loop with no sleep or
yield between iterations, and each call acquires lock_sock(rx) and
vvs->rx_lock in vsock_ioctl().  Because vsock_loopback allocates its
workqueue with WQ_PERCPU, vsock_loopback_work() runs on the sender's CPU
and needs the same locks to deliver the ~547 skbs in each batch.

Across 64 checkpoints, this busy-spin competes with the loopback kworker
for both locks and CPU slices, slowing the test and increasing the risk
of spurious timeouts on single-vCPU or slow VMs.  Adding a short
timeout_usleep() between retries in vsock_ioctl_int() would avoid
starving vsock_loopback_work().

> +	send_buf(tx, buf, 3, 0, 3);
> +	if (shutdown(tx, SHUT_WR)) {
> +		perror("shutdown");
> +		exit(EXIT_FAILURE);
> +	}
> +	/* Loopback delivers the shutdown after the preceding data. The
> +	 * receiver has not consumed anything, so exactly INT_MAX + 2
> +	 * bytes are queued even if SIOCINQ reports a saturated count.
> +	 */
> +	vsock_wait_remote_close(rx);

[ ... ]

> +close_sockets:
> +	close(tx);
> +	close(rx);
> +skip:
> +	control_writeln(passed ? "DONE" : "SKIP");
> +	return passed;
> +}

[Severity: Low]
Can the server time out in control_readln() during the client phases
that do not call report_progress()?

report_progress() is only invoked inside the inner send_buf() loop with
a 3-second (TIMEOUT / 3) whole-second threshold, so nearly 3 seconds can
already have elapsed when a batch finishes.  Outside that loop,
vsock_ioctl_int(), vsock_wait_remote_close(), and close(rx) all run
without sending PROGRESS, and each wait helper has its own 10-second
TIMEOUT budget.

In addition, once tx shuts down, close(rx) synchronously purges up to
2 GiB of queued skbs in virtio_transport_remove_sock() ->
__skb_queue_purge() before DONE or SKIP is written.  On slow, emulated,
or debug/KASAN kernels, the unguarded gap can exceed the server's
10-second control_readln() timeout and abort the test with EXIT_FAILURE
even when every client step stays within its own timeout.  Sending
progress updates around the wait helpers and reporting DONE or SKIP
before closing rx would avoid these false server timeouts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215201143.1215=
653-1-ryosuke@ikotaslabs.com?part=3D3
