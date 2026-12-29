Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574363;
	b=dH73/5MlyBEZTg+jPFJeXDPZRHq3D5Jf0xWFjjp0ls1CP/hwK2yC+mr95qV79FPKa4ho
	 11s8zLJLUsJshomfWNQ/eULmV0Fux7UdAM9adDbv2ojiadVbxNvA7FPiYBza4ccvrFhH+
	 bM8V9f+EWJ7xeXGyD8i7gbXYYkEWpHqc79QzxfzHuM84b+X7PMrJC01l6A1Tgm+is0FQl
	 ERRvul0mnrRDjNudOJ60Evh1iw7vqzuG/FOowToq2VFu/wzvaADjDL0gXZ3TF1Mbkj9TC
	 XDAJ/4mEkFOzyepnzqwsWMLdm/gBlu5lWwDVhmOlmk9a9A8e3gP6nKVBAEERUr4O8TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+EY42sEWavPXO3dUJHcn32KAIQZVl42TXVFH5Ggn0Po=;
	b=FU/fvoFHGFllJ7eIa6N3H5w7lYwsrnmZPUsettsuIGuGj7NwqE+yOOe44N6pXChV1/TZ
	 AfjdIDx+cEVdKsvsNt4yiICq8cKwvonV3SmObExb35k7RCXSWmRsKRbLSS+Hvnxb4THEz
	 dfnZALh4LAXQ8EG9pHARhbXxj4YEj7S4XCj5I21cqCsEYflVM5kCvItXxLU6e7dWxPxkB
	 rE3VtiQKKAgEt5yjz9VQuceAF67Fjn61VZJ9qVR/KK4UbgG+AfgZAQf5jsnjGPQa+fAjT
	 496PfFiuPxpcQktnJOBaQSDCaljS8FKOwrFZGzKgRKqgrGQ7wjQrZkgW6Kvb2by7qNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lG/aElY7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEDD9606A683
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 19:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lG/aElY7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2B801F000DA;
	Tue, 29 Dec 2026 19:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798574362;
	bh=+EY42sEWavPXO3dUJHcn32KAIQZVl42TXVFH5Ggn0Po=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lG/aElY7yMcEuHnl6CoViGaEc862Og5NNITAFdJVRCaSQV31RlrUNV1s0Wq1KHMVd
	 UVDaHFq4J8GgTWx7aHN1bp10N/e1ijEQjK2sreiR+uU/3AzmxUFNEfw94jM6JZmKCX
	 uE1oyisWp5cDErag8L77e6NX0SH8Q9ibpTFsqhE7iXSozg8Q7IP/F3+Wt0vkNeiQ1r
	 Pw36gpcR5druCUw5tst6f1NDqxV1Dx8qKmP12YsvYVafYKf+9tTNWjP9G22Fb2F4XO
	 Z6sApgKJVdApx5avPfI0CEDjOf0YeNAUUjEbXQV09phD2XgUnPWKppQvMrjyTLGtxM
	 /tqUmSb1X8iTA==
Message-ID: <sashiko-outbox-292040@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/4] drm/virtio: fix failed resume and suspend races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229194259.3341229-1-wahidzk0091@gmail.com>
References: <20261229194259.3341229-1-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 19:59:22 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 2: no issues found.
- Patch 1 ("drm/virtio: don't use freed virtqueues after a faile..."): 1
  potential issue (1 Medium)
- Patch 3 ("drm/atomic-helper: release the suspended state on sh..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 4 ("drm/virtio: fail ioctls with -ENODEV after a failed..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229194259.3341=
229-1-wahidzk0091@gmail.com
