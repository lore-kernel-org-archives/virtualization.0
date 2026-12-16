Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437540;
	b=vqzRUClhJDicheQNFfZfWZSASqEuXudiL9NZ2WdflT37mijV9qEEsxXQVtlo3JzW9At1
	 ReD0sAYFajcDRNsKqOr8qEFLgQ9Q2xQea2nazcDl3Ono6UhE9YczdQxsF28ujkzbay3Gw
	 YHgi9jHLTkdlR5Z79sDKs5USSF0hPyHqwYty0AV1gsQPrzIFB+4yl7pRzj/5lwqzRGPn4
	 3ZNUachmmdfhHx7lOP0Psz2PsQbMh1McJfOyLVpnqunEKcrJRPRbYYyU0TPw9ewiCQOeB
	 YPbuMCc23IBy2rEiqtLYCBaLYfyVjrpApzko3KT9zHsMn+I4vxOFD3gnSxShY5zJSeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437540;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zwor3243LkfSrPVLxI+DUcShRdfw9Zj8CzteB/uZ+M4=;
	b=kjbI28ufpQVjug24+ztQ2cUXBBguFFBz9ez6wi7PoQdeV1PAXAdYNGEt31jiWxXomHSz
	 m3mWlDkVTVu9tGTnLBwOceapfLHZvbaIQq281aqZFe0ZMM1o1cj5A5zBdUtjgBaZ34B3I
	 Tna4oC+2pWfnVlUj/wSDnAys4efZ31miMQ3k8svAYKdSNP5bGClNbpMjblhZAV7VT9W62
	 BqEnBI62Jt+1KPKVpEz0FhEE53c/nFGhLU9KAPACQlAcyQrJ6TKiThcTVs4WTHXPEgrPZ
	 AuiLdlAXZjtBNHaVvBstpgktOIcGlz0GAi+4IovphXN3acM/hN2qhbzvEnPwsHdLumA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4i1nikD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38167606A31D;
	Wed, 16 Dec 2026 16:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4i1nikD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3541A1F00936;
	Wed, 16 Dec 2026 16:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437540;
	bh=zwor3243LkfSrPVLxI+DUcShRdfw9Zj8CzteB/uZ+M4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=E4i1nikDE38Rg0DMycyV+UkldXsKfniac2IT4BGt3liD1tBdyxvbQ9hEqUEk1+xKW
	 7XOHQkkpNxLAkwAz/SlRRts5nJD9m0Jc6nVAD8FyggiC5s+N1RuOyxe09/ZH3kwH2W
	 G7ESY2G5Q7T3LD+BsIvK6m+YzMSZBh0wvDjOBA+6RhpmIAxa3m0UBxLjWwfivwuRfq
	 tFb9CUb3HMxMij6xqkj6KoVA1+B/iItgioRjyqoJjDAGBFEZjjnHtFQqHri2AfQrvN
	 lWhet40FQu/HYPGpIMMid+O/ZigCooOc+Dj1SOzNbRiKqBVmRpIw7Ag+dV/Wq83BTI
	 w9+5l9RomxxCw==
Subject:
 Re: [PATCH net 2/4] selftests/vsock: parametrize __test_loopback_two_netns()
From: netdev-bot+sashiko@kernel.org
To: mhal@rbox.co
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, mst@redhat.com, shuah@kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Wed, 16 Dec 2026 16:12:18 +0000
Message-ID: <179743753868.3136.16097254421691873001@kernel.org>
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>
References: <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] __test_loopback_two_netns() in
  tools/testing/selftests/vsock/vmtest.sh hardcodes `local -r…

--

selftests/vsock: parametrize __test_loopback_two_netns()

This commit renames the loopback helper to
__test_loopback_two_netns_sotype(). The helper now passes a caller-supplied
socket type to socat via socktype=. A new __test_loopback_two_netns()
wrapper calls the helper with SOCK_STREAM.

> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
> index 310dfc2a39ad5..b083cd5d24cc7 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh

[ ... ]

> @@ -1077,12 +1078,16 @@ __test_loopback_two_netns() {
>  	log_host "Launching socat in ns ${ns1}"
>  	outfile=$(mktemp)
>  
> -	ip netns exec "${ns1}" socat VSOCK-LISTEN:"${port}" STDOUT > "${outfile}" 2>/dev/null &
> +	ip netns exec "${ns1}" \
> +		socat VSOCK-LISTEN:"${port},socktype=${sotype}" STDOUT \
> +		> "${outfile}" 2>/dev/null &
>  	pid=$!
>  	host_wait_for_listener "${ns1}" "${port}" "vsock"
>  
>  	log_host "Launching socat in ns ${ns0}"
> -	echo TEST | ip netns exec "${ns0}" socat STDIN VSOCK-CONNECT:1:"${port}" 2>/dev/null
> +	echo TEST | ip netns exec "${ns0}" \
> +		socat STDIN VSOCK-CONNECT:1:"${port},socktype=${sotype}" \
> +		2>/dev/null
>  	terminate_pids "${pid}"

[ ... ]

> @@ -1095,6 +1100,16 @@ __test_loopback_two_netns() {
>  	return 1
>  }
>  
> +__test_loopback_two_netns() {
> +	local -r SOCK_STREAM=1

[Severity: Medium]
Is SOCK_STREAM=1 correct on every architecture this script can run on?

MIPS has its own socket type values in arch/mips/include/asm/socket.h:

enum sock_type {
	SOCK_DGRAM	= 1,
	SOCK_STREAM	= 2,
	...

socat passes socktype= straight through as the type argument to socket().
On a MIPS host, __test_loopback_two_netns_sotype() would therefore run
"socat VSOCK-LISTEN:12345,socktype=1" and get an AF_VSOCK SOCK_DGRAM
socket.

listen() fails on that socket. Because stderr goes to /dev/null, nothing
reports the failure. The connector gets the same wrong type, result is
never "TEST", and the helper returns 1.

Before this patch, socat used its own built-in SOCK_STREAM default, which
is correct on every architecture. The script also sets QEMU from uname -m,
so it looks like non-x86 hosts are meant to be supported.

On MIPS, this would make test_ns_diff_global_to_global_loopback_ok and
test_ns_same_local_loopback_ok fail. It would also let negative tests
such as test_ns_diff_global_to_local_loopback_local_fails,
test_ns_diff_local_to_global_loopback_fails and
test_ns_diff_local_to_local_loopback_fails pass without testing anything.

The hardcoded value is still there after "selftests/vsock: simplify
loopback tests" later in the series. In that commit the wrapper also uses
SOCK_SEQPACKET=5 and requires rc0 == rc1 == exp_rc. SOCK_SEQPACKET is also
5 on MIPS, so only the stream half breaks there. The *_ok tests would still
fail on MIPS (rc0=1, rc1=0). The *_fails tests would quietly stop covering
SOCK_STREAM.

Could the stream case leave out socktype= so socat uses its default? Or
could the value come from the platform instead, for example
python3 -c 'import socket; print(socket.SOCK_STREAM)'?

> +	local rc0
> +
> +	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
> +	rc0=$?
> +
> +	return "$rc0"
> +}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34%40rbox.co
