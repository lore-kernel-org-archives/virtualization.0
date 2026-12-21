Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869108;
	b=G+zlDfx52Fqrqg6NQzuFUgkmRvK1VxyMJa4h5kkDPjxcCcAOZWXms4VGFNAavJtZihh9
	 qUSOQlTX9Pa0rBY9YJ2bKOfsgaF8gr0R9HcKqjPath/gaZB8se4Qxz/TKUhqP4b3dPTlz
	 VvRqi8LiDCkJvGdTvDVa5xh2hG6JIeReRyaw2hg/t6v7u2xuAptvVd+PA/OqACx6uQeTz
	 2eARyE9Kf28WOcZ1sLhTzCaIipE/5Rjo4Rycnc/fThsTo0XXqXvh1hnFJ03jnNdDDVk4+
	 +YB4+YbRgZxr/qzOj7HpJ6CN4EucNtKe3h7w0ZCTJVeKA8vcErEF/MEoOexTCmS1awg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NoKlDmfjVknxaeu8HpWSyq1n6kGaWqK5FdyOWf6lmq0=;
	b=SANnJcqLjSvj5iaoufLmjpmxZeXqGZHjBdiTquCySaw3w08fDidhrH2hGGwvSgBMyow7
	 nzpvkiwn0QDufKNd4s7vnXQl2SPOJUUiOi8nVABF3pfrPKB602qpT0fziRMC2Ilcsx6XB
	 EnN7x6SbkzpVMtYGXjQDhm9IAdomhspI7TrlDu9407pA1KQD7lWvnu6exgXo8b/aYrjFt
	 ZqcB7pG2jCgu/YQ70fCMTUomKP+fAWmEt/0VmAig1dzJV0cjby/9FHgJnlRiOKX+DXcAT
	 ylrLGwFacVVGOqNnD2okiYjAAToEDISifZnwUAsSGpGt6Im/Esu18oh4ax0+diHEpiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHhBnnl3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D00606A33B
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 16:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHhBnnl3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BB8F1F000DB;
	Mon, 21 Dec 2026 16:05:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797869108;
	bh=NoKlDmfjVknxaeu8HpWSyq1n6kGaWqK5FdyOWf6lmq0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EHhBnnl3C6iwEzArULyninhmrLZc/hvjGEw1qfRgSRGbUopxNJcwCGVEr7FTCnTFo
	 7LffTZHI7wnmvzRDDUrfLirL3D33S66L6IsaxYodLozhpotA8WEYINiOi6TxxOUGnS
	 PWdcgXKzhEpew7YuNfXTHl4u+a/zNMgZp8LLEkKZO9Buc+8PDMwQfa7xe8iyfkJ7Jr
	 XNDgblt1zqdISNymkSDcTykdHvk4YLxVpXGt7r1XHgjIaV9OHbCi2MHurPB/visXdE
	 eFyd2ZD3LzwCAzRxYlBCrlF8NKA8KTclvfx+yZMJc8aIgwE/dCeN80Cm/L37kwh2Bb
	 Iz04aXXn0WvUg==
Message-ID: <sashiko-outbox-281918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] crypto: virtio - Stop done_work before freeing the
 data queues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261221155142.705582-4-oss.patchbox@gmail.com>
References: <20261221155142.705582-4-oss.patchbox@gmail.com>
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
Date: Mon, 21 Dec 2026 16:05:07 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("crypto: virtio - Disable the data queue done work on..."): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221155142.7055=
82-4-oss.patchbox@gmail.com
