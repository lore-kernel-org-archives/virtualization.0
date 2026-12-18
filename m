Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629743;
	b=n1tBz8xsebma36JYMj2Pk494cBoe3ZMG0hOrMNqu+Iril0b4gocAQ3qB44dhakl44DQA
	 sUxxXIr5rnbLmF/vl7c0ynxuqa0PsCFVGbQkm2IDsUhOO3I5hukcbxHX3laNAnqa8q+ze
	 FJ+YAcVkD0vg6862+QPZaU4aAD6KXyKeNEetXD3N/dYnCpu16Ix8h/lLdqVOgO/weU04r
	 0vtvVVh5JPrQzM5hG9paLeEk5oW7AF39hxxeOcYw9MBoAAWriyBIAVK6KAXjEVGFYj86c
	 9aENFA1gvPYM3BW/R3P89ss6PjFqMvVVESEtUaWi2bwOpfpi90GmDf9FKczTnFFx1TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SDhLqQr33+RdMz/Y6arS/NpxjSyacRo86+zjiCvKED0=;
	b=ZSzOgrNCUWD8gTT51BdFBka0vvXXmzBVRzxWwZWtXwbWvglM76iHr8SxfR7yrDnVcGR6
	 3aYJv/TG0P7+MatUCt/QBSdtAHRJA/smW0pUu//mVBrU69UY/tKdzpf4PXc6Hg0gu2NHb
	 5uBCgEB3eeuaWniF/JmzWFph4oxOAbc1QcW3KrrvpPo5Ty6CClVAK6FyFaXMJTnxAoOva
	 YS7/Mecl4eRvU9pYTxL263+86Mscrz3al/OGihauGDHvsV5A/EoI3ExdOCFYRiU7H6CzJ
	 62f/yqPZdoKCl/nni+ZDyrpCUn4GotpNRayfIhASI2bRLYxYpsm3zV1shXq7JtGGxKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4AuNlMG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A9D606A331
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 21:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4AuNlMG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C93A81F000DA;
	Fri, 18 Dec 2026 21:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797629743;
	bh=SDhLqQr33+RdMz/Y6arS/NpxjSyacRo86+zjiCvKED0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k4AuNlMG+XbSP68vHsoRtDJdcBKvbhoVxdcbmZZAoPidh7TNdkenfZqYUzxC+jIrg
	 eshYQ3p0F8WVgMaVPLELF6D+xZxzAaR2ktCvOjn/gnBQURJZolAUmpazGwIWXfNvJz
	 VxsWoNbGTz/ohXDpWG9FGKtuReLBmYawNxBRhaUvfwRXtxcB2XxWMxgSRwKmwOi9EK
	 E/o4V9uWuYRC7bQfIgMCRO+dNln7/PbGZAbD6FroS7ARTYgfMFaQ5IzLFAzIQ2USU/
	 yQ/Pm5wBjTIaT1YPbelbc5j7kD6C61emtzzGw2ZJ5FimAvuxfyuKhlos3c3a19PiaJ
	 zf3VeiXZVVqOw==
Message-ID: <sashiko-outbox-278702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 0/5] vsock: fix loopback ns local-mode SEQPACKET
 permission
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Luczaj" <mhal@rbox.co>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
References: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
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
Date: Fri, 18 Dec 2026 21:35:42 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1 and 3-5: no issues found.
- Patch 2 ("selftests/vsock: make terminate_pids() synchronous"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-vsock-ns-l=
oopback-seqpack-v2-0-27b740ab40e6@rbox.co
