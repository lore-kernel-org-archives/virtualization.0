Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451974;
	b=f188xJ87hEDzDGOHZ27lTRb/Ga3soMgkyD8q6k8b/DvnfyXb93fp2a8l/5shFUSo0MB4
	 ILM41kV9L8RB/oqpC7U9C3N1AZEC9wTBVj6MEFNfZLAs8/HC09MyY2BZ+jn4W9uTjc9cm
	 KWEuvc6y4+yg0XBMLhO/96GbSqFX2B84sgvyjcLhnn8a6ge2osJDukb8gFHEsn6r7KqSV
	 UuFJjVbwdozkXbHyebgruL21qKDHPbm5dEMoBAyzq7gzMmPnRaO8aB94bQXKoC7SV+OB3
	 Fd029LLl0e4fULkrSh96ihWxC1H4+8gJeyZGYnUou3wk+NsTFcQNfN2k1rYpa/0FbIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451974;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QBCLDFp80RoYmA/va4/+ldI2I5dlr3WkcspMrqKfgJE=;
	b=woAZl542cfSvEwMM5Qo/I0SFuncDS1Bxo5J9WkRl0pLxWGIEIlgFORme9KSQS2EwhZdf
	 AWjrEstIFz2F94p2yZYDEpSH5w9fZKLs4QQlPEl0VfY9pgvPABdqnmrgS/zcarJTabH5e
	 yPxGiFBExPelm4/mlLC+emdI9DMI3N7I+mx1oMiW0be82UaO14Tciom/Lx0IJrFUvpT1A
	 PALborsKQFIVztzaonRrV6bl55hIEEiEUvIEsz+MZJ6fXP1I/5w4RMGS+swECBqPW3xM9
	 K/xSSbKH6ZSq9qEB1mzggB0oqv6HEwhz4Yw1uR5DWuWPuWv2vlR45LNkCwVlxiLSEXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5RpA8ND;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0616E606A33A
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 20:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5RpA8ND
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62EFC1F00936;
	Wed, 16 Dec 2026 20:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451973;
	bh=QBCLDFp80RoYmA/va4/+ldI2I5dlr3WkcspMrqKfgJE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T5RpA8NDz2cbH+dJ+sfntGWC68PUyvvSLAbkpaKWDlHKUcUGF72w6UuEc88o4Fqkm
	 G88t5RN11o1KDLjl3CmpI5qbXZ8R7eafwEwQ11G3Y83aRUZWXgfVehQY4/WHpKC4rn
	 aRBOLSJpVndMTXda57YWjgiuhE9cmXVxyLxSv9ZqGLLic/AUZngHr9a3NN51UdjDQ3
	 FT94HROwFk/bA7QWCxXiDe9dRJQmWcnIXdF3eKFTtAVCz5QNx8Tjb9X6sRwGolnxoT
	 cgXr3iQxa1diVBzIQjvdZB4+XgckVl4SW37yCABf5LUxxxcdaWyb831V5j2t1GlSHN
	 xZjOvzzUWtTvA==
Message-ID: <sashiko-outbox-273804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 0/3] vsock: fix receive queue counts above
 INT_MAX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryosuke Iwahashi" <ryosuke@ikotaslabs.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
References: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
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
Date: Wed, 16 Dec 2026 20:12:52 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("vsock/test: add test for SOCK_STREAM queues over INT..."): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215201143.1215=
653-1-ryosuke@ikotaslabs.com
