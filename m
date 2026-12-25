Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218775;
	b=dy5bcf8TJfD/KqnUeeAyE/mfQfSV282b/GnUfYd8LSvSG4yWuehj0HNozr0TovrvO0LU
	 GH2oSAo9yKThmOEnRzBoMFq0XaE4D5NzGaIyUq3ls8Qz1EZKJjIt2xaXzbKWdVhcFvenR
	 XI+ratUlpsjXhu3dYFEYj+X2/MV43bdOxviGgzI9sRsXKFtX9dkRAm+vg8f2wZFTB/YlO
	 1vzSfRROuIuA2oJhg7j8mjNW/V1qU5qcoprHRXgeKaWXjngVnQExtj3mBRMzHn307sLZf
	 eJR72Sf/qfEwNjB6hdTRTvX+JhwVevmAcoElHAnXyAIXQf63nrNxehTsyoZguIyLs+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218775;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xqhElsHKGfecy1KcY23RG4W+F9MCOtYYiDWLOnF1a4Y=;
	b=WjrtKv5yYjx0bT0ffm9xLt1acRhNRlMvptp601I1074uJSrKps4xeDDXlqC20LSmi57r
	 kgw/Ifrf4r11NN+P1nrQ6qWIUDSH6rC33u6XyuUCzm1ZcLQxKdVlW1mTf8XvqObaPcmLq
	 EWyJYHD2xnmBQujDw2mNXxSF1m24DjEn2SAcfjd0D2LVJCZkoCuSpIB/DmjkSwJttjtYm
	 dEKHmGzHsH6ohp+SW0fiO9voqrN1+rtqTltOQ/0pWIkSat/xOc8nj/Dv7DpzYE99CPqJO
	 E+CHS7/ZcS3nEVBkiD7eguOGBfkx9nQ5JyHH78YupLUYTX0numko6IA20oC5wdaGVeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8RSmxtF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2272B606A327
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 17:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8RSmxtF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93C381F000D9;
	Fri, 25 Dec 2026 17:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798218774;
	bh=xqhElsHKGfecy1KcY23RG4W+F9MCOtYYiDWLOnF1a4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O8RSmxtF8zC5fPUJY0UatGuYJtzU96mIZ4wHQzjq83/P4JIRx/N60GysKgGyYiJ5b
	 G5xu9jgfbBNaOHL7pcH5QQtPtKxk5PrZUeS7e2ItMqNGqQOc1jydUN2o9WM2rq68WZ
	 FgUKd6gEaP0TDM+sppqm57i+9eWCjclL34tf0k0eL6o2donL+L/B3k4VEa6lZyawvd
	 7hMJeEHDep6CFd8j7JQN+/beepvhKvs1rIirrBX5k/x7391PTyx57S/OMsB7d8Y19N
	 CwKJTvyWglhi7ZRnOPa6NpNilgurRk5C3mSMATNvOoBQYLCJD4si6UQ9q2T0e4cAnC
	 1QpOe4FSJJkeA==
Message-ID: <sashiko-outbox-288360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] vringh: bound indirect descriptors walked per
 request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261225170137.6331-1-bugs@stellman-greene.com>
References: <20261225170137.6331-1-bugs@stellman-greene.com>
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
Date: Fri, 25 Dec 2026 17:12:54 +0000

> From: Andrew Stellman <astellman@stellman-greene.com>
>=20
> __vringh_iov() walks an indirect table up to the length its descriptor
> claims. With vdpa_sim_net, a self-looping table claiming 300000 entries
> grows the iovec array past KMALLOC_MAX_SIZE and
> ___kmalloc_large_node() warns:
>=20
> [   36.609438] ------------[ cut here ]------------
> [   36.609443] WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x120/0x1=
40, CPU#7: vDPA sim worker/398
> [   36.609470] Modules linked in:
> [   36.609475] CPU: 7 UID: 0 PID: 398 Comm: vDPA sim worker Not tainted 7=
.4.0 #1 PREEMPT(full)
> [   36.609478] Hardware name: linux,dummy-virt (DT)
> [   36.609479] pstate: 21400005 (nzCv daif +PAN -UAO -TCO +DIT -SSBS BTYP=
E=3D--)
> [   36.609482] pc : ___kmalloc_large_node+0x120/0x140
> [   36.609485] lr : __kmalloc_node_track_caller_noprof+0x348/0x458
> [ ... ]
> OpenAI GPT-6 (Codex), Claude Sonnet 5.5 and Claude Sonnet 5.6; I reviewed
> both of them.
>=20
> Fixes: dbd29e075228 ("vringh: Fix loop descriptors check in the indirect =
cases")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225170137.6331=
-1-bugs@stellman-greene.com?part=3D1
