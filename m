Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619966;
	b=sUyYsXfwqx5mMh0BY1fiTBS5gPOLdXz4f7zl7w40PDx3b/tQYxVr45R2x74l95/V3ckA
	 U6RDd902eKwLM2zxP8PM6R6I/EY8c5T5sx4rtHRQn6+lBG/GwhFF/Zh07Ab4tksau0cL8
	 4k6zoHtsz3jtXnlflq5G5kNOGAZmgRm+vNagdWC7T+NHb/GAxDKb6kW5+23ovTWT+7JIZ
	 +ubtoIIq+ODb5pv1Ssbs0m0FOiZJJ8lW7gYYcW5HrOSLzgT1BZC4OhQcsDBiVzt3wxZ6M
	 Lc0156xqwvQzp4nVRAR9Kt27Mgtw85x4w/2KQEk13Qwqv7iYJx6xh2/Q1VNwR93pw2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rKYxJ8aRzsoENGDGaUilTr6Vu6sbcSgj8SLTZRVoNUg=;
	b=xDYpvkQ9L4NflSQZP1KN5dauVRYXfJ6NGpIX7WFbAW8HEoeDtfAUOzruMLYLagrLKHHo
	 7/AJuxRp2FadDhEyLazjqZg5TT4IXMqmHtaoGvgAqH57C4t803K1YlNdcMOWDrFXg0ln0
	 1CPOHl1MZTl0smB640qZ9+q9u2iem/L0u4S3+lGmEZn2KizeaMcIy5wn5qFdw1lojq4D0
	 levJL4zqc4TJJpwYfuxATtGyuoq0yKu8q1YvHbRmF+om47AySBIQe2jB+f35VYS4f//9h
	 SfreJ8QH2k3Pr92wLkSyM44DxjW40xVDkHc6+9QIrsZwPZY9ApsRCeC7iwZmaacfJ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m94PUzat;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803EF606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 08:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m94PUzat
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C30641F000D9;
	Wed, 30 Dec 2026 08:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619965;
	bh=rKYxJ8aRzsoENGDGaUilTr6Vu6sbcSgj8SLTZRVoNUg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m94PUzat5UXhND1wPmdGsK9cY1ix+c+GpSJO8/FzcglB9BAiMhAeDGfsXRT8wWLzU
	 heln8zLNCM+GNZQZtJTlRL2RpzrYcVpmGOm4CXOSdtz3nO2aLUapyI5S0ioc/IQTDL
	 99pONW3/oJGZR6QWywt5sYpSmMVORBydmkyU8kej4opG9MZqfSuquippQXc/CLk68V
	 IBHDJwZwM7SYK12+RpozkhWepN6hkQiTLk4RMLPOs84K+osfasyanD5nyjDWr6FJ6c
	 YiUbApFWdKVzhW60ihwcVxRi4yfsY29omnNmmyzePiXKKLJPy9gDNcvVIXXIDEy0pt
	 hklLH2eShMoLA==
Message-ID: <sashiko-outbox-292500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] vsock: drop the transport of a failed connect() in
 listen()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnav Garg" <gargarnav2007@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261230082915.47911-1-gargarnav2007@gmail.com>
References: <20261230082915.47911-1-gargarnav2007@gmail.com>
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
Date: Wed, 30 Dec 2026 08:39:25 +0000

> If connect() fails, the socket goes back to SS_UNCONNECTED but hangs on to
> its transport. listen() is fine with that, so you can end up with a
> listener that has vsk->transport and vsk->trans set.
>=20
> The virtio receive path doesn't expect that. It skips the transport check
> for TCP_LISTEN, and virtio_transport_space_update() uses vsk->trans as a
> struct virtio_vsock_sock as long as it isn't NULL. If the failed connect()
> went over virtio too, no harm done. But on a Hyper-V guest vsk->trans is a
> struct hvsock, so a loopback connection to the listener takes tx_lock on
> top of hvsock::vm_srv_id. That starts with the local port, so the lock
> looks taken and the CPU gets stuck. Any local user can hang the guest.
>=20
> Drop the old transport in listen(), same as connect() already does when it
> switches to a different one. listen() after a failed connect() still work=
s.
>=20
> Fixes: c0cfa2d8a788 ("vsock: add multi-transports support")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Arnav Garg <gargarnav2007@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230082915.4791=
1-1-gargarnav2007@gmail.com?part=3D1
