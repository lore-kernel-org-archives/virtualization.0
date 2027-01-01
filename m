Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812189;
	b=yySYkgFVvYVhTg3nH6CqpkyjjfD9AIP1z4R+y8trmDr/n7PhmDIf9+PZWvHv2nobBHKv
	 PeBriUcmR0UGrVKnNvQs99tz/re2E3xiFomzH4vCapG1D3t8pdFQwSdR/Uvdx+xF7mRE4
	 gJ4oIYaYzCa3V6NB054tFOurv0jxSvgWJ2IpEgCFonl6o5OO6D6HOYm3IsgUeeeWKpoec
	 L/m4s5pbXpGD6s6ljwOafh3W+r1z1DUzyH7PxltLYIUJBnOLlXXlUaSXcLRoocrlfCY+Y
	 tITeE3NgZT/fKgrA/udGWTOxeQsRHfTFqVeCoBSDeRv9GjTzwSpbLm//PXLrC9RDYaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oC1nJrk8h6t5dcng9ryJ1gn49a8TaPq2JacWOPO32Fs=;
	b=0S30J9APJyh8U/FD2NGDBYo2/pEwcqIOfrwbNAuOUYGR5SymDkj94vRoBQ5vgkfW9iFE
	 oNzA2kDxey31zre1QqDiq7IC/o0ctw2Jtq3WRNVM0N5tLXOVzT7IiGD+54lfpCDpV/i4H
	 IW4VmBjZbzdvW8dQxhggT4Yez1RsHZPYEsb1tj1LEkOD+pJudezkQs6rz1piyRlZSPb3g
	 MeK4MdUtB0vwx9UV8Yxnm99QndK6e0DzGvcsW3hiSt79+A47LLonHPHgp6CEq4ZcGW7Mh
	 ya+lWOunCP8Mtfo3FqE5lBpN3F8pnW/UAenTyG7+wbGh4Si3Gx8WMRBxLnvTZBH6BDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgLERM35;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 773DF606A31F
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 14:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgLERM35
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2A1F1F000CA;
	Fri,  1 Jan 2027 14:03:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798812189;
	bh=oC1nJrk8h6t5dcng9ryJ1gn49a8TaPq2JacWOPO32Fs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hgLERM35S1yWu8bm3ePiOmZ6VGNGh6z7Q10qpTDM4HeUIY61ke40HMsuaHK36/RHP
	 /L3pabhIPqeupfU4xVI13xPRipd53FUbOa9B7n/uxyTZ2KeRUQG9Yt0Fj17t4byDtk
	 zigcqMtccvwzVWhCwFnQKy6T+VE1TlWQXjvZFpWUVKvWJkR3/8mzH7PQaJYpxXnaz7
	 7F7vppzKO3j7xSnniqQRRjV1e+CwB3rVmRMm97oZ83n7Ls37vJpiHgDk1X5IdOxunn
	 HLjjMnDHMShjAxkYJ3y3Z1pkMiVbadZeh2khWZBRAh9RgXXedmXWqzLLrlghDCEJ4h
	 pVUGycrD/2BjA==
Message-ID: <sashiko-outbox-294752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] vhost_net: do not busy poll a virtqueue without a
 backend
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20270101134249.523945-2-omermetekaya0@gmail.com>
References: <20270101134249.523945-2-omermetekaya0@gmail.com>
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
Date: Fri, 01 Jan 2027 14:03:08 +0000

> vhost_net_busy_poll() disables and enables notifications on the paired
> virtqueue without checking that its ring can be used. When polling from
> the RX path it also reads the avail ring of the TX virtqueue.
>=20
> The ring addresses are only validated when a backend is set, so vhost can
> access a ring that is not in use or was never validated. A backend alone
> is not enough either: VHOST_SET_FEATURES can clear the ring addresses when
> VIRTIO_F_ACCESS_PLATFORM changes, and with an IOTLB the metadata has to be
> prefetched first, as handle_rx() and handle_tx() do for their own ring.
>=20
> This corrupts guest memory in a normal setup: with poll-us set,
> "ethtool -G eth0 rx N" in the guest is enough to trigger it, as reproduced
> by Jiaming Fan on an unpatched host.
>=20
> Leave the paired virtqueue alone in these cases and keep polling the
> active one.
>=20
> Found by Sashiko. Tested in QEMU, 30 runs each:
>=20
> - backend on one queue only, both directions: used->flags of the idle ring
>   is overwritten in all runs without this patch and in none with it
> - both backends set, ring addresses of the RX queue cleared by enabling
>   VIRTIO_F_ACCESS_PLATFORM: GIOVA 0 is overwritten in all runs without
>   this patch and in none with it
>=20
> Busy polling of the active queue still works in all cases.
>=20
> Fixes: 030881372460 ("vhost_net: basic polling support")
> Cc: stable@vger.kernel.org
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101134249.5239=
45-2-omermetekaya0@gmail.com?part=3D1
