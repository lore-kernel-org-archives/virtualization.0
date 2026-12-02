Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208408;
	b=Fz818TJGRu2oXyUlqhkrlneR007SER4VrbfZPkdUXaulUl/DR7WcLy12UxL9RDH54Mue
	 eFE7bjbPEsLm/ZtU57W03wEuISsA+JwDuPSAmSOLa4/u4FmEABDDFaI0BPXHQJ/a/+mFY
	 Du7SiwDqQhZwHegjEpaSvj3HxliosjRuMtSG99T7gSs2pCy4piGSI4L8zj6w/f/aSn/bU
	 28p+oAu16qB6JxwEjznY9QMm53Wsjgff2INm0caxtGEBnUw2aaZ4A15ejOMImEAGcWoau
	 Li6Jy7W8yfRDB2jkfwyWbMAh+goxouFpMycKxIpF+Q1HcdGK+5gCVZKSKX8DqKoIOGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208408;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dKYCp9paw59Pt8xMbnrHEHIMGLDJVUQx0LSilMlGIrg=;
	b=Jm3oOvoSU5lDlttVE60jhDAF/awrrmaBWzHl8dSKXJiucS6w96haORpa40JO+v+fha8n
	 JPwkgX07yIOQkYqKmXwZ4cbsHYKWtfRz+A9Ocoxl6zZERO0tYNLJ3VxEP7Fu/Eqf3C/59
	 ZTVozHFsnuaKbLP/NXideW2I2jIQNf7ZUF4Dq5bHAtn+rYhnTFjTd8oamOVYeN9oQypBb
	 6hF1M7wbGDH8mR062H4ROIOVnD/my0fhsnwlKY+fL1hpJzxNRc3K+gW+nko3qjWtYSEKP
	 w3JwU+ZtJtM3J/AtwYSBVbWbYB6tjQa7s5CGe/gq/txJ0NaJzoKgMODIDZgydpyUaJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxs9uhGG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E18606A33B
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 10:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxs9uhGG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 307C61F00896;
	Wed,  2 Dec 2026 10:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796208407;
	bh=dKYCp9paw59Pt8xMbnrHEHIMGLDJVUQx0LSilMlGIrg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hxs9uhGG0FRMKZwKmkqWf93hGc8Sv7TY3QS/2Zt1a3KepzyUExy3EMXJBaTOIIR/d
	 3N49YJEqqch/S84Bffz2PB03g0MP2/uNwZXjhZSx0CO9KUi95pV0JHozUiC54skcQ8
	 hUanhcEnSinpVX3lQFNl1w3AhTq8sRxeRGjJDUSlul+iXsYh/UPsC+HAZeg8WzqrUE
	 XkfaXRKf779C62u7hsv8hkxpBGt4i31J3+O0qt7k4WHDXEb66pj8VysxM/gavsAffc
	 M0ZoQoYZz1IT2pLOjZuy4KuyxyOt+OG2UwK6ptS+57XtpfX2jrDwOY0sKhM3PG20Dt
	 DlICVLiLO0EyA==
Message-ID: <sashiko-outbox-245514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 0/4] drm/virtio: userptr blobs for native-context
 compute
Reply-To: sashiko-reviews@lists.linux.dev
To: "Honglei Huang" <honghuan@amd.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261202101658.1209083-1-honghuan@amd.com>
References: <20261202101658.1209083-1-honghuan@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 10:46:46 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("drm/virtio: implement userptr resource support"): 1
  potential issue (1 Low)
- Patch 4 ("drm/virtio: wire blob ioctl creation to userptr objects"): 1
  potential issue (1 High) and 1 related pre-existing bug

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202101658.1209=
083-1-honghuan@amd.com
