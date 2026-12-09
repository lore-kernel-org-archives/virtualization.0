Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779183;
	b=eV8IaJlqsIQd/pQW6g7p3RXhRGM+4AqRQ1cmj8pNfqBIRhW1IGX5ZsZlfiAwD6fjPmMe
	 sKC33q5m3KhK7XFb4cZFxCmzRCSyVQCLlYBqGLiie6prgWPtp0XKSeIQNAn+4YEPWtVPi
	 rytXzXC+i0dZtipuQ/0XMLIODH+5CcXuiLFYIAc9d/vm8nipHJFFTdy6fwhhuF8Djo6pf
	 qBBgI1Py2BF8Uq6X1TfvFWC7Y98JElvKSqlNc1VAYq1uzhO1W41TarJZin5/a7VpeTiND
	 yRm+0TlUUku6CKwp2LkbNF9FwyOq+aJLEOAA8OCi+AcKtTFBt4Jp3VX4VUSqG8B3HCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZAH4mNAkEaKEme6ySC6jcNmef1jIfF2YBL3MiLZmbcw=;
	b=M7i/7cpY305M+/gG5rNkozpQC9Mr6uSKRN6Lgh74aE/LnCXM6AzGUa0cmVhLpWZ95UX5
	 orj99yTfosOMcWIs9DuCm/TxLhWxdvkQ/tryQVGfmuqfv/ZQlqiMWI6zchpTqfM5S2Cvq
	 aPEXfDN6vNlxAa85MGswag0RZtJYm6xjn2W78Rbcg3d+NNwDzXoh34PfTFrRjnQI6k4Lf
	 iIBUJgbm9SkejRwKKBRWXxiUTo3KbUv5G95Qz001TZCyFNJTBXoR1l6IVZrY4PEvv89fp
	 A0GRNAzxfTD1KbogPB4mFPgGOksgVMmVVHOlZENDKP/ZQUDlbXKD0n95FX/L0kaaiRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJd0O4RA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA2C606A31D
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 01:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJd0O4RA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850461F0092B;
	Wed,  9 Dec 2026 01:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779183;
	bh=ZAH4mNAkEaKEme6ySC6jcNmef1jIfF2YBL3MiLZmbcw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GJd0O4RAAmGjzJKONNV05P+GBekRNdPszjjvOxyaD7zM+LRMh8pCHRqofanRELg3a
	 bxibs3MarjejJGfRFJ1nFXrfEpwlstytHzdeMylGn2PtL5iFwakzWpFnuxpCq9vCxR
	 vu2YBe1bC6DRMnC1nYQhFQSmeAgoVunF81+lgmOiMLk0mciJGp2wl2sTrWhT3nwpmN
	 pFU5thaCd6LJ6qaDqISz5HgzYUJlq58ETPGmr6DiHYxhulnFUYOBpJaqtWBsbF0CcY
	 gRJPBB14F7qyiGvSmwPpSTDhGzojhHlahM555dXRmGOVDOov/I3vkMmbT/QJYvrqYZ
	 UbvLXz4mCrlvQ==
Message-ID: <sashiko-outbox-257784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 2/3] selftests/vsock: use virtme-ng's ssh
 server on virtme-ng >= 1.41
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bobby Eshleman" <bobbyeshleman@meta.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-vsock-vmtest-vng-v1-2-8eea9c753c97@meta.com>
References: <20261207-vsock-vmtest-vng-v1-0-8eea9c753c97@meta.com>
 <20261207-vsock-vmtest-vng-v1-2-8eea9c753c97@meta.com>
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
- [Medium] selftests/vsock: overriding HOME in vm_start() breaks
  user-installed vng
--

commit e78f93151921c4c72e8907d190c9a4259996c128
Author: Bobby Eshleman <bobbyeshleman@meta.com>

selftests/vsock: use virtme-ng's ssh server on virtme-ng >=3D 1.41

This commit switches vmtest.sh to use virtme-ng's built-in "--ssh --ssh-tcp"
support on virtme-ng 1.41 and later, placing the vsock_test control port on
a separate slirp network and overriding HOME to TEST_HOME when launching
vng.

> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/self=
tests/vsock/vmtest.sh
> index 46232c883f439..ecc1206608615 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh

[ ... ]

> @@ -476,9 +486,27 @@ vm_start() {
>  		logfile=3D/dev/stdout
>  	fi
> =20
> +	if use_vng_ssh; then
> +		# Let virtme-ng set up ssh and its 10.0.2.0/24 netdev, and give
> +		# the vsock_test control port a separate slirp network.
> +		vng_home=3D"${TEST_HOME}"
> +		vng_opts=3D(--network user --ssh "${SSH_HOST_PORT}" --ssh-tcp
> +			  --rwdir=3D"${TEST_HOME}")

[ ... ]

> -	${ns_exec} vng \
> +	HOME=3D"${vng_home}" ${ns_exec} vng \
>  		--run \

[Severity: Medium]
Can overriding HOME to TEST_HOME break vng when virtme-ng is installed via
pip install --user?

When PYTHONUSERBASE is unset, Python derives its user site-packages path
from HOME (~/.local).  Pointing HOME at the temporary TEST_HOME directory
drops ~/.local/lib/pythonX.Y/site-packages from sys.path, so vng fails to
import virtme_ng and vm_start() times out waiting for the QEMU pidfile.

Passing PYTHONUSERBASE=3D"${PYTHONUSERBASE:-${HOME}/.local}" alongside the
HOME override would keep user-installed virtme-ng working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-vsock-vmte=
st-vng-v1-0-8eea9c753c97@meta.com?part=3D2
