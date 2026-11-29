Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795939130;
	b=NFBvqQhkBLEguKUrenQ8S1LOgvw8HQO/qLYzPnZoO8Jpe9PCIJBoCqH18Q/TiBfIelHF
	 rcqkjIZ+HvDZahmGjkGYZL7OhJoKVs/lG9B9OW9bRx7I2pnQdTHOymQPGvvlB/3NtgJAF
	 TZmp+v0Int2uK5PLxi+DaAxVAZXgijJGklh5DA9pq4tL2MI8LaB7aFf7gfeuCqF7e/B6w
	 3jFTPuhHe5acGBrsW7KlyWuBJS1gkQwxexDXTorK/jHm37G5r1JNHEF1vUJ67/Felht5s
	 7wUoUt20gR1+8Zz7yA4kQjMqIKw+13rgDwUZUcgJIflTy5veA+8HdGIk8sYq01s5Vzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795939130;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EIDF5MZO0ZxGPnXEgaBIt6hd7IP0iRyBOSPbGr+3dLE=;
	b=d5hRMnPpX0L8DkA5PYGOh2b+hkEcbJDhFxaWqSC5SiW2pxaKORt6lKVKgG9Bk046LX2m
	 iUi4wViPJduElACfORMY5nMCfokUHfWQa1qXMLEYbYamn7eHDskkW76kRKtXe9vU6y8BF
	 +MyYVIEBWURJF6s/MSIjQmr84brKnS/llVOjk1liR/YOQqxmxUir8EnRrIPz1hmmwtxqw
	 wb+NMXbSJg/RmyP6kROGT6NFjwQdJ2rkw7HsaVAreOiGOpPfsdDsPu/6Ygr52gNgN5Fpk
	 hYLvJYKW6Lzi9L6kHp1/NpTkkfUYmjirjse2eOYJxylS4YXfr1ZdebBj2x8I0Kp3XVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8kZdkaK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E907E606A32D
	for <virtualization@lists.linux.dev>; Sun, 29 Nov 2026 07:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8kZdkaK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 748BF1F00897;
	Sun, 29 Nov 2026 07:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795939129;
	bh=EIDF5MZO0ZxGPnXEgaBIt6hd7IP0iRyBOSPbGr+3dLE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d8kZdkaKGmIAvIjVQb1uihjUuYSESy+OEEVZZ3xFC8jBy58B60YkFvdz5mMhc5/e1
	 u23D95qsWGMSkTzh8ahqmO/oWUrTZ81eVyPhznELdk/O9TFOfBmFsr4G3hQNe9x2hZ
	 LMJhEkLuR9bE8LeN/JjHaVRdWHRZ/PnLiE9JfKLYr+enqS+T2Xk3TDXNJFM+KpGRlQ
	 X01Cm8ZI/eunkbQ0pHqEFTLFYG34q/1/TbeNPsYCdTkb5MA86tXSA8zUvM7ULcjrGi
	 1YCC4KTBLr2boVzb9EHsXG+blcp5uNava4BSGFfYKNZsma99lsvpXGeSBFfD7iljss
	 pG6zJ5YfFeRUw==
Message-ID: <sashiko-outbox-239410@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 00/10] blk: honor isolcpus configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Tomlin" <atomlin@atomlin.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261129045436.255364-1-atomlin@atomlin.com>
References: <20261129045436.255364-1-atomlin@atomlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 07:58:49 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 10-patch series:

- Patches 1, 2, 4, 7, and 9: no issues found.
- Patch 3 ("lib/group_cpus: Add group_mask_cpus_evenly()"): 1 potential
  issue (1 Low)
- Patch 5 ("blk-mq: use hk cpus only when isolcpus=3Dmanaged_irq i..."): 2
  potential issues (1 High, 1 Low)
- Patch 6 ("blk-mq: prevent offlining hk CPUs with associated on..."): 2
  potential issues (1 High, 1 Medium)
- Patch 8 ("genirq/affinity: Restrict managed IRQ affinity to ho..."): 1
  potential issue (1 High)
- Patch 10 ("genirq/affinity: Confine pre and post vectors to hou..."):
  1 potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 3, 5, 6,
8, and 10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129045436.2553=
64-1-atomlin@atomlin.com
