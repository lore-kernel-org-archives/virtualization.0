Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088254;
	b=vhlWmHA7C6qIxR9NLKPs9LyjB5TcgVwt3ef/y9zqkNVRH3VNHc1cs3jDI7ax2LNqn8ws
	 xUh+6djkjsHzGKSvbd0hDFuIZgxVVTrV5NsFU8dxv55qn4o3XrVVs6eB0Gicgw3RtrCFL
	 1omPLR2Zt5igjQXcDC355ssd4uNO4OOoCAEBV4NUhdmjK5zRdSWXLPTsaV0TQ4psENban
	 kLNQ2NsOX5lYrf8/KuA8dbiolMuYWQ915L/WmMt682C7mCaSV97dhFyagrYmCuqP2YQOX
	 ud21M/stxMMq8RgibU1lGCYeu7dJP5NDcijcfTUQ/Ijkpi2AbUexpbNwOelHfyDkGqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WyGii/QjK5c4VfCGsxZKMUXhxrOo5NpzZ1v4z/OFFIY=;
	b=jDNlX9916F4FG4MagEptxO6EOWYsgRwscGgCWgCy6tVmBtMVlRsOITm34GtFUR0y9tGa
	 3GALE5nesqNoKKKgx5rf2QieAzLiUGKc4CnPb1K/JUJV3Oapr9WWEdBjTbgM/26SIW3UO
	 8fKB1om/OPgDjo+yMSZMXm6lWPGR8zcXEoRpew6WDVc93ru1tQIb7HbvG7yHuApvqEkSm
	 MR/z5eWdvUJYPGvsljmcDqFHM/ToRSlKsJlqi/Sj0rgcdU10U7kx2WBjmPyJaF82o6UJc
	 /0zAreNZoWtTO7nC4h0TeTxhPZJTOcv8fvZlIykNSJCwFETbwjKiWVTEPopPhKkuMdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSQk4KBd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D6A606A32F
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 01:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSQk4KBd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44B301F00898;
	Tue,  1 Dec 2026 01:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796088254;
	bh=WyGii/QjK5c4VfCGsxZKMUXhxrOo5NpzZ1v4z/OFFIY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nSQk4KBdmRUK0/ufP8etQTdIP0FIZQenewi4L17yYM9/wup2OnTJZT6fqwXHR2pow
	 L5el4BmkAPyGWP1lpPhGXIKYm+leIsN8ea4EidNH2x+xeXMrNmIjRu0qK0M44bo1E6
	 lkM4CbNthpMYoX8EXau15LfKG3QRp3UGqgH8qtqnmPJurFo1iXx6flky/Aewu9ZrCh
	 AvF+ZA4AYHBq8E09AHaB6rszwfvgX5fOGzLXmZVZehebLFzy4rK6flhDkoQkfE2e6M
	 FqwKP6z9OPSorhr5/87Pul0V45MZC+W9O8h1AAMQ3R5MZ2uaZwj+IhTLjFCrMISlhP
	 0dXWnQvjrvFbg==
Message-ID: <sashiko-outbox-242331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 0/5] virtio-pmem & device-dax: host-backed range
 discard via fallocate() / MADV_REMOVE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sourav Panda" <souravpanda@google.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261130012354.1894611-1-souravpanda@google.com>
References: <20261130012354.1894611-1-souravpanda@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 01:24:13 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patches 1-4: no issues found.
- Patch 5 ("selftests/dax: add devdax_discard tests"): 1 potential issue
  (1 Medium)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130012354.1894=
611-1-souravpanda@google.com
