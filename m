Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798328375;
	b=hawEBAjpNUsOJ2XojSngQUGz/MBbmBnkm9p5riD/M4Fg57MtgjhzUdpwgWLuTMZo8pAc
	 7BpJb37myWb5y1G/Jd2NV5zdWIGVk7HHdFyWloLSneYcCeL/ARkNsTSHe/ZyvgYRlwZsF
	 KcKHVkMp9pyP8fOCL9SmfHyuF85SVt4ItiX95DY+LXtCRmJfbNPZL8gNUTUDcSPF2OA54
	 WZGq2p5KjhKbjBAt0WMclO/+WOWr04Gnfmhsb30NS/h1DXPpH8ITn8QTT0XpbacfuHXuN
	 wMX6WDZdjg0WtA1PCH4wPZd08IUICS38wnamaBjptirfN1P+AB2cVnvfQ5ZQpXT4d7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798328375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2Czmndr4BlQI0zUNLk+YvrNssMXezgZmsIGIrTsCAok=;
	b=e4w1dt724mxhIie1HxXLMM/t2SK/hB056YFThDFS1v3r+3W3RVID6iHpKJwqNYntmnMT
	 3MjmgOICmASOpmV9XWZDtNK9f4LsLhzmlaOBBKZcdXyIMc1XzbYXoP+u2GBzQEenkKdBr
	 cWHih0Grijj36csgQGUakkz6HK3/r9Cgo4P0jAZsBHzVPTa3z2pBytGd6sYZMPAQ3rVkR
	 VjEAllqZqjY+th1bmvZeFiscIubDRxatqc4ZQZOYkK2VG6BNCo/Fp5zvyoepxBa83p0xW
	 W9pPOHfBmCz4qvJbzDX7C3XHH1WmS+AkBlJx7MQK6yX0YiavYHpcxCVcb+cUlpbLFUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsYyfXim;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D57606A32A
	for <virtualization@lists.linux.dev>; Sat, 26 Dec 2026 23:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsYyfXim
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F30F1F000D9;
	Sat, 26 Dec 2026 23:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798328374;
	bh=2Czmndr4BlQI0zUNLk+YvrNssMXezgZmsIGIrTsCAok=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VsYyfXimaUT14o0itQpz09/wknQ3hkX+fIVeJPShys4aYz1Nn1TkVip/9/Zl7eTNf
	 C+ralSAdhSW8umxUs/afEKbi0Ex4cW6muE1ZqKzMnTrQCCLpukZ3qhVjY7E0mwn5IV
	 1uhP0tjhso9yn1Zld0TJi4GCZlXUbi9twBZ8DMyOyoH1hv/gpdbtnmRkHkTY2bqS6w
	 ZkQD9IvzVdLoAlEnWGr+qjIznUOoqHuW2uUi4Mcvv+yk3fgePBxth00XAZjUtZqKZo
	 kyOTLpoFnVMG7uCZNYRqd7lsYyauxqN/LMG4YVwiBj5/OxJwD+Y4hcXBVGV5IQs9UO
	 6IqzCQ4DGN2jw==
Message-ID: <sashiko-outbox-289296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] vhost: log all IOTLB segments of used-ring
 writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261225233924.76890-1-bugs@stellman-greene.com>
References: <20261225233924.76890-1-bugs@stellman-greene.com>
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
Date: Sat, 26 Dec 2026 23:39:34 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("tools/virtio: test dirty logging across vhost IOTLB..."): 4
  potential issues (3 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225233924.7689=
0-1-bugs@stellman-greene.com
