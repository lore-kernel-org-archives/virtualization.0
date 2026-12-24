Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100908;
	b=VL10seq+iUE4ayk1LUnkfzNdJxfIU+HrZz6jiK80QgPeL/+tQoK+SF4kBajdv6WggiSv
	 3To8x+DUi6ZilSxaZk1f1jwnKWjSkbejjQ8Rz8IhfgiJt52a6rAZZCj8S8RYsLPE8yoRL
	 FemNxYFuLCEYIo2kTPHBSQDZG+OwC3oCjwqKo//r9lMpggQvQ5cUjWVVgdIFiBbT92kRB
	 BgEMy9rMnRM+0uRzOndtUXXPFzHSyC6Ch7XOaKq2/A3PQdmd3/54bujI9NxSXXCgYgK65
	 6q0DavRd2H2o7RcR7qrixvlnr9+JsKOPLSq+2VrZ1WGWVfUzXR2raTCujuIZTODQUWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100908;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RcJFVin0SySHdxVxhOQaSSYsfOeCtXJZbL9wUDb6bbw=;
	b=DxPcQ7pW4Ak8MY6APux0bVLh50H4HmMxJjbbMGVhlI5zEAPn5/ReNDKRt6th0IjgSpwX
	 FRnbCJIdJM/nKMAWHq3rIQ/qAx+fmRJI2a97JIuunHcVUmm3eA1duKTo4SBCON8XGob5w
	 1U0/lcrH3xbPsab1QwA2tsnBJug/LpDMkDG3a1dEIgqapX0C1CMtNwZXEh8CHdg+oyrEV
	 pexZa2tGDyIzoaDvZChk4oPIk5Qi2a0gziRL6etvMFewGgC1gMcENCJPKSB/usG+MrlxI
	 iDIagDJb8Wuepmmmyjnt0XfFauNcyCSfmgWsd2TP/4hBXq6Ff12I0IKLuMS9Q0QErXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mY2L8SNr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AEF8606A31A
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 08:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mY2L8SNr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C729D1F000D9;
	Thu, 24 Dec 2026 08:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100908;
	bh=RcJFVin0SySHdxVxhOQaSSYsfOeCtXJZbL9wUDb6bbw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mY2L8SNr1U6rj6T7so8kD6LGmtmZYvQ80OwfnjS7Pe/x7AYhwQEgmXE0wlU/bfhCc
	 5azkvtv01DeLK831Usrp4SP+MPW6GVgbWmxNf6Su9eMpFQulrsJLcQn5ltKH1Dm4TV
	 noHZc6YYo5f4qwaFa6jQHbxmWy1kc5eBG9puQr6YWDoeqorT3hXBc68A7hf21eUT07
	 cDC6vPomNqiKb/PJjGJFE8Iod4E9BniPxm/hS17PDUlGAeCpLB8e8H2NnXybif+UvW
	 mRQIgqyRGn+CtyXdrOkUTBcS7rMMYY+LwwNJxinI0DeM7SwmDg+HvsHJffK/OQ5OxO
	 Rsfy3/E0mQ+ug==
Message-ID: <sashiko-outbox-287063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vdpa_sim: serialize vdpasim_set_vq_cb() with dataplane
 worker
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261224081941.162708-1-luob87709@gmail.com>
References: <20261224081941.162708-1-luob87709@gmail.com>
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
Date: Thu, 24 Dec 2026 08:28:27 +0000

> From: Bin Luo <luob87709@gmail.com>
>=20
> vdpasim_set_vq_cb() updates vq->cb and vq->private without holding
> vdpasim->mutex, while the dataplane workers (vdpasim_blk_work(),
> vdpasim_net_work(), and vdpasim_handle_cvq()) read and invoke them
> under vdpasim->mutex.
>=20
> When vhost-vdpa handles VHOST_SET_VRING_CALL while traffic is running,
> it clears the callback via ops->set_vq_cb() before dropping the old
> eventfd_ctx in vhost_vring_ioctl(), and later installs the new callback.
> Without taking vdpasim->mutex in vdpasim_set_vq_cb(), the worker can
> observe a non-NULL vq->cb paired with a NULL vq->private (causing a NULL
> pointer dereference in vhost_vdpa_virtqueue_cb()) or continue executing
> an in-flight callback after vhost_vring_ioctl() frees the old
> eventfd_ctx.
>=20
> Protect vq->cb and vq->private updates in vdpasim_set_vq_cb() with
> vdpasim->mutex so callback teardown waits for any in-progress worker
> callback and updates are atomic with respect to the dataplane.
>=20
> Fixes: 2c53d0f64c06 ("vdpasim: vDPA device simulator")
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224081941.1627=
08-1-luob87709@gmail.com?part=3D1
