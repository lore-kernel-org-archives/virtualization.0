Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437542;
	b=We5P0OvjN6R1FklOdvOLsSdYdwvQbxZwJQtIseAg+w8Al2G6yAKGnfjteOZKKNsQ0Y4u
	 uE/n8SBqvazgUNIkA2rpcWTvyUD+Zsu9V3XdJHT9YG7Xj+KRVBS6ubgwtKcT4CZEgeNwp
	 L3nj3v/7msKk/6qJOfGfEMqEDAyUbolWRj6u602iNaziEh2pHvdFry9yzgARHKEF8dYd6
	 GwJYyZVMTZHrOr9r28uN7E+KqtNRTU1aPVpufUrXai6Cs+YASBUdnmhYO0SLfUAcLqfye
	 H8NH7v0qZGTZCNjU8G1lV6dLF+SbujI1BDITL0Ev8Nce5LYRoBf4O3MZd77Z9eOx6Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437542;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BkDTvzfGTmB6UA+d781jKAfvownY49KQ4IJAZil/g5g=;
	b=mawLCGVZ4g1hnnmb3BXqRIo9m9E9dhnxaTNcP0N4/PMkTMf0sAOM1cUAbQpOPC0Fp9KF
	 gfzOUAwb5dyenil5mATB1iraMbTMeP8UT3DVqw773Os0+0Aa6I5HysWfasT6SyorH6EFc
	 qGdOi4sb4C0qP9ab6mh1cPOKJwuIN8M1xgkYRHX1QMHfszK+Amy12F1gMjNw6Al011jKQ
	 83yu2rhaAwp9ZGx/Cxqi7sOiS5698lpuUDBxDLN1eQ3EcnUuKa//vwI7kincX1hN271pM
	 GCq4aNqV29MhatO8avu2mXiqWnGkpdIj+yr1qRg7HOt1mIycuUR4yrb4NnPtLCUT0fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTsP1t9C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53DA606A327;
	Wed, 16 Dec 2026 16:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTsP1t9C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1F0C1F01569;
	Wed, 16 Dec 2026 16:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437541;
	bh=BkDTvzfGTmB6UA+d781jKAfvownY49KQ4IJAZil/g5g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aTsP1t9CEYtg7VFXB4ulTWH8rHIS2KTyzaX26u7jLdc61qX9xWItEfR71UbJ3KoJ1
	 Gje9ooNHybDevr3Cacce+6vmh6wQa/XTbz1Y9btPpSB/G7x6mvKwkQX6LvaiNrM7Fu
	 tzbwtlGHkTwrCw+hlZVOMeXEuiJpvppZM5WQ9fF+YhciJbIVCDB5S3AzqMKWF57uze
	 gatkPZLkxvdTmtJGTePStHTQf1H0xVuqZz5NP2+6Xz2mGPfazAKFSdd051nL1qWlFo
	 rk9frM9Dq2kS9L9UYqIr3tEkAtC39P0vRE68OGwOHkvlmjOdeDOZO8bLWVzqOkkPLr
	 bRlQi3KXhlBRw==
Subject:
 Re: [PATCH net 4/4] selftests/vsock: extend loopback tests with SEQPACKET
From: netdev-bot+sashiko@kernel.org
To: mhal@rbox.co
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, mst@redhat.com, shuah@kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Wed, 16 Dec 2026 16:12:20 +0000
Message-ID: <179743754024.3136.13160810089558328524@kernel.org>
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>
References: <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Race between the two legs of the test.
- [Low] The commit message ("Test both SOCK_STREAM and _SEQPACKET.") does
  not say that test_ns_same_local_loopback_ok (vmtest.sh:1140-1142,…
- [Low] selftests/vsock: hardcoded SOCK_STREAM=1 breaks MIPS ABI in
  vmtest.sh

--

selftests/vsock: extend loopback tests with SEQPACKET

This commit extends the two-namespace loopback tests in vmtest.sh. Each case
now runs once with SOCK_STREAM and once with SOCK_SEQPACKET. A test passes
only if both legs return the same result and that result matches the
expected one.

> Test both SOCK_STREAM and _SEQPACKET.

[Severity: Low]
Should the commit message say that test_ns_same_local_loopback_ok() now
depends on the earlier patch in this series, "vsock: allow SEQPACKET for
local-mode same-ns loopback"?

That patch changes vsock_loopback_seqpacket_allow() from:

    return vsock_net_mode_global(vsk);

to:

    return true;

Without that change, the kernel refuses the local0 -> local0 SEQPACKET
connect. rc1 then comes back as 1 while exp_rc is 0, so a test that passed
before now fails.

> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
> index c20fe07065d9c..8521a0b6adb02 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh
> @@ -1102,16 +1102,19 @@ __test_loopback_two_netns_sotype() {
>  
>  __test_loopback_two_netns() {
>  	local -r SOCK_STREAM=1
> +	local -r SOCK_SEQPACKET=5

[Severity: Low]
Is SOCK_STREAM=1 right on every architecture this script runs on?

This patch adds SOCK_SEQPACKET=5 next to the SOCK_STREAM=1 that an
earlier patch in this series introduced. Both values are passed to
socat as socktype=, and socat hands that number straight to
socket(), so it has to match the host ABI. SOCK_SEQPACKET is 5
everywhere. MIPS, however, selects ARCH_HAS_SOCKET_TYPES, and
arch/mips/include/asm/socket.h defines:

    SOCK_DGRAM  = 1,
    SOCK_STREAM = 2,

On a MIPS host the STREAM leg therefore creates an AF_VSOCK
SOCK_DGRAM socket. vsock_create() wires that socket up to
vsock_dgram_ops, whose .listen is sock_no_listen(). The socat
listener exits right away, and host_wait_for_listener() then waits
until its timeout expires.

After that, test_ns_diff_global_to_global_loopback_ok() and
test_ns_same_local_loopback_ok() get rc0=1 and fail. The three
loopback _fails tests are worse. There rc0=1 for the wrong reason,
the SEQPACKET leg also returns 1, and the new
rc0 == rc1 == exp_rc check reports KSFT_PASS. Namespace isolation
for SOCK_STREAM was never actually exercised.

Before this series the script did not pass socktype= at all, so
socat used the host's own stream type, and MIPS worked. Could the
STREAM leg leave socktype= off and rely on socat's default, or is
there a reason to keep it explicit? If it has to stay explicit,
would it be better to look the value up at runtime instead of
hardcoding it?

[ ... ]

>  	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
>  	rc0=$?
> +	__test_loopback_two_netns_sotype "$@" "$SOCK_SEQPACKET"
> +	rc1=$?

[Severity: Medium]
Can the SEQPACKET leg race with the teardown of the STREAM listener here?

Both legs use the same ns1 and the same fixed port, set in
__test_loopback_two_netns_sotype():

    local port=12345

terminate_pids() tears down the STREAM leg's listener. It only sends a
signal and never waits for the process to exit:

    kill -SIGTERM "${pid}" &>/dev/null || :

On the kernel side, __vsock_find_bound_socket_net() compares cid, port and
vsock_net_check_mode(), but not sk_type, so STREAM and SEQPACKET share one
port space. If the old socat still holds its listening socket when the new
one binds, __vsock_bind_connectible() fails:

    if (__vsock_find_bound_socket_net(&new_addr, net))
        return -EADDRINUSE;

Nobody sees that error, because the listener's stderr is redirected to
/dev/null.

wait_for_listener() also matches on the port alone:

    if ss --listening --vsock --numeric | grep -q ":${port} "; then

So it can match the dying STREAM listener and return before the SEQPACKET
listener exists.

In the three loopback _fails tests (exp_rc=1), the STREAM listener is always
killed while blocked in accept(). If the race hits there, rc1=1 matches
exp_rc, and the SEQPACKET leg passes without testing namespace isolation.

In test_ns_diff_global_to_global_loopback_ok() and
test_ns_same_local_loopback_ok(), the same race gives rc1=1 and a spurious
failure.

Would it make sense to wait for the listener pid after terminate_pids(), use
a different port for each socket type, or make the readiness check
type-aware?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34%40rbox.co
