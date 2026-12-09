Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779184;
	b=5F/cWlJLw8rF1daKxuGPJhd/X+ShiJl5joQKIMWKp6yPsyvYPyH3wpYDKJ7jcUnOf5ev
	 o4rDEkcYlU0IS86O0dLThkWdeKamAyyfjE06dZz26AiY3yBlT+Oko7u756MQqED3BMs7V
	 kiBWMJkrVPMdbMjdsrPd+rp8i36RyBlifBH7SYNCKKg6ez4OWbqc1d2+qioTT9WYomplh
	 +UkNshe23QSzx3GN07vkseAn1aXv/zVhI37700hiSlgGUE4cd/4N1KXj4ir6NXcAodWKt
	 X21bnR8ANbsTbQV3RjZ3VC0VGfuMw9erlq5/tjQoxMYUK+AoVDHHpWsT4nJDm+/G/rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jc7G7tjjBz6ejViHZtSm0e2bOH1ytlyBKi4QrwSy3MM=;
	b=tAs8nnSbaggY5ALNcb3yg4mqGcGKa1SiIo5gsOq917tFj56L8NVsJ52MWVcX7KsDCQL6
	 5Vy170ZbR6Al0pQVduJNuxQRTdLoA9dPVJEwufZvTBKg/xb2SMophttHNKKN6Yazykglk
	 w4AtnHCFlgDK8uWew9LRHvKO9LPu2ZikFCgyvCNu+SN2y4KF+FepAXOvB2BYGQey15/hB
	 o7CiiwJniwra3bKcqa818KkCR1rGkj43TwF3Z/HLVdrVT6SaSmR/8JIxROhWgKFM9AKjM
	 uZqeNMjiMeMA6+5WOoCvotuUf8a4GrKzi2Zio28jIzmI4yEIbXQ3TBp6/DZP2QRSonA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcG6TUxt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70243606A31D
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 01:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcG6TUxt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2881F1F0092B;
	Wed,  9 Dec 2026 01:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779184;
	bh=Jc7G7tjjBz6ejViHZtSm0e2bOH1ytlyBKi4QrwSy3MM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IcG6TUxt5E+xSeb19kprykUnllRDhfic/4UHunjY5BOZoQRMLWQOPWzDA7BZrdA6L
	 Sgl1U4Rv7dPcdeagrfK8s8U5Y57hJAMiF0Zap8QEIR7YnArcLBsTCtZYBkbwA6MJ3Z
	 kxt4+CcLQSIeN+KZ5YqBb5d57v08KQMeNWOpzYNMkwINaIaZNBLNxJ4Kd9sHvgdL1R
	 akY2pk3360il9+zzJLRKRegFB7cPq32uqFi3OAw8BO39gdN19+b6BEAuyE1IGPNUtQ
	 Q4vb2nxsQeB2VB8sTd+PDb6Wx92NqZBcrZM49ORy2gaiiisIEJwS8MnfDZ/20x/PNS
	 0/Ukv5LpWlhgg==
Message-ID: <sashiko-outbox-257785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 3/3] selftests/vsock: use virtme-ng's ssh
 client on virtme-ng >= 1.41
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bobby Eshleman" <bobbyeshleman@meta.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-vsock-vmtest-vng-v1-3-8eea9c753c97@meta.com>
References: <20261207-vsock-vmtest-vng-v1-0-8eea9c753c97@meta.com>
 <20261207-vsock-vmtest-vng-v1-3-8eea9c753c97@meta.com>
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
Date: Wed, 09 Dec 2026 01:19:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/vsock: vm_ssh() omits --user root for vng
  --ssh-client
--

commit 6ae1ec5ea042a72246ceac3a727c2c92d7e8c9d8
Author: Bobby Eshleman <bobbyeshleman@meta.com>

selftests/vsock: use virtme-ng's ssh client on virtme-ng >=3D 1.41

This commit switches vm_ssh() to use "vng --ssh-client" on virtme-ng >=3D 1=
.41,
skips generating a separate SSH key in setup_home(), and updates
vm_wait_for_listener() to pass its script as an argument instead of on stdi=
n.

> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/self=
tests/vsock/vmtest.sh
> index ecc1206608615..e92a5a81539ae 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh
> @@ -255,6 +255,22 @@ vm_ssh() {
> =20
>  	shift
> =20
> +	if use_vng_ssh; then
> +		# ssh(1) consumes "--", but --remote-cmd would pass it to the
> +		# shell, so drop it.  --cwd overrides the implied --pwd.
> +		if [[ "${1}" =3D=3D "--" ]]; then
> +			shift
> +		fi
> +
> +		HOME=3D"${TEST_HOME}" ${ns_exec} vng \
> +			--ssh-client "${SSH_HOST_PORT}" \
> +			--ssh-tcp \
> +			--cwd /root \
> +			--remote-cmd "$*"
> +
> +		return $?
> +	fi

[Severity: Medium]
Should this vng --ssh-client invocation also pass --user root?

vm_start() launches vng --run with --user root, configuring the guest SSH
server for root, while vng --ssh-client defaults to the invoking host user.
When a non-root user runs vmtest.sh on virtme-ng >=3D 1.41 (such as
vm_loopback), SSH authentication in vm_wait_for_ssh() fails and times out.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-vsock-vmte=
st-vng-v1-0-8eea9c753c97@meta.com?part=3D3
