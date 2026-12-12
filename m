Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114160;
	b=BbU2ZT5oxFJX0IhMyGM/TntDvWelezjTFyh5glyT2SdKqYkKxxofo3kGVsTlCUVelYUf
	 LuehYlHQvou/sGYsPJD3uYDvdRzkfQLhq55gMEP61AKS9/w31JkOakJCyW1He7oqx4pYn
	 nCKAZuN3G7+VArTWgtTfGOTWjQUnaXRKdpHYFRzCCN70DPuVgNbVtNCJdfULPq+Kyxq7/
	 3aHo97I3edr/5D7x1gsrwkmDpiDMhG+NjXerB56iWSHOQgoXQ3yYhvgAP+BeT/aWi3vlJ
	 GJMh3CzTYoXEzXtMvoUORQNrmXlwfMGNH/i0MpWmAym7GUvFGFhCUDxPi6GyrYudjog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114160;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VKVIh+oW9ACC+ExboAf9R0s8pEkwGaYTQNWu/kwkhnA=;
	b=sw/7RcT6j5zz9KdJFketbcoJinnwxCFgI1RWM+E13kHFS+PMErqW1ACTOsqjMx1BVeQS
	 Nux0CMlAWtGZnECafHL7yKssMVPdKXEP3oRAlizWSL7lTKDYrYde6zye7eYTlf/7SqvO8
	 WlQTX+Zxv7jIlKNHieqTHXiu/qtXbhwVUrGUq3yfuJz2ujjsbEghqShDeBoHIejL8JvLz
	 rfFEkUh5LUAV6qA6tFKwAv4Ip4jiVvcPOMzh7eLRnkrStYoTJpiPyeI7zFk67pmaBvgUZ
	 ltHUmgxweumGjqHS6KWPSo5XmgXHHmgl+NFzXkNaiCc0cTRRAFJ1E/iYnkMYgWbPc8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6RnI08p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A36606A31A;
	Sat, 12 Dec 2026 22:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6RnI08p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2731F00936;
	Sat, 12 Dec 2026 22:22:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797114159;
	bh=VKVIh+oW9ACC+ExboAf9R0s8pEkwGaYTQNWu/kwkhnA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=n6RnI08pSWc7nwSv1q8B7j2liNaFmup2QELGyNqkB+hD+LpIJqkRpuunbmBf/p0qe
	 fmYr/R+FC2IuRoOlKZYpKqvwlyD0udl1SXzpd5iBZS2YMk3bakzrX1ltucXTh2nWQR
	 fNcRXsuO+p+AXLeQkW7Fr+xzdFs626VyuyUG1sBccQF+GcC9dSxBKD2f3J3Wxp8wk9
	 8Q2ZCsH3E4I5dEPRpvDD/VaTCkh2Vz+bsf2b9RgXCFEgO1UcL47SWhIqyeCA01O4Vz
	 pPidIL0+hiSFCBjY147vz42geHwjYMMp3UfgKUJgrIhRj8+Fk18D6BNskng8ZGvPsV
	 yfNehgN+FcKRA==
Subject:
 Re: [PATCH net 2/2] vsock/test: add test for SOCK_STREAM queues over INT_MAX
From: netdev-bot+sashiko@kernel.org
To: ryosuke@ikotaslabs.com
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org,
 arseny.krasnov@kaspersky.com, yudai@ikotaslabs.com, satoki@ikotaslabs.com
Date: Sat, 12 Dec 2026 22:22:38 +0000
Message-ID: <179711415839.3136.9591195710436320360@kernel.org>
In-Reply-To: <5de243819ed0eae06d089401198c894ed9d9ae73.1796693971.git.ryosuke@ikotaslabs.com>
References: <5de243819ed0eae06d089401198c894ed9d9ae73.1796693971.git.ryosuke@ikotaslabs.com>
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

- [Medium] The new default test case "SOCK_STREAM receive queue over
  INT_MAX" fails every time on this tree, on any machine with enough…
- [Medium] vsock/test: test_stream_large_queue() ignores peer_cid, runs
  local loopback
- [Low] On the server side, test_stream_large_queue()
  (tools/testing/vsock/vsock_test_large_queue.c) waits in a…

--

vsock/test: add test for SOCK_STREAM queues over INT_MAX

This commit adds a default vsock_test case that queues INT_MAX + 2 bytes
on a local AF_VSOCK SOCK_STREAM loopback connection. It checks that a
1-byte MSG_PEEK and the 1-byte reads after it succeed, and that SIOCINQ
saturates at INT_MAX above the boundary. If memory or cgroup headroom
can't be confirmed, or loopback is unavailable, the test skips.

> diff --git a/tools/testing/vsock/vsock_test_large_queue.c b/tools/testing/vsock/vsock_test_large_queue.c
> new file mode 100644
> index 0000000000000..593e862727068
> --- /dev/null
> +++ b/tools/testing/vsock/vsock_test_large_queue.c

[ ... ]

> +	vsock_wait_remote_close(rx);
> +	queued = queued_bytes(rx);
> +	ret = recv(rx, &byte, 1, MSG_PEEK | MSG_DONTWAIT);
> +	if (ret != 1 || byte != 'A') {
> +		fprintf(stderr, "MSG_PEEK returned %zd (byte %#x), SIOCINQ %d\n",
> +			ret, byte, queued);
> +		exit(EXIT_FAILURE);
> +	}

[Severity: Medium]
Will this recv() succeed on a kernel that only has the SIOCINQ clamp?

The commit message says the test exercises "both the receive readiness
fix and the SIOCINQ fix". The receive readiness fix doesn't seem to be in
the tree yet. vsock_connectible_wait_data() in net/vmw_vsock/af_vsock.c
still returns an s64 count through an int:

net/vmw_vsock/af_vsock.c:vsock_connectible_wait_data() {
	s64 data;
	...
	data = vsock_connectible_has_data(vsk);
	...
	return data;
}

With 0x80000001 bytes queued, that value becomes -2147483647, and
__vsock_stream_recvmsg() treats it as an error:

	err = vsock_connectible_wait_data(sk, &wait, timeout,
					  &recv_data, target);
	if (err <= 0)
		break;

Nothing is copied, and RCV_SHUTDOWN is not set on rx (only peer_shutdown
is). So recv() returns -2147483647, ret != 1, and the test calls
exit(EXIT_FAILURE). The recv_byte() and recv_buf() calls that follow
would go down the same path.

The test is added as a default entry in test_cases[] in vsock_test.c. On
any machine with enough memory and vsock_loopback, wouldn't every plain
vsock_test run now fail?

The SIOCINQ clamp commit ("vsock: clamp SIOCINQ count to INT_MAX") says
the regression test "passes together with the separately posted STREAM
fix". That fix isn't identified here by subject or link.

Could this patch be ordered after the receive readiness fix in the same
series, and could the commit message name that fix?

[ ... ]

> +bool test_stream_large_queue(const struct test_opts *opts)
> +{
> +	if (opts->mode == TEST_MODE_CLIENT)
> +		return test_stream_large_queue_client();
> +
> +	/* Both data sockets are local to the client. Wait for its result,
> +	 * keeping the normal per-message timeout on slower clients.
> +	 */
> +	for (;;) {
> +		char *line = control_readln();

[Severity: Medium]
Should this test look at opts->peer_cid before running?

Every other case in vsock_test.c exercises the transport selected by
--peer-cid. test_stream_large_queue() instead calls
test_stream_large_queue_client() whenever opts->mode is
TEST_MODE_CLIENT. That function hardcodes VMADDR_CID_LOCAL in both
loopback_listener() and vsock_connect_fd(). Whichever side runs as the
client therefore tests its own kernel's vsock_loopback transport, not
the peer it was asked to test against.

tools/testing/selftests/vsock/vmtest.sh runs vsock_test in client mode
on the host with --peer-cid set to the guest CID. Examples are
test_vm_server_host_client() and the namespace host-to-VM connect
tests. In the usual vmtest.sh workflow only the guest boots the newly
built kernel.

On a host with at least 3 GiB available and vsock_loopback loaded,
this case then tests the host kernel instead of the guest. If the host
lacks the SIOCINQ and receive readiness fixes, the run fails even
though the guest kernel under test is fixed. Even on a fixed host,
each of those runs queues more than 2 GiB of skbs on the host and
learns nothing about the guest.

At the same time, vm_start() doesn't pass a memory size to vng. The
loopback run inside the VM will therefore usually fail the 3 GiB
headroom check and skip, so the kernel actually under test never runs
this case.

Should test_stream_large_queue() skip unless opts->peer_cid is
VMADDR_CID_LOCAL? Or would you rather queue the data over the
transport selected by --peer-cid, with the memory checks done on the
receiving side?

[Severity: Low]
Is the control_readln() window long enough for one batch?

control_readln() in tools/testing/vsock/control.c calls
timeout_begin(TIMEOUT) once per line, and TIMEOUT is 10 seconds. The
server therefore allows only 10 seconds between two BATCH lines.

Between two BATCH lines, test_stream_large_queue_client() does all of
this:

	if (sent && !memory_available(QUEUE_MEMORY_MIN - sent))
	...
	while (sent < goal) {
		...
		send_buf(tx, buf, n, 0, n);
		...
	}
	...
	if (!vsock_ioctl_int(rx, SIOCINQ, goal))
	...
	control_writeln("BATCH");

That is about 550 send_buf() calls of 60 KiB each for a 32 MiB batch.
Each send_buf() and vsock_ioctl_int() call gets its own 10 second budget.
The client can therefore legitimately spend more than 10 seconds on one
batch.

Throughput could drop below about 3.2 MiB/s, for example under heavy
reclaim while 2 GiB of skbs are allocated, or in a slow emulated guest.
In that case, could the server time out on the control socket while the
client is still making progress, and fail the test spuriously?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796693971.git.ryosuke%40ikotaslabs.com
