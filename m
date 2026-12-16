Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436791;
	b=eqVwMsNfe/Qnto65soS/3BE8rtfndmgAaUGFFJXtF3SJGG7+qim03hOynMNy2dkbM1Bl
	 bKFouTXTtQW9cE3VIpIuWpZk2SVKItEU1PmVCa56Iv5PRWU7dmtD4rQi6sFT5JRBpexaa
	 CbR9Mz8IYL9v9RFrk6FhO0DppEEDTxHxWXppTuxLjfVw5NZ4dJkVoz/oMioGVx5vep0uI
	 yM1td93gAkp+ZeDwCm/TdhhfklVzGPYg/dhkFdE2Exg8OG8M5XsaFRSiLeoauh9d8eLbQ
	 MNvhNeAGpWOVg/6T3GAyYvP1inSjFo3IAddZXvDM6ncskLuEhE5ml7QmGAvCAaoOjyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436791;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+kwbo88FwMq/3K+dUjcLeHjQF7JENq7NZjuB30aPeio=;
	b=HoKIZ86/Hu9Nr8047FK7b4ANycHhwF6UxRYqCo8lpgHSU4kUL2okYlWJgRtFcFNjTB26
	 g03F/s0aWgJUfyr8BcjshGx3/P9+OC8k9pFUUvTjcKV8wU0gEvET8aK9FzMoLIkpRXbSN
	 yYkdF+P6oDrMqUN9oa7LL06RwYfF8nGN/YZCmP0enYR+wYwAjvNme6p/vUrd1ksKkdfnR
	 zEUgJs0c+rndKEtkuIoQxryK2AZfo8kxLHUusBUFZj9QYyeTMldQ+6HRwxuFnTAq96kTQ
	 54FmakLHxRxhQX3c4MtQ1xLnBRM+Drr9m+z1U9DIbqH2DG8SHm+MPduruU7dQL8CrBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiXgoP7E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A48B4606A32F
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 15:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiXgoP7E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59F581F01567;
	Wed, 16 Dec 2026 15:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436791;
	bh=+kwbo88FwMq/3K+dUjcLeHjQF7JENq7NZjuB30aPeio=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SiXgoP7EawTbuRTmm2lZF20b2JY7YMm7STZeBKbO7fMtKxDmkVCMKXkNK2vJeLELJ
	 a5CiRhz0EHPgCGFOh85DQhWdZ3w/eNRVnrIUwueJWvOlMqDqfYpp5qqTBJ/obpmVVI
	 mocivHgpkVbxlHiZb3nCpKnF9ZGW/UaZfpDbdmwPZUYN56Idh/6Rks850PWI/JKoMJ
	 HyXE4ok6UJXqHOpIYdhkqtRCvU28wi2ulyzX2D75uWG4gStvz1sj3AnShxuNfcmc44
	 MJ/N8oxRJGx9MoSkU6y6dq9dr3hDaZA1UT+ls/rqKzw92Y7W2rzHB44opjXrbuE+h5
	 g8ChyG0Mh7rUg==
Message-ID: <sashiko-outbox-273390@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 4/4] selftests/vsock: extend loopback tests with
 SEQPACKET
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Luczaj" <mhal@rbox.co>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>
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
Date: Wed, 16 Dec 2026 15:59:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/vsock: port 12345 teardown race in
  __test_loopback_two_netns()
- [Low] selftests/vsock: hardcoded SOCK_STREAM=3D1 breaks MIPS ABI in
  vmtest.sh
--

commit 2e09eeddb432e6ebb265ca69e9b06703a3f2bc66
Author: Michal Luczaj <mhal@rbox.co>

selftests/vsock: extend loopback tests with SEQPACKET

This commit extends __test_loopback_two_netns() in vmtest.sh to test
SOCK_SEQPACKET in addition to SOCK_STREAM.

> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/self=
tests/vsock/vmtest.sh
> index c20fe07065d9c..8521a0b6adb02 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh
> @@ -1102,16 +1102,19 @@ __test_loopback_two_netns_sotype() {
> =20
>  __test_loopback_two_netns() {
>  	local -r SOCK_STREAM=3D1
> +	local -r SOCK_SEQPACKET=3D5

[Severity: Low]
Does hardcoding SOCK_STREAM=3D1 break these loopback tests on MIPS hosts?

MIPS defines SOCK_DGRAM=3D1 and SOCK_STREAM=3D2 in
arch/mips/include/asm/socket.h, so socktype=3D1 creates a SOCK_DGRAM
socket whose listen() fails with -EOPNOTSUPP.  This stalls the wait for
180 seconds, fails expected-pass tests, and falsely passes fail tests.

Omitting the socktype option for SOCK_STREAM (socat's default) or
querying the host constant would avoid the MIPS mismatch.

>  	local exp_rc=3D$1
> -	local rc0
> +	local rc0 rc1
> =20
>  	init_namespaces
>  	shift
> =20
>  	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
>  	rc0=3D$?
> +	__test_loopback_two_netns_sotype "$@" "$SOCK_SEQPACKET"
> +	rc1=3D$?

[Severity: Medium]
Can the back-to-back SOCK_SEQPACKET invocation race with teardown of the
SOCK_STREAM listener on port 12345?

__test_loopback_two_netns_sotype() hardcodes port 12345 and returns
right after terminate_pids(), which sends SIGTERM without waiting for
socat to exit.  On expected-fail tests the first listener never accepts
a connection, so it is still bound when the second call starts.

Because SOCK_STREAM and SOCK_SEQPACKET share vsock_bind_table in
__vsock_bind_connectible(), the second bind fails silently with
-EADDRINUSE while wait_for_listener() only checks ss for ":12345 "
without filtering by socket type:

vmtest.sh                             socat (SOCK_STREAM)
terminate_pids() -> kill -SIGTERM
                                      still bound on port 12345
start SEQPACKET listener on 12345
  bind() -> -EADDRINUSE (exits)
host_wait_for_listener()
  ss matches ":12345 "                <-- stale STREAM match
SEQPACKET client connects
  reset on type mismatch (rc1=3D1)
                                      exits and closes socket

This produces spurious KSFT_FAIL results on expected-pass tests and
silent false KSFT_PASS results on expected-fail tests without testing a
live SOCK_SEQPACKET listener.  If the first listener exits before ss
runs, wait_for_listener() stalls for 180 seconds before falling through.

Waiting for the terminated listener PID to exit before returning from
__test_loopback_two_netns_sotype() (or using distinct ports per socket
type) would eliminate the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-vsock-ns-l=
oopback-seqpack-v1-0-c9a98e4aeb34@rbox.co?part=3D4
