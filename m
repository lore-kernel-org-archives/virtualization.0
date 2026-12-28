Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441619;
	b=OO7L0BqTKvS4lyaZiwcrSCJuui5jA6lYZFDZzoDv7d5JKyDCE79Kq8rgRde8tRD2xelZ
	 wEnGqb/8K6j1MlVYgEf7ukAOlr2vrYcvmob9xMqB2LRToQZgT4w6kW/D3oq/ZfsXYicve
	 ZFq5A2tqOg352ZgyY0OY1h5nT+pMptgsqyGdE5a2ViMG5Gs1RLEvQEwPIeUFGCN+AatGq
	 pGoXYxP+UfrMIMKRcJundtIGlr5Dzv6WPtKnMcu1R8gmeSOLO6RmXmVqTOMzbDtLUW/1H
	 IUresRMGfDfK637DVzrURrSwJdZhbLyfh5chsoeVjMzWboDmgm6Ppeh0Jb92nPUDCjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441619;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/Ru5kskvPjACBTZfJ4ANUvbNTGlRDB7rG+c2Jz3Nrdo=;
	b=JQqsMy7JEwekSiLuso+a+nj5rL1iXMlclcYjHYqbHys9PfiZADCeeBO1cuU/o5wTdgHq
	 RkKtKtZ0WrstAiXWuYgYk/2frfRkI9xDr4H8ZrjAV72YBj0rXkIj29Qq8nmBisX03d0aB
	 KHxpG9lbGK/nFxYx7sqE/4cZNhEWTwb46nN6I16pjqakOub1HkjEHZ0E7h8G0LYkVnjIZ
	 X6az1czZLSCu/jw0LRA45fU/uEuS3KBIIxVUqn8Y3JnWg872iv346WKC+GqBhaJYN9gqD
	 BNXxjGUYGg40bWC+0iGjtAn0M2C+pp/Pq8TEgLLPqzCDC64z4ssIg/c3kFdPINK7RfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0Z0spbu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08707606A685
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 07:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0Z0spbu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70DBE1F000DB;
	Mon, 28 Dec 2026 07:06:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798441618;
	bh=/Ru5kskvPjACBTZfJ4ANUvbNTGlRDB7rG+c2Jz3Nrdo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j0Z0spbu+CH3JYKUdtmCkX/eh309Y2iuFs7/UaV8XWaTQ24AIV22tVMhRfMBA0+lV
	 SUjMRSExftM4q7QHfJueT2S0otxDCFyphF6MpJRnPD0vwJKv/GDia0gxvTz+p0PUtz
	 1hX8VFCfHihcLPvBTHo7J7+4yON1NuXiv1NuqX3uHGHgv/N+kWGN3Xci4BzEYJyWoV
	 KM66DhUOEmw2jxdAr2/DtQnMVsLvabrQw3RpzkqXp1ZGmzCgb803kYJ6OA2o09LcjQ
	 UDEPxbHBwOT+6BfDVHmGGZOl0oLG9E2I7RZat13JqTV9Gtn58XmP0AQBpOPAJCVZ1N
	 mbaRHINekPUnA==
Message-ID: <sashiko-outbox-290092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] virtio-net: require CTRL_VQ for DEVICE_STATS and
 CTRL_GUEST_OFFLOADS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mingshu Liu" <17868388227@163.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228065653.506891-1-17868388227@163.com>
References: <20261228065653.506891-1-17868388227@163.com>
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
Date: Mon, 28 Dec 2026 07:06:58 +0000

> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
>=20
> virtnet_validate_features() requires VIRTIO_NET_F_CTRL_VQ when a
> feature that uses the control virtqueue is offered. The check does
> not include VIRTIO_NET_F_DEVICE_STATS or
> VIRTIO_NET_F_CTRL_GUEST_OFFLOADS.
>=20
> Both features send control virtqueue commands. Without CTRL_VQ,
> those commands hit BUG_ON(!VIRTIO_NET_F_CTRL_VQ).
>=20
> Reject devices that offer either feature without CTRL_VQ.
>=20
> The issue was found while testing virtio-net feature combinations.
>=20
> Fixes: 3f93522ffab2 ("virtio-net: switch off offloads on demand if possib=
le on XDP set")
> Fixes: 941168f8b40e ("virtio_net: support device stats")
> Cc: stable@vger.kernel.org
> Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
> Cc: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228065653.5068=
91-1-17868388227@163.com?part=3D1
