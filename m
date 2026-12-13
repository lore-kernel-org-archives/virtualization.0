Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161298;
	b=Zj3Wweq9Wx5INvDoydhgpsjCuvm0a5a/jNJBSevEeK6T+ATC8DYAAH/NFwOUHsgQqVtr
	 2VZi1vkYqI3MrFXW5FBRs+yMOm+2xaZrLzx8uQCiD/1JnRu6Q/uAQr0YASNg5igJdu6uU
	 eWzSEe9aXQQcvYasyXlbx5nUtXSEVVLpmjxnNXD+/t6WU6SUp+vRygJ3F3U/J4rteLF1i
	 oB6xm5eza1DuTrqYTLrWFYnmh/XOF0hw1lbaNZqTeE19zS0vqBpEFcw1lEP53ArZles2U
	 UB6O9s7aAC3JI6Kp8u9Ha/pdhl1lKLtB6RtuUuZZtzZmQpLJGI1quEGsQY+lg48+tNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iGMgnauYTMvtGwbktue/O51gV0kpe0EgcLX42hSSorE=;
	b=1cKnO54O4fQSgmZH3jm4IF/eHnMVR/KDfIrvifZC6ArlP2qQw6Qiiuo1bJqxvY9uZK/y
	 yZVGJyDW570CZTl82v4maZtR3zXmm9VoT1EDv62I9QvcA2dT2NeuLJHO/pQPZBdQYCfyu
	 ku9Nda2hsu//YSO6f75l7t2p5Mk/Yp2v/bgxsnzGbT2nQRB72MxcnqmxU8A5FvkPO9/Hq
	 bAtvDl7ZQoj271Y5ppeDr0nh+jSOs9WtiJVHeLUrJUBcI6t5wl1bH4zSSzuQg8DEvAGn0
	 ovKPYJjjYkgLeSQavDtEuEzIOhgOLw8KQKP6+zq+ovmIzDNKjixTmzXiRNoWamuXH/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uiwq3zoD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14888606A32E;
	Sun, 13 Dec 2026 11:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uiwq3zoD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBB101F01567;
	Sun, 13 Dec 2026 11:28:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161297;
	bh=iGMgnauYTMvtGwbktue/O51gV0kpe0EgcLX42hSSorE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uiwq3zoDN+c/0cl0MOAGYl/9rM7fIvWrfrNaVjSzIcPSCweOuUg4cjCeuJwH70Mv0
	 cfq3lULV2De5Nf+CSBjLl1brRVevin9y3h8Ie+hYrqFqCILwJhMiHkJFACDISfCO1W
	 MaO+4qAf70kaL3I1VtKgfX+UYi91+oYuI5PS15nPyoMpwmhC37hStcY0VlguCqgNxm
	 1Jztr8+LuXre8RkN4lZ/2WUprh9hyjNGgnJx1ld2nm7qmSBr4atjkxA1xtYke1ONLV
	 SZTn+ScG9hJxWkRI6QsVSO6OkbXdEKYwdluO8urqY6he1D3j04s2z6hGPT4L78CydX
	 YSI87F2l20ZFA==
Message-ID: <sashiko-outbox-266690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 22/23] nitro_enclaves: Index CPU pool cores by
 sibling mask
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Stefano Garzarella" <sgarzare@redhat.com>, "Stefan
 Hajnoczi" <stefanha@redhat.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <b77689a09de1617ce43260708b80474499a36663.1797067714.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
 <b77689a09de1617ce43260708b80474499a36663.1797067714.git.graf@amazon.com>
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
Date: Sun, 13 Dec 2026 11:28:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nitro_enclaves: commit message misstates old NE_ADD_VCPU vcpu_id
  bound
--

commit 2c708f277f0afa98c9f60dd58d80c8e8263cf7e9
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Index CPU pool cores by sibling mask

This patch indexes Nitro Enclaves CPU pool core slots by walking each pool
CPU's sibling mask instead of using topology_core_id(), and updates
NE_ADD_VCPU to bound vcpu_id by nr_cpu_ids.

> NE_ADD_VCPU now bounds vcpu_id by nr_cpu_ids instead of the thread count
> of the pool, so an id above the old bound that the pool does not hold
> answers NE_ERR_VCPU_NOT_IN_CPU_POOL instead of NE_ERR_INVALID_VCPU.

[Severity: Low]
Is this description of the previous NE_ADD_VCPU upper bound accurate?

Before this patch, ne_setup_cpu_pool() set nr_parent_vm_cores to
nr_cpu_ids / nr_threads_per_core, so ne_enclave_do_ioctl() bounded vcpu_id
by (nr_cpu_ids / nr_threads_per_core) * nr_threads_per_core rather than the
thread count of the CPU pool.

When nr_cpu_ids is a multiple of nr_threads_per_core, the old bound already
equaled nr_cpu_ids regardless of pool size, and the error code only changes
for remainder ids below nr_cpu_ids when it is not.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062400.gi=
t.graf@amazon.com?part=3D22
