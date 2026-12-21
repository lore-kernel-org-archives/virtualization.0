Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895076;
	b=ACrRrWpNYhqAPoFoUhZCts6kiAqbfR0b14qDHULWnpBDc3Y61Ek0+LoJzmeDCh2/Hnzh
	 Lccy1TCyk42IfBm3+Zy3NxtbSQI5E2VfOeKjLJgOJU0QKvW4CeiQWtrrtUh7Tf2wNW4ww
	 kAYLrBq/zFb09JYFIUDh03/XuRXs8kERBtb12iZFDhUCCpFy+MHaxnstaUapXq7Q/LdEJ
	 l7Kt4TO+4GJXEugPWBLXHm1DZh5o3Gh3jXE1NkbWwTTamOHp7u7HVhlTV+Ti7YVSabjNZ
	 IaMJh2BXybfillZrIuXFitRhzWWufAqTzEqhD4COstYEdgV7KbK1OUGeulB5yBvpZPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895076;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mmbWtQNGpgYQX7GnE170quceMbRuvsyQYRWqrVEFJz0=;
	b=3I+BN4HtdbV3zeZUr5we2LaMH/FBopwi2oEVcySfyxoAwe+rnFdBfWTwcwJxPt/CJuuh
	 NvCmmzkJ4zaXRs71s0hH+RAPGFRc6TF1hHGeQwv6s/WSSgKTlwcTzsotJ8d0zfF6nap6Q
	 /9DVe0aMieDfpHmHotZzUk9z2A97TcxpOdnHAtehT0y89OXQ/dyXvhAA6tRBc3eRbdIBR
	 oSSbsrGQZlFuSLbyaeiWgU+9aIcNRNL0xoLqQhveSnvl66y4Z4fWRIjAm/x0XQVFPBvPp
	 e0wxUsKFmiMmKyEP9v4lRnBUjfivygCF7izvbpFxQjdRMjDkKPmOVGI0bqS1X+1sBmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0JjQb9O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60DF606A6A6
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 23:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0JjQb9O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DCAD1F000D9;
	Mon, 21 Dec 2026 23:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895076;
	bh=mmbWtQNGpgYQX7GnE170quceMbRuvsyQYRWqrVEFJz0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W0JjQb9OvauCIoIa3o0hmgTFo75AsNBPgWAlN0HM2w9cLqQBL7EZgCFIJcV5zSlch
	 9cU6+/IrgjtvtikSD2DJcnxUuafeGgRnjgmB38hXkzs9SHhJujB6bDfXfhsB0EcNBd
	 lHtmqGZVEGpG6NdedCyudjyImloirG2bwCQEwDR2rThqG6sYGKwbTL16DxxmCAv5ne
	 8kOZ6hj92ExIxFr1gUIL0AthbqydD1rUSd6JEpm0usJViQhlWjx03eVoPiksHkGKGv
	 ZwgghWGIxK+iMyvOlZyPUZU+DlbXcyqFOqYs2ca8fVQUcxMtyGJ10fHXddoDWhsPxm
	 cg0JDfnwanq3A==
Message-ID: <sashiko-outbox-283476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
Reply-To: sashiko-reviews@lists.linux.dev
To: "Danilo Krummrich" <dakr@kernel.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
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
Date: Mon, 21 Dec 2026 23:17:56 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1, 2, and 6-9: no issues found.
- Patch 3 ("nvdimm: ramdax: Allow untainted use of driver_override"): 1
  potential issue (1 Medium)
- Patch 4 ("gpio: aggregator: Allow untainted use of driver_over..."): 2
  potential issues (1 High, 1 Medium)
- Patch 5 ("bus: simple-pm-bus: Allow untainted use of driver_ov..."): 3
  potential issues (2 High, 1 Medium)
- Patch 10 ("spi: Fix driver matching for devices created via new..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 3-5 and
10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220231616.2142=
382-1-dakr@kernel.org
