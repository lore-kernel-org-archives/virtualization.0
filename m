Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436791;
	b=3raMoFdp/rxAdDT18da7bfnVofr3n6TQeFnyWSiopr3B5kzoPlmKRtuipTxewzqtGoxy
	 8d/J2ZI5oNUtKPCItbyECjRfXfNcwRH36AWp13EOvoK9N8cKgpisnXyvdQAUCOU8H5tJA
	 1u/3R9BACNYYzbthA7+EmULk3q9jezegWWWZMgZP3Vkx6eEFMh9D5MhCrpUviZwxw0p47
	 iJ/VZ9u3lFIdSOsNxtjRVFzjkpb0N7nxDM2YczsyH0TIRGHP6U2lRFVlBwup9MhFmDd4U
	 HrhHBrrByFuv4iWUbWNs80QUh/ler5VJRLg33VTBAgugdgsVVYqfgYJAJRBb92gFzJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436791;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4WKBftlP82DpcoNiN01S3+R3/nKSlHOaeJ6Wcu5Rk/0=;
	b=M1yGg6HAWYUqgr3U9Dw0I7PZJjrPobES7h7h1Z/mLv22Wkpzg+Svw50NXcX118rJ8iLY
	 0stKUkpwj+NAQ7EBXzMMmJgqfDokZtea5scFrcQXvLLm+sVnSkIQEUGLV4lssSKhY9bXa
	 8b9MWY7JwUjaog7jsaOHOigLeuNTw9szmkAYhZMCjvnvMbEfGSn4x25A1sgd6DDw+6UMo
	 XdHehYKo/Wc0WXwP2mWd3Ly3VstKgaFhiHFY+D27OlqZnAT7DTAYMCcQl+gDK+ZYrbkjo
	 /7qX1nj/IQrZOBXtkwbcdli97kw0PnC3DJBMaSTz6E+zr/VbOfhQQEgjQlyLXLyGglg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J/lVjdms";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B35F606A322
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 15:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/lVjdms
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2570D1F01572;
	Wed, 16 Dec 2026 15:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436790;
	bh=4WKBftlP82DpcoNiN01S3+R3/nKSlHOaeJ6Wcu5Rk/0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J/lVjdmsGL7hufoCFRX+0pMEy3hM0yiGnGctkekgiy9TiIC9XzxCvCSE/Vz/x4Zaq
	 v/MMH7cMzIGlwa44XmNh3Vhpmcqc0d4shE8AvYxKML2PpCIuK2ZEnwUuOXdTkfzHD4
	 omyJaLmzimSHDfuHjrPj8F6D7xEWwPe2+IqdYHCF78/z78M2GfJi31EGGoUJIYhzqC
	 SDFsorZOvQf2VBNaFqPDC8shvUGFTPuyHsyKlGiMP3BRffznxf7lCY//Rwpt+1xw4i
	 +mf0q9RgjWWek9Qs8j/X+JstW0lU2y9JgGqpWmLhu1soRy89WLI1rFdbLn/UQ8ffap
	 j8j3gKgOq5T9w==
Message-ID: <sashiko-outbox-273388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 2/4] selftests/vsock: parametrize
 __test_loopback_two_netns()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Luczaj" <mhal@rbox.co>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>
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
Date: Wed, 16 Dec 2026 15:59:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/vsock: hardcoded SOCK_STREAM=3D1 breaks loopback
  tests on MIPS
--

commit bbc732670a0680e002ede4163fb812ca9cdcc915
Author: Michal Luczaj <mhal@rbox.co>

selftests/vsock: parametrize __test_loopback_two_netns()

This commit extracts __test_loopback_two_netns_sotype() to pass an explicit
socktype=3D option to socat, and keeps __test_loopback_two_netns() as a wra=
pper
passing SOCK_STREAM=3D1.

> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/self=
tests/vsock/vmtest.sh
> index 310dfc2a39ad5..b083cd5d24cc7 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh

[ ... ]

> @@ -1077,12 +1078,16 @@ __test_loopback_two_netns() {
>  	log_host "Launching socat in ns ${ns1}"
>  	outfile=3D$(mktemp)
> =20
> -	ip netns exec "${ns1}" socat VSOCK-LISTEN:"${port}" STDOUT > "${outfile=
}" 2>/dev/null &
> +	ip netns exec "${ns1}" \
> +		socat VSOCK-LISTEN:"${port},socktype=3D${sotype}" STDOUT \
> +		> "${outfile}" 2>/dev/null &
>  	pid=3D$!
>  	host_wait_for_listener "${ns1}" "${port}" "vsock"
> =20
>  	log_host "Launching socat in ns ${ns0}"
> -	echo TEST | ip netns exec "${ns0}" socat STDIN VSOCK-CONNECT:1:"${port}=
" 2>/dev/null
> +	echo TEST | ip netns exec "${ns0}" \
> +		socat STDIN VSOCK-CONNECT:1:"${port},socktype=3D${sotype}" \
> +		2>/dev/null
>  	terminate_pids "${pid}"
> =20
>  	result=3D$(cat "${outfile}")
> @@ -1095,6 +1100,16 @@ __test_loopback_two_netns() {
>  	return 1
>  }
> =20
> +__test_loopback_two_netns() {
> +	local -r SOCK_STREAM=3D1
> +	local rc0
> +
> +	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
> +	rc0=3D$?
> +
> +	return "$rc0"
> +}

[Severity: Medium]
Does hardcoding SOCK_STREAM=3D1 break these loopback tests on MIPS?

In arch/mips/include/asm/socket.h, SOCK_DGRAM is 1 and SOCK_STREAM is 2.
Passing socktype=3D1 to socat on MIPS requests a SOCK_DGRAM vsock socket, w=
hich
fails immediately in vsock_create() because vsock_loopback has no DGRAM
transport.

With the listener exiting right away, host_wait_for_listener() stalls for 1=
80
seconds.  The positive loopback tests then fail, while negative isolation
tests such as test_ns_diff_global_to_local_loopback_local_fails() silently
report KSFT_PASS without ever starting a listener.

Omitting socktype=3D for the default SOCK_STREAM case, or resolving the num=
eric
value for the host architecture, would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-vsock-ns-l=
oopback-seqpack-v1-0-c9a98e4aeb34@rbox.co?part=3D2
