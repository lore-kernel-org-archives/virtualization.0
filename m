Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127556;
	b=oZnUOrvHv/8M9Uk8/wsA2xfceD9MviMxm5M6kpS9MwX63Te1Lar161GzVB3tnXb30kXx
	 iY0QCDJRyx3l6t9Ee2eE3UzipDYi9WTjHfGflOrGiMgrkNpaTGZE18asDqgdwHq1OoAPs
	 LHVwbGC7Kz1dUP1GEsXwkddCQO4AMPisDd6uxEIBktO3ot9tQKpylGboMaATO38q0sOHc
	 rsrHzWRVhXgUWOsHDaggJxjNWU89CupBYdT1+8zcabodQrk03Bz9JVxhCtKiyKdCJUbrf
	 fzMhKHHOPwygcWzJSHrDFOdcr3aJROQRSVBci6hLmwDoiNKgqZos+roZlcERIWUy5pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6n9St1r5NSa3C+dviPyKKlHNh2bgnQ1C7hy8u0fDmLw=;
	b=Dzt1y/Mpu02j59ulG7x/ooxNf0AjwAKVvQbtl8ZlWJYqm+EnBoJwVGmjphg1fUeH52GO
	 hDo+LVpEHsRznOELirCVYT1rmQ+NlfaNafx2VhrhpZPBJPmxOvCJSG9OzLraysXF2HCwl
	 l7Ipss46deYeN2/9jEeoz87q7y5uwgKLYQifJqjN1eiFDYOAXLz9bVyehrcefymgPd9Zh
	 PpX4n8U7ZzEdq/QsCvLfYs2B0VFKMotQYFukCP7r28fLMSxJa9vgu7KLKCwNLeFBrADQq
	 cPakSTC+PHlQJ5SMvb0G1pUn7j/h6MnH9sOpJWMueczKPtM8JMwpfy6eXKj98DJ0bBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BxH30UQv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E13F606A31A
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 15:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BxH30UQv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 029F51F000DA;
	Thu, 24 Dec 2026 15:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798127556;
	bh=6n9St1r5NSa3C+dviPyKKlHNh2bgnQ1C7hy8u0fDmLw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BxH30UQvYK6lmLWbGiKiSnKXBGNQin74a9iUZi3pHX1XB1h/tTDMwCNt5ovvIa3I7
	 sn58heuvqv4PuaboM3rpyZlk1u/TQeZiYs37ue4qIg9HTeCOBQvUkVkw4H3RQZcy5j
	 +rRE0DOBNI6VvA2dhz+Ik7GJV/o8QgjXlipFdXeI0/c2y0UKSb2TsaucY0LqLTH45y
	 jK7kn7lIZ3emc5nuj1KWt2omxgiysdjK08xRxtACSjF6wXWvs8/A87+r5Z+Z4AAZ8T
	 QuiYHEFLgiryjUKfn56uMCc7mlGzv4gyVyfEdXYaeMIac1rn89aMxeUdIKOlwCNNQg
	 OA7pXKYQkHX4Q==
Message-ID: <sashiko-outbox-287480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio-net: ignore announce requests without
 GUEST_ANNOUNCE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mingshu Liu" <17868388227@163.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224154417.75606-1-17868388227@163.com>
References: <20261224154417.75606-1-17868388227@163.com>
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
Date: Thu, 24 Dec 2026 15:52:35 +0000

> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
>=20
> virtnet_config_changed_work() treats VIRTIO_NET_S_ANNOUNCE as a request
> to send gratuitous packets and to acknowledge the request on the
> control virtqueue. The acknowledgment is sent through
> virtnet_ack_link_announce(), which calls virtnet_send_command(). That
> path hits BUG_ON(!VIRTIO_NET_F_CTRL_VQ) when the control virtqueue was
> not negotiated.
>=20
> The driver already rejects a device that offers
> VIRTIO_NET_F_GUEST_ANNOUNCE without VIRTIO_NET_F_CTRL_VQ. It does not
> check the feature before acting on the status bit. A device that
> offers VIRTIO_NET_F_STATUS, does not offer GUEST_ANNOUNCE or CTRL_VQ,
> and sets VIRTIO_NET_S_ANNOUNCE in config space therefore reaches
> virtnet_send_command() and oopses. The same path is present on
> [ ... ]
>=20
> Fixes: 586d17c5a01b ("virtio-net: send gratuitous packets when needed")
> Cc: Bin Yu <byu@xidian.edu.cn>
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224154417.7560=
6-1-17868388227@163.com?part=3D1
