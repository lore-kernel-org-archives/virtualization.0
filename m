Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306223;
	b=mV5hkdrWEwr1MvU8I0QcoiwVY3fMBy3RWEgoDL0vwazBAx72CGFn5+tsLypgouJviIan
	 J6i1cnWPSP31F4hYDjB5/eVM1T2zoAlwpxPvxNpj5jWeYbmCn8QeToSrkFGeBQv7KW+uf
	 6BdG2WP08j6pr3zuTqe05gBML++iBLuU7byGFnqVz7hgBcpB8D9eIBWQmC/rsGyi4JSng
	 4xTqIwLQ0/ALoFyVfd1grdeDK5iJ1hD257Y0D5KGAELOwD49Si/Zd7ih1O3fzF9mKDhr3
	 L9j3Zs8FMIr8HzyYFWxRDxv3JEeutBi3lWxY1hnlhXNpOUlfNgpuavNVOFmNdwzCCsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P7SWisxm9eh7hxgKpHjIxy00i0FQYYmmRDzvuzt1grw=;
	b=lzVUV5xS8zrRBARyRjxepNntyBeHb8YdkfuPyX/P/A5egxNUBzer6e0yQ3cure/UKFTY
	 LcbCWbk9cRDOdHAdM0buZ6G1Br7pz81mFLNyvmKR84jetgkev93sCP2MZZKW+iwluWiuI
	 ELuC7KbgC9B5ioMwtNRe1RQoz9rdhRw70x8qHCDd78tuTBfhdNM9cbH9cKxuUl6B3OPbl
	 Zxas9oiFNHHp9MdVGrAI7cRa7+VW901U+mOG33quVS5at3izdiWVnAcv604D6jM8uc4cw
	 BKsDZ1S3kVIJpZriR3iaoALanuRjxLrv+wBkrdhIvN19Lbk7ipihz4UkJUjlUg0XpWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSGe5szJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CF9606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 03:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSGe5szJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23D01F01564;
	Tue, 15 Dec 2026 03:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306222;
	bh=P7SWisxm9eh7hxgKpHjIxy00i0FQYYmmRDzvuzt1grw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oSGe5szJeYlaKgJP2z1D3NZGFn+tpsIW5h3S28AZhdQ4BEYy6eUZsPzLP9o6ff//g
	 vsi398BMABIRlxBKSFGxbducyx+yjp3TwTy/PUrukbQtm1v13dgInS5cO1DkRfBZRC
	 cujeIHkXUOCPVvaAr2fUIHNGHBjK1MHqiSdutPMVEBhL2OkdqsLlAB/QoLeHCwaeMn
	 Mz9vErkIr5JBzAERzyop792N5uMVwECmXotoJBEbgiG508SkThreX8UsRbVCs3ukxh
	 3ZlebVedfDXipsO6jR4kVndKDuDaSWyE7FBB3adjlWd5hcgjFjWO2az/P0f+Cn5ks/
	 DC5FVcTESy8xA==
Message-ID: <sashiko-outbox-269941@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/virtio: Report blob_mem 0 for objects that are not
 blobs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Wang" <xiyou.wangcong@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261215033523.583131-1-xiyou.wangcong@gmail.com>
References: <20261215033523.583131-1-xiyou.wangcong@gmail.com>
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
Date: Tue, 15 Dec 2026 03:43:42 +0000

> From: Cong Wang <cwang@multikernel.io>
>=20
> blob_mem is an output of DRM_IOCTL_VIRTGPU_RESOURCE_INFO, but the ioctl
> only writes it for blob objects. For any other object it is left
> untouched, so the caller gets back whatever it passed in instead of a
> value from the kernel.
>=20
> This breaks minigbm, which allocates Android's graphics buffers. Its
> variant of the structure overlays an input field and the first plane's
> stride on blob_mem, and it takes a stride of 0 to mean that the kernel
> has none to offer. With its input value 1 handed back, Android's DRM
> composer creates its framebuffers with a pitch of 1 and the kernel
> rejects them:
>=20
>   [drm:drm_internal_framebuffer_create] bad pitch 1 for plane 0
>=20
> Objects are allocated zeroed and only the creation of a blob sets
> their blob_mem, so report it for every object. An object that is not
> a blob then reports 0, which no VIRTGPU_BLOB_MEM_* value uses.
>=20
> Fixes: 4429b5de01ad ("drm/virtio: implement blob resources: report blob m=
em to userspace")
> Signed-off-by: Cong Wang <cwang@multikernel.io>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215033523.5831=
31-1-xiyou.wangcong@gmail.com?part=3D1
