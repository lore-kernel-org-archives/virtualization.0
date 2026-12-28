Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453987;
	b=Z0eJABiU6O4OsT1ptxaZecp4K+5XfysbC5vhwBKMgZxM3I0cmN/2djUaKcqoJ/fe8etp
	 lzS6JeCXfsynm19XjbDOJBHI8uKcnTDXv5V9XEjK9ih/JfpUCuLp/PLcwXwbm7YYR6G9H
	 7T0aDKJVIv/R2wOR4AlEOsGmhfJO0+3Q7zLedpfxFvshORTIXYneUlGkl4rvKnnlk9ogH
	 t3gbhM5f7ZxsOegldPAM+MuALnWaJ4cwEDz1aWattVcDHeqNVbnmNH2yoMGs2hJaiiIVz
	 5zBPXEh6Vaki5TVWsMbU1n+wHDi8AE2bcwIEAjrst2CZ7lrrwEfNe7M043+rOahEAKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J3Pm3YfB++Ig9waT0n8u/RCtDI2pnE7gvcamz50yFIg=;
	b=eeuz3M7qsXLUHPkHbgpPCw0K+dxVSXjnr80NQzKBZ3RZew3rj9KUWgarTB00zSATXd0F
	 ry8D0Atenz1FbtZpAMwJ9JGdaSHrQI7wPpodcS/4IokF/Rbm+WGe3gqaRt4HvAs8HsOQd
	 IeSe9/cu3hjlFxJ5rXG2gdQ4ZvVwdn/2aLF3gZSFTVrFjhtTa70FVTSOwtdFwVqWEYXiB
	 H3Upq7LybVaPyB3bbhhftEPf+AKBKBnehyUpS4GsoYNnLJzWwW0aJk20I8iElCbjstEFV
	 PE/xxPsfxD/rtng6Xhc9HfkXNbVANiAlKbIoHM9NR51MV51/CV5/v01p+Ui+r9M+3AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B0RrvX/u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9609606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 10:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0RrvX/u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F1761F000D9;
	Mon, 28 Dec 2026 10:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798453987;
	bh=J3Pm3YfB++Ig9waT0n8u/RCtDI2pnE7gvcamz50yFIg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B0RrvX/u+l3A5QNxeLNo9m7zHXGKMiXOKHTrt7YWZwsmDyKorXWnQc5+Bju4CrHyR
	 O550ug2MzswuzLMUQXyRqxX1EbajEFq1aoHuF+FI5U5CjkBiW4mTtXND2RcMTDgnGV
	 JNouN2eX2UpGelOmjY/PvnDJXLlmBXfI6PBYpuP21ab4pSGNRAHsYQfigtBedUbau0
	 KxS8uVVQtNGV5J1mLM9tfLZMYmVOBq986r7QNX4r2pJuZNO8beUhLK81lcLyf6rNRK
	 M+E3NX7ongJ2NkQjeyq8BXrxP8MaKowCvrk6pSN7QjRphRI444RmkPqYbyGQQibszo
	 owk00GqKBbC3A==
Message-ID: <sashiko-outbox-290231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tools/virtio: Fix the ptr_ring benchmark build
Reply-To: sashiko-reviews@lists.linux.dev
To: zengwenzheng <zengwenzheng@ncti-gba.cn>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261228102705.1685920-1-zengwenzheng@ncti-gba.cn>
References: <20261228102705.1685920-1-zengwenzheng@ncti-gba.cn>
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
Date: Mon, 28 Dec 2026 10:33:07 +0000

> The ptr_ring benchmark includes the kernel ptr_ring.h directly and
> provides its own userspace allocation helpers. The header now uses
> kmalloc_array_noprof(), kvmalloc_array_noprof(), alloc_hooks() and
> data_race(), which are missing from the benchmark. This breaks the
> ptr_ring target and the default ringtest build.
>=20
> Map both array helpers to the existing userspace kmalloc_array() and
> evaluate the wrapped expressions directly, since the benchmark does
> not use kernel allocation profiling or KCSAN.
>=20
> Built all six ringtest binaries with -Werror and ran ptr_ring for
> 100000 cycles each with ring sizes of 8, 64, 256 and 1024.
>=20
> OpenAI Codex reproduced the failure, wrote the fix and commit message,
> and ran the build and runtime tests.
>=20
> Fixes: 2c321f3f70bc ("mm: change inlined allocation helpers to account at=
 the call site")
> Fixes: d748047af135 ("ptr_ring: disable KCSAN warnings")
> Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228102705.1685=
920-1-zengwenzheng@ncti-gba.cn?part=3D1
