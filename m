Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018516;
	b=Y0bb6gEVD9oCoZ1wfOKS4l5msJybwMiwtJo9NyQrY26A3lFowdRZ+nfG3417Yrg96GJg
	 dg+o7AvphOufibKWu9MxYEkkI8eln9Z7AlTKwUkZqfYhXNvhZ0j1hFuVSWKFUACde/tIq
	 uH2fxG+7t+86ZqZN1ZXv8JLy/pxGBLEn+n4bVf2jTuUvFWCJ02kExDMTcTzVRozgrxg7k
	 yoBalPwRY+6cw6bm2aEWxjNzWbUF0/jpLRWcwAcEiiYxjktC5JnRXUyjizaE/6eHBvIRS
	 tbNDS0GAcDApy3BkVlEFdiwMiQN/WGg7HC08HViJ69xR1zrIEm4fLNMYsb2bFkPQm1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I1M7qnJwB2WGQUYDHwXW104JiBdh60luBRnvQtcMBTQ=;
	b=1fUlsWdm2dQHSEWPWsAAgS2nZDKafCnSR2ZpGzVY+wcSgvxd8T8BwsfcPf1+FeXXXAXc
	 Zo5VIu9jiJQ0CQ8yL+Ep13CtJAIStfjYW52o2ZaXz8P0S1yPuao/yD56tGqe6/sw5cTsW
	 pmJ79k3aebVZTmLQs/n5/z5WDGeOSEo+gCJEH5+FE4WdTo/TJcbqRvL99syWqKs3qvbZY
	 AZLJy3hWIGZy1n3PAg4fWDvzRSRK4/e3punHFad/DEK39c0qdXBFr+iUk0nqICW+AMegR
	 Y34WFqx/SntLkl5iEmqDrSXQa34wjs2MNiM7H6qBJILo+DeFKhT83qxOOcXTBGl80Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQiBlkTu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A57606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 19:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQiBlkTu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFBCA1F01563;
	Fri, 11 Dec 2026 19:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797018515;
	bh=I1M7qnJwB2WGQUYDHwXW104JiBdh60luBRnvQtcMBTQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RQiBlkTuX6uIQ1If95DyyuJ5BCqIvrQArxY2TmipOQDVAMIh3OBy/SRUCqqqktN4J
	 cpvsEDd7r+YCfnOcTLMmeFr6zTAw2r2lrNhZ/mB1W6mrgIE2+FcSr6kh9xglHz11iL
	 TLYP8WmNdrL2V//3QyCP0nLwbm7UqyFAxYY3oDOBXBJb6ucT6fN4pOdvywylZdbdQB
	 7pWPPnllTDmc8Aw2fZ4D+aSdfUIQ00VrB9TIF+caWwRoqQmqaKFlnFkARjNxh1k89y
	 /PUO8FOD1VYz8MSsc1M8FblLWJWXo9GeQ84VL+Pru9qCMTBbEai2i1Y0l1E2CfcvH4
	 Zqd6R5Nd8NwVg==
Message-ID: <sashiko-outbox-264458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/3] Documentation: virtiofs: describe the
 connection inode watermark
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lachlan MacKenzie" <lachlanmackenzie1234@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211-inode-budget-send-v1-3-9558180a3c8e@gmail.com>
References: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
 <20261211-inode-budget-send-v1-3-9558180a3c8e@gmail.com>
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
Date: Fri, 11 Dec 2026 19:48:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] docs: virtiofs: Inode budget tilde heading nests under atime
  behavior
--

commit 5a652b9d90071009a57149c813aa07980c9f80a1
Author: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>

Documentation: virtiofs: describe the connection inode watermark

This commit documents the virtiofs connection inode watermark, including
the inodes and inode_budget sysfs attributes and how mounts select and
share the budget.

> diff --git a/Documentation/filesystems/virtiofs.rst b/Documentation/files=
ystems/virtiofs.rst
> index fd4d2484e9497..e0bb752d327b0 100644
> --- a/Documentation/filesystems/virtiofs.rst
> +++ b/Documentation/filesystems/virtiofs.rst
> @@ -53,6 +53,33 @@ are ignored. The atime behavior for virtiofs is the sa=
me as the
>  underlying filesystem of the directory that has been exported
>  on the host.
> =20
> +Inode budget
> +~~~~~~~~~~~~

[Severity: Low]
Does using a tilde underline here nest "Inode budget" under "atime behavior=
"?

In reStructuredText, heading levels are assigned by order of first
appearance.  Above this hunk, "Mount options" uses hyphens and "atime
behavior" uses carets, so introducing tildes makes Sphinx render "Inode
budget" as a subsection of "atime behavior".

Using hyphens to match "Mount options" or carets to match "atime behavior"
would avoid nesting it under atime behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-inode-budg=
et-send-v1-0-9558180a3c8e@gmail.com?part=3D3
