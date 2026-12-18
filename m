Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585288;
	b=iPtEhTlFPu3+zeO2oLRw0uPspu15rLs06RI+8/K8POkOUXqCEjPgb9rBsfAwG+SF/NYI
	 LUVONUsK7EebB6wQ+GdDs7DR4Rqn8ckI6WcaeHo03pYVc0kFJ56VpoSeH93PUZX5N2FZQ
	 YNvW/h6pGfmCKExX7XD2sO3mhZQ1xVZrkWSEhp0xvPzv+QARIT0DYQ6LcY6FLRrCRoc7y
	 X4AIG+aHLMbM2kX4+N5rmWUGygioUqdhlmM+VbjNZLyIGdoz3IEFKkEfUVuGulueFaWWs
	 2lDJ0UbV93V3YZlBPQzdvndmpq3itHIYTw4HDyDpaQ3PjcVk7KucmdDzSAaofbiwifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585288;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WHLAcicqE4IeBf4wEvzjvvzlMqJ77PZcHPjuonkKF20=;
	b=ifFHVF31xzCWfnl5iz4VdkgCUv9KNgarWWu6ow7qGscG/uKIEKnjWLooC8NqHAX3pCS9
	 My8NezOcd8waIN7AQyCV3EZpeYjd2Ai/OcwSiOblLTZJtx5EQgqSJ7LmRWNdD7gKZmQxY
	 CM0BpX/vmSB7RBeq7qySIay4nVxNFZ6iPJ5Db5uazcRpf2RAJZ8PVFX6nJLVohBOaPMGm
	 dqIf66Uw73lyH1DrNlBicJEmNx3qn+rBFv184wEUt7pFzIacPEEYBDIv5+oUVl9fVkxl1
	 A7Nq17Vqo/Zz7Zl7xTf1qpSCPYcfAPS04WiCR0kP7DgUrADiGFNgE821AekUG+o9kRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuN+voEM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1E8606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 09:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuN+voEM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65E9E1F000D9;
	Fri, 18 Dec 2026 09:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585287;
	bh=WHLAcicqE4IeBf4wEvzjvvzlMqJ77PZcHPjuonkKF20=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OuN+voEM5vdKNYoRiI92lxv3MZj4XornXfeiomBZZJL5QjnFA3Hl0euv2cGt56TSV
	 nwL3oVnIRexjtAVNiZ2ObcdZ6YuLLhTpbVcMDAa+ijXQctHqAszpb2Ts3TZz046xVl
	 DOfANGHDqYoV5QonnF3xrsxvhnrJipWmUtHV8BWzV8LPNWJegm5K0q3xlAwQYJEiYp
	 rLawvwJCThqDs23PFI7J02QV0a6w4skvF82i35kYp60pg3oVw4M2erHSUPiRsoJh7e
	 bbRth5oWLTkkjTzeVIH6qGaACVwDg/DY4msIUHQJikgJJClfS/hwL7p9ZhvSk7UnzD
	 bPc+/84X/AHlg==
Message-ID: <sashiko-outbox-277125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] vduse: Roll back partial bounce mappings on
 allocation failure
Reply-To: sashiko-reviews@lists.linux.dev
To: lixianming <lixianming.19951001@bytedance.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-vduse-bounce-rollback-v2-1-a8b6fba38669@bytedance.com>
References: <20261218-vduse-bounce-rollback-v2-1-a8b6fba38669@bytedance.com>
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
Date: Fri, 18 Dec 2026 09:14:47 +0000

> From: lixianming <lixianming.19951001@bytedance.com>
>=20
> vduse_domain_map_bounce_page() registers each bounce slot as it goes.
> If a later bounce page allocation fails, the caller frees the IOVA
> while the previously registered slots retain their orig_phys values.
> If these entries are still present at domain release, cleanup warns
> and skips their reclamation.
>=20
> Unmap the registered prefix before returning -ENOMEM. Compute its
> length from the starting IOVA and the slot where allocation failed.
> Leave the bounce pages cached and let the caller free the IOVA.
>=20
> Codex assisted with comparing the upstream error path and drafting the
> rollback and commit message.
>=20
> Fixes: 8c773d53fb7b ("vduse: Implement an MMU-based software IOTLB")
> Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>
> Signed-off-by: lixianming <lixianming.19951001@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vduse-boun=
ce-rollback-v2-1-a8b6fba38669@bytedance.com?part=3D1
