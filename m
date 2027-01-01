Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832049;
	b=os+7ihEpxWgPIUciGcBfSjSyfdccW3g+eGZ4udvyeCKCWuVH+UFEMj8GRckxy3KjSky4
	 IV+7LNmni0ZX18Bk2YugPb+U4cUEl25Sd5r6qLzQsm3N9Ee6fCeRJ/gNRV0i/tmXyA22D
	 eDWAdmOBdvzWes3TZKxy4TR9pUK2ksM4Oa8ATfDVcSI108ZtiuNPTXo87/qSiYmqkK5Eo
	 YcTP6tCVy9TDeuCEjU1Lce8/SOLxEq2UnX5pQEMGIdcusR9QVNGAvHe4++XWqp0EBrgJS
	 +0RpYGSmrQx7FCXcW9quGconw61MgQhBoG6o1pXKcuzwMonp7PAilkfVHTy9HYoPu5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gM/do0nVQvs37nmBMnuuPliW05KPfkYNcPUlFbTWcrA=;
	b=Qh+8EGzzW+aKisMN4GeyqIAHgaQ5gkWhmBFE57PWV6I7o+AjT2FIRYXBMBwlrNRFfqSv
	 pwCcpam+mrcdLqYgNR2Ot2PWGX1+EsjAzoAMHw7X47z8xo7htL9wpD9pDK3MbdeGNF3Yt
	 EhFvs7lZvs3Nx+HMVD8/U9//M/RsCg4AKHzaMZoeyWxXpm9Ys8VaFs3xFv9qT734fA+Aa
	 kowfnhJXHKlMhw0VX89ATAHjnNk5W53pHbYrTqvY+U49Ol7X7FQvdAz/QstV4vT4nBNu6
	 /LJfgR4SEC+5h4FIGWHbtbR05dCWmELfUmBLk+P5QBOFeIM8RVyggG9PrJUOzyPulrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ornizw/M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241DA606A31F;
	Fri,  1 Jan 2027 19:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ornizw/M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4376F1F000C4;
	Fri,  1 Jan 2027 19:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798832048;
	bh=gM/do0nVQvs37nmBMnuuPliW05KPfkYNcPUlFbTWcrA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ornizw/MrLLhNVRhwkO7+6j0TuyhxFFYwU2KwJ5pGSM5OvDbws7wVT+IcxUNOGfw2
	 3ArEmz0tSIozsOtLljkMJqmNaEgW4s2LF/XqOgpzDq6KovmZU3aHC+j5+8RO+SD/LH
	 KgEL7Jc2NzExg8PnFsOCDFxoxuFFjaiGTEgBzdRa2yx533NbqCGV3kbJGO0txVtWah
	 Hh0h92IO9JJTDw8WO8QokGpKfTzZA3jzD6UfAEaiI1VKNehjqzPj8f89LvYdPbF2Vw
	 Vw8Sq0hspLia6nlbyQ9ddVvVaWvYqJTyDXKc3Trb5dJspy8nrkikeH+nJf/wQnuQ3Y
	 KmPefGoXOD7cg==
Message-ID: <sashiko-outbox-294977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] vsock: drop the transport of a failed connect()
 in listen()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnav Garg" <gargarnav2007@gmail.com>
Cc: virtualization@lists.linux.dev, linux-hyperv@vger.kernel.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261231193341.8077-1-gargarnav2007@gmail.com>
References: <20261231193341.8077-1-gargarnav2007@gmail.com>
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
Date: Fri, 01 Jan 2027 19:34:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vsock: vsock_listen() deassigns transport before bound check
--

commit 43c6fede32802db8890e0da63ba7dc5ad40ca882
Author: Arnav Garg <gargarnav2007@gmail.com>

vsock: drop the transport of a failed connect() in listen()

This commit calls vsock_deassign_transport() in vsock_listen() so that a
socket entering TCP_LISTEN drops any transport left over from a previously
failed connect().

> diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> index 4d37980f477a5..d755c3361bb46 100644
> --- a/net/vmw_vsock/af_vsock.c
> +++ b/net/vmw_vsock/af_vsock.c
> @@ -1989,6 +1989,11 @@ static int vsock_listen(struct socket *sock, int b=
acklog)
> =20
>  	vsk =3D vsock_sk(sk);
> =20
> +	/* If a transport is inherited from a failed connect(), drop it.
> +	 * No point invoking transport->release() for unconnected sockets.
> +	 */
> +	vsock_deassign_transport(vsk);
> +
>  	if (!vsock_addr_bound(&vsk->local_addr)) {
>  		err =3D -EINVAL;
>  		goto out;

[Severity: Low]
Should vsock_deassign_transport(vsk) be called after the vsock_addr_bound()
check so that a failing listen() does not tear down vsk->transport?

In vsock_connect(), vsock_assign_transport() runs before
transport->stream_allow() and vsock_auto_bind(), so an unbound socket can
return to SS_UNCONNECTED with vsk->transport set.  Calling listen() on it
then fails with -EINVAL while still clearing vsk->transport, which alters
subsequent setsockopt(SO_ZEROCOPY) results despite the failed syscall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231193341.8077=
-1-gargarnav2007@gmail.com?part=3D1
