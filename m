Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303946;
	b=M8ZH3g5BF0wNIj0mkT7PKKkYt3/m9+x5Cn7p7gcrVcb2mfdWJ5goYU2kgjimW5nGBaSA
	 1qgZbAPPZqjD2fimg2xUfcRgwJCurTStauoLvsMgjrnpu+HGAOqCOrqcloATqryA3rah2
	 7NRtGs29N7mqzWgmImgHWfXsfXyCiobgTkwNntUefrHRHLGDKYfc66gJSPFn9DNpZ50jh
	 ZnpykA6Joysy7M3J59lXhacTNvedCKF6Us25Bq6Kuk3Dav3z9bLbYSwNXpJFnbZR9ISuC
	 uGnLoh/AsfXL77aP78zZzveMRNFtC9MvILJD6orfe1EGdH2NTkziH4H9ZcbSLO5PGnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303946;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xIuaGINeqdSe4T4SLSgPvO5dNMG0Yi4T6+KVolAeZEk=;
	b=A4gvQ8kJS0+BaLm0Hzo+dI5PcgbD1ZYBQBU8NRTD4GQNoKyXYTiWfKFxkRm4SVafaZvH
	 fFTX05a0JkxltfdbgX7ZNGYTNtrZTVrmmf1A5SfEYlMfCgeetTfiW5B8J6Lf+ex4SX2nQ
	 5rqnNCTgmF/zHSPuvR8PW+zI/JLeXPqyYwCl8xhTXr+nwUuWYE09/OJYmEf4fNNiV2R+f
	 5f4S/JuuuIzEtxirIbIxcYr3zk8mIsJwur1SoUXiUhmGICYIWyWiA15/UMqtpLkCFALe2
	 7AI7Zk4qnEUtcOzrI1PHt8EgvHFLloqXIJJ+TagmBsNAZZ7mDTDvq/qMwnU+g7E7qlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDPccLs9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65018606A337
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 03:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDPccLs9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CC991F01569;
	Tue, 15 Dec 2026 03:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303946;
	bh=xIuaGINeqdSe4T4SLSgPvO5dNMG0Yi4T6+KVolAeZEk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KDPccLs9hrbvomS6rpJMWNoQfpz6GLBxQmhu2LPWTfqngOXorLTuz3RdEWwNrcs/u
	 hlDutG9K2iJpP8rv7qIf37ki4YiuMJEiseWJSkv3tW9TOzBkkROQ8ZgsH/Ha30kVv1
	 CuPZe/BbH4vF1gBxWvlzmoQEqvPTomfebq/Kqm8oHCMmMuyKi1zILRJFbzZQYZ2bTy
	 QPh97nw8K+PCDdvuZt9l+/id6AuGyaVfKD9zCOwCTM8SbVBBW1MplHCPzMJhkjGUYy
	 bHol21W4UuCXWUjXXNNMA6A4a0I/KhVLRmL16LVFQHEkX3WQf4GozU8Mcod/6Rx2Jt
	 CgGa3ku0uXLTA==
Message-ID: <sashiko-outbox-269892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] virtio-pmem & device-dax: host-backed range discard
 via fallocate() / MADV_REMOVE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sourav Panda" <souravpanda@google.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
References: <20261214030448.2826328-1-souravpanda@google.com>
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
Date: Tue, 15 Dec 2026 03:05:45 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1, 3, and 7: no issues found.
- Patch 2 ("libnvdimm: add a discard operation to nd_region"): 1
  potential issue (1 Medium)
- Patch 4 ("virtio_pmem: add VIRTIO_PMEM_F_DISCARD"): 1 potential issue
  (1 Low)
- Patch 5 ("vfs: allow fallocate() on character devices"): 1 potential
  issue (1 Medium)
- Patch 6 ("dax/device: add fallocate() discard support"): 2 potential
  issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 2 and
4-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030448.2826=
328-1-souravpanda@google.com
