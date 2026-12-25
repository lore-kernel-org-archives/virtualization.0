Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218898;
	b=fLEYBa4ve2xuyHTd1AosHammRd3/jBcr3/lDKUiPxs0YwEomMHyvr1CFypYteN4XQm8q
	 d1SVlyxVZgu9bcRufq5wn1Au98Aed5Kt0JX0O4HYq/7P4RGDCF/6cexrO1wAXzrn1g6zU
	 /XJnectBnczNChReBXUOcFs3C1lTnXVN3N3pBU4rdCkjABrMh1qyb4xNHMYF1XZSiRrTg
	 4i4Hwy9gBQvTHRwY/DZzj2gBBODhgKOsxRSOuazQIQXe+DiGapkV3iIToUSe3iDMY6mya
	 y55hlz68lU46n3BxmXkGgCRF1M3vmn0TQ8hHb4PZcU1r5fNoHLCi0WwEQl/mezl+P8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218898;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tbw37VB8pDAN5Ypdt703EnMlWtqlAntOh2zv99edSEw=;
	b=Cpy4BFLY9w/uZpOmnDiJLPjzP7s733LjKc6JuxNrB3JAWxt+rUBdXyEsWogyKYAvlr1j
	 98iGsgHDqW+cxKwsRKEHHQwxEpEfF6Sm9+j7T0dwp5R4Fk/ymNmJjYhDk0ANHvJ5RxqpP
	 qUksYFGZ6a9X0j+sC71TRuuvIT8OWJud/jffQRZUE2pFIVIHPjHe3kepnpPVPDjqgnP4K
	 ijrjpcp9Y74TFlReLGO3EMExW/+K9zwY0zCZeYRkkP7fqM7Mla7C2IqgrfGZdeX722I1t
	 tKA9k5EWSKFbPyFwuqLpXuHnSOC70DPzNj6ZwpCNWy0mSr/gsqy9lqpDOxthhgbBBYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGV52bPx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AE4606A31A
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 17:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGV52bPx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDA4B1F000D9;
	Fri, 25 Dec 2026 17:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798218898;
	bh=tbw37VB8pDAN5Ypdt703EnMlWtqlAntOh2zv99edSEw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UGV52bPxIrrxVTQInpOgmoWqT7PlsAZlEJgcy5Mzx22pg6u+2c6+EhSIo7As0smNP
	 NOx+m4WPJ26Qk16dwGJfGxd1KKO44sgIC4biq1SOeXTfS7Pmdbbf70TYP62XxYMws0
	 lqOQZHZ1QiH0gXPu31OAVqZCHs3XWa7z82CwN4pH4UCrWzfz3jKBgZddc8qXTyaaFc
	 omRA8NHRUqP2tQRkr5G1c9ZKioMnlNJnAFmaM0WjbOx8HfU5X9ZUAHpm42D2T9aeWZ
	 vxM8zQXNNlB7KRRD2lEXxS8XL+fg5PidExyJ3AMTH2ZpuEHgUpaH2OQXpwV5jKwHhZ
	 C8ORoTsPg59kA==
Message-ID: <sashiko-outbox-288362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] vhost: reject NEXT on indirect descriptors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261225170133.6282-1-bugs@stellman-greene.com>
References: <20261225170133.6282-1-bugs@stellman-greene.com>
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
Date: Fri, 25 Dec 2026 17:14:56 +0000

> From: Andrew Stellman <astellman@stellman-greene.com>
>=20
> vhost_get_vq_desc_n() follows NEXT on an indirect descriptor, so a guest
> can chain up to vq->num indirect tables with a large len, and
> get_indirect() translates each whole table.  Fail the chain if a
> descriptor has both INDIRECT and NEXT.  vhost used to accept such chains.
>=20
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.
>=20
> Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
> Suggested-by: Stjepan Poljak <stjepan.poljak@gmail.com>
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225170133.6282=
-1-bugs@stellman-greene.com?part=3D1
